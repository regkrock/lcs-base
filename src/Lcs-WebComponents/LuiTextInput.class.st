"
Tag type used: <input type=""text"" >  (WATextInputTag). Note the type=""text"" is the default so it is optional.


This is designed for entering a single line  vs a multi-line text. 
"
Class {
	#name : 'LuiTextInput',
	#superclass : 'LuiAbstractTextAreaComponent',
	#category : 'Lcs-WebComponents-Widgets',
	#package : 'Lcs-WebComponents',
	#tag : 'Widgets'
}

{ #category : 'initialize' }
LuiTextInput >> componentAttributesClass [
	^ LuiTextInputAttributes
]

{ #category : 'defaults' }
LuiTextInput >> defaultCssClasses [
	^ OrderedCollection with: LuiCssClassesMap / #inputField 
]

{ #category : 'gt views' }
LuiTextInput >> gtViewBaseTagName [
	^ super gtViewBaseTagName , ' type=''text'''
]

{ #category : 'initialize' }
LuiTextInput >> initializeNamed: aName [
	super initializeNamed: aName.
	self valueAccessor model: ''.
]

{ #category : 'initialize' }
LuiTextInput >> initializeOnSlot: aSlotDefinition model: aModel componentName: aString [
	super initializeOnSlot: aSlotDefinition model: aModel componentName: aString.
	aSlotDefinition propertyAt: 'title' ifPresent: [ :property | self title: property ]. 
	aSlotDefinition propertyAt: 'pattern' ifPresent: [ :property | self pattern: property ]. 
	self placeholder: aSlotDefinition label.
	(aSlotDefinition hasProperty: #minLength) ifTrue: [
		self minLength: aSlotDefinition minLength ].
	(aSlotDefinition hasProperty: #maxLength) ifTrue: [
		self maxLength: aSlotDefinition maxLength ].
	(aSlotDefinition hasProperty: #pattern) ifTrue: [
		self pattern: aSlotDefinition pattern ]
]

{ #category : 'accessing - attribute' }
LuiTextInput >> maxLength [
	^ self attributes maxLength
]

{ #category : 'accessing - attribute' }
LuiTextInput >> maxLength: anObject [
	^ self attributes maxLength: anObject
]

{ #category : 'accessing - attribute' }
LuiTextInput >> minLength [
	^ self attributes minLength
]

{ #category : 'accessing - attribute' }
LuiTextInput >> minLength: anObject [
	^ self attributes minLength: anObject
]

{ #category : 'rendering' }
LuiTextInput >> renderComponentOn: html [
	html textInput
		addCommonAttributes: self;
		lcsOnBlur: (self handleCallbackAndRenderDependents: html);
		lcsOnInvalid: self preventDefaultAndShowError;
		value: self displayValue
]
