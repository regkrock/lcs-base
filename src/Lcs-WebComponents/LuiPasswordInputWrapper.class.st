Class {
	#name : 'LuiPasswordInputWrapper',
	#superclass : 'LuiDiv',
	#category : 'Lcs-WebComponents-Widgets',
	#package : 'Lcs-WebComponents',
	#tag : 'Widgets'
}

{ #category : 'instance creation' }
LuiPasswordInputWrapper class >> onSlot: aSlotDefinition model: aModel componentName: aString [
	^ self new
		initializeOnSlot: aSlotDefinition model: aModel componentName: aString;
		yourself
]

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
	self componentName: aString , 'InputWrapper'.
	self addComponent: (aSlotDefinition defaultActualInputClass onSlot: aSlotDefinition model: aModel componentName: aString).
	self addComponent: (
		(LuiVisibilityButton new)
			parentComponent: self;
			yourself)
]

{ #category : 'components - querying' }
LuiPasswordInputWrapper >> inputComponent [
	^ self componentNamed: self parentComponent inputComponentName
]

{ #category : 'components - querying' }
LuiPasswordInputWrapper >> passwordInputComponent [
	^ ((self parentComponent parentComponent componentNamed: 'passwordLabelAndInput')
		componentNamed: 'passwordInputWrapper')
			componentNamed: 'password'
]
