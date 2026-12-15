Class {
	#name : 'LuiModelWidgetExamples',
	#superclass : 'LcsExamples',
	#category : 'Lcs-WebComponentsTests-Examples',
	#package : 'Lcs-WebComponentsTests',
	#tag : 'Examples'
}

{ #category : 'examples' }
LuiModelWidgetExamples >> newComponent [
	<gtExample>
	| component |
	component := LuiModelWidget named: 'widget'.
	self assert: component required not.
	component beRequired.
	self assert: component required.
	component beOptional.
	self assert: component required not. 
	self deny: component attributes hasReadOnlyAttribute.
	self assert: component readOnly isNil.
	component beReadOnly.
	self assert: component attributes hasReadOnlyAttribute.
	self assert: component readOnly.	
	^ component
]
