Class {
	#name : 'LuiRequiredAttribute',
	#superclass : 'LuiComponentAttribute',
	#category : 'Lcs-WebComponents-Attributes',
	#package : 'Lcs-WebComponents',
	#tag : 'Attributes'
}

{ #category : 'constant' }
LuiRequiredAttribute class >> attributeName [
	^ 'required'
]

{ #category : 'command' }
LuiRequiredAttribute >> beOptional [
	self valueBlock: [ false ]
]

{ #category : 'command' }
LuiRequiredAttribute >> beRequired [
	self valueBlock: [ true ]
]

{ #category : 'initialize' }
LuiRequiredAttribute >> initialize [
	super initialize.
	self valueBlock: [ false ]
]

{ #category : 'testing' }
LuiRequiredAttribute >> isOptional [
	^ self isRequired ~~ true
]

{ #category : 'testing' }
LuiRequiredAttribute >> isRequired [
	^ self attributeValue == true
]

{ #category : 'api' }
LuiRequiredAttribute >> required [
	^ self cachedValue
]

{ #category : 'api' }
LuiRequiredAttribute >> required: aBoolean [
	self valueBlock: [ aBoolean ]
]
