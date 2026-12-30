Class {
	#name : 'LuiJSMatchInputsScriptExamples',
	#superclass : 'LuiJSObjectexamples',
	#category : 'Lcs-WebComponentsTests-Examples',
	#package : 'Lcs-WebComponentsTests',
	#tag : 'Examples'
}

{ #category : 'examples' }
LuiJSMatchInputsScriptExamples >> newJSObject [
	<gtExample>
	| object |
	object := LuiJSMatchInputsScript new.
	self assertRendered: object equals: 'var p1 = document.getElementById(missingPasswordInputId); var p2 = document.getElementById(missingParentComponentId); if (p1.value !== p2.value) { p2.setCustomValidity(missingInputErrorMessage); $(&quot;#missingErrorMessageId&quot;).text(&quot;missingInputErrorMessage&quot;).addClass(&quot;showErrorMessage&quot;).removeClass(&quot;hideErrorMessage&quot;)} else { p2.setCustomValidity(&quot;&quot;); $(&quot;#missingErrorMessageId&quot;).text(&quot;&quot;).addClass(&quot;hideErrorMessage&quot;).removeClass(&quot;showErrorMessage&quot;); }document.getElementById(missingParentComponentId).checkValidity()'.
	^ object
]
