package net.anotheria.moskito.web.filters;

import jakarta.servlet.FilterChain;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import net.anotheria.moskito.core.calltrace.CurrentlyTracedCall;
import net.anotheria.moskito.core.journey.Journey;
import net.anotheria.moskito.core.journey.JourneyManagerFactory;
import org.junit.jupiter.api.Test;

import java.util.ArrayList;
import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.when;

/**
 * Journey calls are visible while they run, see https://github.com/anotheria/moskito/issues/253.
 */
class JourneyFilterTest {

	private static HttpServletRequest request(String journeyName, String servletPath) {
		HttpSession session = mock(HttpSession.class);
		when(session.getAttribute(JourneyFilter.SA_JOURNEY_RECORD)).thenReturn(new JourneyRecord(journeyName));
		when(session.getId()).thenReturn("session");
		HttpServletRequest req = mock(HttpServletRequest.class);
		when(req.getSession(false)).thenReturn(session);
		when(req.getServletPath()).thenReturn(servletPath);
		when(req.getRequestURL()).thenReturn(new StringBuffer("http://localhost" + servletPath));
		return req;
	}

	@Test
	void journeyFilterAddsCallWhenItStarts() throws Exception {
		String name = "journey-filter-" + System.nanoTime();
		JourneyManagerFactory.getJourneyManager().createJourney(name);
		JourneyFilter filter = new JourneyFilter();
		filter.init(null);

		List<CurrentlyTracedCall> seenDuringRequest = new ArrayList<>();
		FilterChain chain = (req, res) -> {
			Journey journey = JourneyManagerFactory.getJourneyManager().getOrCreateJourney(name);
			seenDuringRequest.addAll(journey.getTracedCalls());
		};
		filter.doFilter(request(name, "/first"), mock(HttpServletResponse.class), chain);

		assertEquals(1, seenDuringRequest.size(), "call must be in the journey while it runs");
		CurrentlyTracedCall call = seenDuringRequest.get(0);
		assertTrue(call.getName().endsWith("/first"), call.getName());
		assertFalse(call.isRunning(), "call must be ended after the request");
		assertTrue(call.getRootStep().getDuration() > 0);
		assertEquals(1, JourneyManagerFactory.getJourneyManager().getOrCreateJourney(name).getTracedCalls().size());
	}

	@Test
	void callsAreOrderedByStart() throws Exception {
		String name = "journey-order-" + System.nanoTime();
		JourneyManagerFactory.getJourneyManager().createJourney(name);
		JourneyFilter filter = new JourneyFilter();
		filter.init(null);

		//the slow call starts first and ends last; the fast one runs on another thread while the slow one is running.
		//before the fix the journey listed the fast call first, because calls were added when they ended.
		FilterChain slow = (req, res) -> {
			Thread fast = new Thread(() -> {
				try {
					filter.doFilter(request(name, "/fast"), mock(HttpServletResponse.class), (r, s) -> { });
				} catch (Exception e) {
					throw new IllegalStateException(e);
				}
			});
			fast.start();
			try {
				fast.join();
			} catch (InterruptedException e) {
				Thread.currentThread().interrupt();
			}
		};
		filter.doFilter(request(name, "/slow"), mock(HttpServletResponse.class), slow);

		List<CurrentlyTracedCall> calls = JourneyManagerFactory.getJourneyManager().getOrCreateJourney(name).getTracedCalls();
		assertEquals(2, calls.size());
		assertTrue(calls.get(0).getName().endsWith("/slow"), calls.get(0).getName());
		assertTrue(calls.get(1).getName().endsWith("/fast"), calls.get(1).getName());
	}

	@Test
	void nestedFiltersTraceOnce() throws Exception {
		//e.g. the JourneyFilter declared in web.xml and in the web-fragment, with the JourneyStarterFilter inside.
		String name = "journey-nested-" + System.nanoTime();
		JourneyManagerFactory.getJourneyManager().createJourney(name);
		JourneyFilter outer = new JourneyFilter();
		outer.init(null);
		JourneyFilter inner = new JourneyFilter();
		inner.init(null);
		JourneyStarterFilter starter = new JourneyStarterFilter();
		starter.init(null);

		HttpServletRequest request = request(name, "/nested");
		when(request.getHeader(JourneyStarterFilter.HEADER_NAME)).thenReturn(name);
		outer.doFilter(request, mock(HttpServletResponse.class),
				(req, res) -> inner.doFilter(req, res, (req2, res2) -> starter.doFilter(req2, res2, (r, s) -> { })));

		List<CurrentlyTracedCall> calls = JourneyManagerFactory.getJourneyManager().getOrCreateJourney(name).getTracedCalls();
		assertEquals(1, calls.size(), calls.toString());
		assertFalse(calls.get(0).isRunning(), "the call must be ended");
	}

	@Test
	void runningCallReportsTimeSoFar() throws Exception {
		CurrentlyTracedCall call = new CurrentlyTracedCall("running");
		assertTrue(call.isRunning());
		Thread.sleep(2);
		assertTrue(call.getDurationNanos() > 0);
		call.setEnded();
		long duration = call.getDurationNanos();
		call.setEnded();
		assertFalse(call.isRunning());
		assertEquals(duration, call.getDurationNanos(), "ending twice must not change the duration");
		assertEquals(duration, call.getRootStep().getDuration());
	}
}
