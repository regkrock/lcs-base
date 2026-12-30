Class {
	#name : 'LuiJSPasswordOnChangeFunctionExamples',
	#superclass : 'LuiJSObjectexamples',
	#category : 'Lcs-WebComponentsTests-Examples',
	#package : 'Lcs-WebComponentsTests',
	#tag : 'Examples'
}

{ #category : 'examples' }
LuiJSPasswordOnChangeFunctionExamples >> newJSObject [
	<gtExample>
	| object |
	object := LuiJSPasswordOnChangeFunction new.
	self assertRendered: object equals: 'if(document.getElementById(&quot;missingParentComponentId&quot;).checkValidity()){$.ajax({&quot;dataType&quot;:&quot;script&quot;,&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;1&quot;,&quot;2=&quot;+encodeURIComponent($(&quot;#missingParentComponentId&quot;).val())].join(&quot;&amp;&quot;)})}'.
	^ object
]
