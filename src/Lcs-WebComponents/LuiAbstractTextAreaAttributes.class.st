Class {
	#name : 'LuiAbstractTextAreaAttributes',
	#superclass : 'LuiFormInputAttributes',
	#category : 'Lcs-WebComponents-Attributes',
	#package : 'Lcs-WebComponents',
	#tag : 'Attributes'
}

{ #category : 'attributes - accessing' }
LuiAbstractTextAreaAttributes >> autocomplete [
	self hasAutocompleteAttribute ifFalse: [ ^ nil ].
	^ self autocompleteAttribute autocomplete
]

{ #category : 'attributes - accessing' }
LuiAbstractTextAreaAttributes >> autocomplete: aString [
	^ self autocompleteAttribute autocomplete: aString
]

{ #category : 'attributes' }
LuiAbstractTextAreaAttributes >> autocompleteAttribute [
	^ self lazyInitializedAttribute: LuiAutocompleteAttribute
]

{ #category : 'testing' }
LuiAbstractTextAreaAttributes >> hasAutocompleteAttribute [
	^ self hasAttribute: LuiAutocompleteAttribute attributeName
]

{ #category : 'generated method' }
LuiAbstractTextAreaAttributes >> hasMaxLengthAttribute [
	^ self hasAttribute: LuiMaxLengthAttribute attributeName
]

{ #category : 'generated method' }
LuiAbstractTextAreaAttributes >> hasMinLengthAttribute [
	^ self hasAttribute: LuiMinLengthAttribute attributeName
]

{ #category : 'testing' }
LuiAbstractTextAreaAttributes >> hasPlaceholderAttribute [
	^ self hasAttribute: LuiPlaceholderAttribute attributeName
]

{ #category : 'generated method' }
LuiAbstractTextAreaAttributes >> maxLength [
	self hasMaxLengthAttribute ifFalse: [ ^ nil ].
	^ self maxLengthAttribute attributeValue
]

{ #category : 'generated method' }
LuiAbstractTextAreaAttributes >> maxLength: anObject [
	self maxLengthAttribute maxLength: anObject
]

{ #category : 'generated method' }
LuiAbstractTextAreaAttributes >> maxLengthAttribute [
	^ self lazyInitializedAttribute: LuiMaxLengthAttribute
]

{ #category : 'generated method' }
LuiAbstractTextAreaAttributes >> minLength [
	self hasMinLengthAttribute ifFalse: [ ^ nil ].
	^ self minLengthAttribute attributeValue
]

{ #category : 'generated method' }
LuiAbstractTextAreaAttributes >> minLength: anObject [
	self minLengthAttribute minLength: anObject
]

{ #category : 'generated method' }
LuiAbstractTextAreaAttributes >> minLengthAttribute [
	^ self lazyInitializedAttribute: LuiMinLengthAttribute
]

{ #category : 'attributes - accessing' }
LuiAbstractTextAreaAttributes >> placeholder [
	self hasPlaceholderAttribute ifFalse: [ ^ nil ].
	^ self placeholderAttribute placeholder
]

{ #category : 'attributes - accessing' }
LuiAbstractTextAreaAttributes >> placeholder: aString [
	^ self placeholderAttribute placeholder: aString
]

{ #category : 'attributes' }
LuiAbstractTextAreaAttributes >> placeholderAttribute [
	^ self lazyInitializedAttribute: LuiPlaceholderAttribute
]
