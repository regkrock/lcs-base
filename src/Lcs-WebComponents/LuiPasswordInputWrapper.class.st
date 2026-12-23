Class {
	#name : 'LuiPasswordInputWrapper',
	#superclass : 'LuiBasicFormInputComponentWrapper',
	#category : 'Lcs-WebComponents-Widgets',
	#package : 'Lcs-WebComponents',
	#tag : 'Widgets'
}

{ #category : 'defaults' }
LuiPasswordInputWrapper >> defaultCssClasses [
	^ OrderedCollection with: LuiCssClassesMap / #passwordWrapper
]

{ #category : 'components - querying' }
LuiPasswordInputWrapper >> errorMessageComponent [
	^ self parentComponent errorMessageComponent
]

{ #category : 'initialize' }
LuiPasswordInputWrapper >> initializeOnSlot: aSlotDefinition model: aModel componentName: aString [ 
	super initializeOnSlot: aSlotDefinition model: aModel componentName: aString , 'Wrapper' .
	self addComponent: (aSlotDefinition defaultActualInputClass onSlot: aSlotDefinition model: aModel componentName: aString).
	self addComponent: (
		(LuiVisibilityButton new)
			parentComponent: self;
			yourself)
]

{ #category : 'components - querying' }
LuiPasswordInputWrapper >> passwordInputComponent [
	^ self firstComponentNamed: self parentComponent inputComponentName
]
