Class {
	#name : 'LuiFormInputWrapper',
	#superclass : 'LuiBasicFormInputComponentWrapper',
	#category : 'Lcs-WebComponents-Widgets',
	#package : 'Lcs-WebComponents',
	#tag : 'Widgets'
}

{ #category : 'components - adding' }
LuiFormInputWrapper >> connectComponentsById [
	self tooltipButton ifNotNil: [ 
		| anchorName |
		anchorName := '<1s>Anchor' expandMacrosWith: self tooltipButton componentId.
		self tooltipButton popovertarget: self popoverComponent componentId.
		self tooltipButton styleString: ('anchor-name: --<1s>' expandMacrosWith: anchorName).
		self popoverComponent styleString: ('position-anchor: --<1s>' expandMacrosWith: anchorName)].
	super connectComponentsById
]

{ #category : 'defaults' }
LuiFormInputWrapper >> defaultCssClasses [
	^ OrderedCollection with: LuiCssClassesMap / #fieldInputWrapper
]

{ #category : 'components' }
LuiFormInputWrapper >> errorMessageComponent [
	^ self parentComponent errorMessageComponent
]

{ #category : 'initialize' }
LuiFormInputWrapper >> initializeOnSlot: aSlotDefinition model: aModel componentName: aString [ 
	super initializeOnSlot: aSlotDefinition model: aModel componentName: aString , 'InputWrapper'.
]

{ #category : 'components' }
LuiFormInputWrapper >> inputComponent [
	^ self firstComponentNamed: self parentComponent inputComponentName
]

{ #category : 'components' }
LuiFormInputWrapper >> inputComponentName [
	^ self parentComponent inputComponentName
]

{ #category : 'components' }
LuiFormInputWrapper >> popoverComponent [
	^ self componentNamed: 'popover'
]

{ #category : 'components' }
LuiFormInputWrapper >> tooltipButton [
	^ self componentNamed: 'tooltipButton'
]
