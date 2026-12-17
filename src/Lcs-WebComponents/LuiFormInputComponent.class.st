Class {
	#name : 'LuiFormInputComponent',
	#superclass : 'LuiModelWidget',
	#instVars : [
		'codec',
		'cssErrorClass'
	],
	#category : 'Lcs-WebComponents-Widgets',
	#package : 'Lcs-WebComponents',
	#tag : 'Widgets'
}

{ #category : 'testing' }
LuiFormInputComponent class >> isAbstract [ 
	^ self == LuiFormInputComponent
]

{ #category : 'callbacks' }
LuiFormInputComponent >> applyCallbackValue: value [
	self logApplyCallbackValue: value.
	self valueAccessor write: (self codec decode: value)
]

{ #category : 'css classes' }
LuiFormInputComponent >> beVerticalDisplay [
	self addCssClass: LuiCssClassesMap / #verticalInputField
]

{ #category : 'attributes - accessing' }
LuiFormInputComponent >> callback [
	^ self attributes callback 
]

{ #category : 'attributes - accessing' }
LuiFormInputComponent >> callback: aBlock [
	self attributes callback: aBlock 
]

{ #category : 'accessing' }
LuiFormInputComponent >> codec [
	^ codec
]

{ #category : 'accessing' }
LuiFormInputComponent >> codec: anObject [
	codec := anObject
]

{ #category : 'defaults' }
LuiFormInputComponent >> componentAttributesClass [
	^ LuiFormInputAttributes
]

{ #category : 'components' }
LuiFormInputComponent >> componentIdOf: aComponentName [
	^ (self myParentPresenterComponent componentNamed: aComponentName) componentId
]

{ #category : 'accessing' }
LuiFormInputComponent >> cssErrorClass [
	^ cssErrorClass ifNil: [ cssErrorClass := self defaultCssErrorClass ]
]

{ #category : 'accessing' }
LuiFormInputComponent >> cssErrorClass: aCssClassName [
	cssErrorClass := aCssClassName
]

{ #category : 'defaults' }
LuiFormInputComponent >> defaultCssClasses [
	^OrderedCollection with: LuiCssClassesMap / #inputField
]

{ #category : 'defaults' }
LuiFormInputComponent >> defaultCssErrorClass [
	^ LuiCssClassesMap / #inputFieldError
]

{ #category : 'rendering' }
LuiFormInputComponent >> displayValue [
	| string |
	self valueAccessor ifNil: [ ^ '' ].
	(self cssClasses includes: 'inputFieldError')
		ifTrue: [ string := self valueAccessor candidateValue ]
		ifFalse: [ string := self codec encode: valueAccessor read ].
	^ string
]

{ #category : 'gt views' }
LuiFormInputComponent >> gtViewBaseTagName [
	^ 'input'
]

{ #category : 'gt views' }
LuiFormInputComponent >> gtViewTagName [
	^ '<' , self gtViewBaseTagName , '>'
]

{ #category : 'callbacks' }
LuiFormInputComponent >> handleCallbackValue: value [
	self removeCssClass: self cssErrorClass.
	self hideError.
	[ self valueAccessor candidateValue: value.
	self applyCallbackValue: value.
	self valueAccessor candidateValue: '' ]
		on: LcsSlotDefinitionError
		do: [ :s | 
			self addCssClass: self cssErrorClass.
			self showError: s.   
			s return: self ]
]

{ #category : 'initialize' }
LuiFormInputComponent >> initialize [
	super initialize.
	self codec: LuiNullCodec new;
	beRerendered
]

{ #category : 'initialize' }
LuiFormInputComponent >> initializeNamed: aName [
	super initializeNamed: aName.
	self callback: [ :value | self handleCallbackValue: value ]
]

{ #category : 'rendering' }
LuiFormInputComponent >> inputErrorMessage [
	^ 'In error - needs to be implemented in more detail'
]

{ #category : 'callbacks' }
LuiFormInputComponent >> logApplyCallbackValue: value [
	Transcript
		cr;
		show: 'applyCallbackValue: ' , value printString , ' in component: '
				, self componentName , '(' , self class name , ') to slot: '
				, ([ self slotDefinition slotName asString ] on: Error do: [:s | s return: '<nil>']);
		cr
]

{ #category : 'attributes' }
LuiFormInputComponent >> name [
	^ self attributes name
]

{ #category : 'attributes' }
LuiFormInputComponent >> name: aName [ 
	self attributes name: aName
]

{ #category : 'attributes' }
LuiFormInputComponent >> placeholderAttribute [
	^ self attributes placeholderAttribute
]

{ #category : 'rendering' }
LuiFormInputComponent >> preventDefaultAndShowError [
	self errorMessageIdSelector ifNil: [ ^ nil ].
	^ JSStream
		on: (
'event.preventDefault();$("<1s>").text("<2s>").removeClass("<3s>").addClass("<4s>");'
			expandMacrosWith: self errorMessageIdSelector
			with: self inputErrorMessage
			with: LuiCssClassesMap /#hideErrorMessage
			with: LuiCssClassesMap /#showErrorMessage)
]
