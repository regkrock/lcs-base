Class {
	#name : 'LuiMinLengthAttribute',
	#superclass : 'LuiComponentAttribute',
	#category : 'Lcs-WebComponents-Attributes',
	#package : 'Lcs-WebComponents',
	#tag : 'Attributes'
}

{ #category : 'generated method' }
LuiMinLengthAttribute class >> attributeName [
	^ #lcsMinLength
]

{ #category : 'generated method' }
LuiMinLengthAttribute >> minLength [
	^ self cachedValue
]

{ #category : 'generated method' }
LuiMinLengthAttribute >> minLength: anObject [
	^ self valueBlock: [ anObject ]
]
