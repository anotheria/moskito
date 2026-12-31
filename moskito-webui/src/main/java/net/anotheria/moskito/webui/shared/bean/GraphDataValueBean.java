package net.anotheria.moskito.webui.shared.bean;

import net.anotheria.moskito.webui.shared.tags.Escape;

import java.util.regex.Pattern;

/**
 * A single name value pair in a graph.
 * @author lrosenberg.
 *
 */
public class GraphDataValueBean {
	/**
	 * Name.
	 */
	private String name;
	/**
	 * Value.
	 */
	private String value;
	
	public GraphDataValueBean(String aName, String aValue){
		name = aName;
		value = aValue;
	}
	
	public String getName(){
		return name;
	}
	
	public String getValue(){
		return value;
	}
	
	@Override public String toString(){
		return getJsValue();
	}
	
	/**
	 * Returns a JavaScript array literal [name, value] for embedding into a script block.
	 * The name can originate from request data (e.g. a user agent stat name), so it is always escaped;
	 * the value is emitted as a number only if it is one, otherwise as an escaped string.
	 */
	public String getJsValue(){
		return "['" + Escape.js(name) + "'," + jsNumberOrString(value) + ']';
	}

	private static final Pattern JS_NUMBER = Pattern.compile("-?(\\d+(\\.\\d*)?|\\.\\d+)([eE][+-]?\\d+)?|NaN|-?Infinity");

	private static String jsNumberOrString(String aValue){
		if (aValue == null)
			return "null";
		return JS_NUMBER.matcher(aValue).matches() ? aValue : "'" + Escape.js(aValue) + "'";
	}
}
