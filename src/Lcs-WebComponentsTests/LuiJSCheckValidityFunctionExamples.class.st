Class {
	#name : 'LuiJSCheckValidityFunctionExamples',
	#superclass : 'LuiJSObjectexamples',
	#category : 'Lcs-WebComponentsTests-Examples',
	#package : 'Lcs-WebComponentsTests',
	#tag : 'Examples'
}

{ #category : 'as yet unclassified' }
LuiJSCheckValidityFunctionExamples >> newJSObject [
	<gtExample>
	| object user component |
	self ensureCurrentSystemIsPrototypeSystem.
	user := LcsUser new.
	component := (LuiLabelWithInputComponent onSlotNamed: 'password' model: user)
			beVerticalDisplay;
			yourself.
	object := LuiJSCheckValidityFunction newOn: LuiLabelWithInputComponent new.
	self performExample: object.
	^ object
]
