Class {
	#name : 'LuiJSCheckValidityFunctionExamples',
	#superclass : 'LuiJSObjectexamples',
	#category : 'Lcs-WebComponentsTests-Examples',
	#package : 'Lcs-WebComponentsTests',
	#tag : 'Examples'
}

{ #category : 'examples' }
LuiJSCheckValidityFunctionExamples >> newJSObject [
	<gtExample>
	| object |
	object := LuiJSCheckValidityFunction new.
	self assertRendered: object equals: 'event.preventDefault();$(&quot;missingErrorMessageId&quot;).text(&quot;missing error message&quot;).removeClass(&quot;hideErrorMessage&quot;).addClass(&quot;showErrorMessage&quot;);'.
	^ object
]
