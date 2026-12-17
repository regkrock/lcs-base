Class {
	#name : 'LuiMaxLengthAttribute',
	#superclass : 'LuiComponentAttribute',
	#category : 'Lcs-WebComponents-Attributes',
	#package : 'Lcs-WebComponents',
	#tag : 'Attributes'
}

{ #category : 'generated method' }
LuiMaxLengthAttribute class >> attributeName [
	^ #maxLength
]

{ #category : 'generated method' }
LuiMaxLengthAttribute >> maxLength [
	^ self cachedValue
]

{ #category : 'generated method' }
LuiMaxLengthAttribute >> maxLength: anObject [
	^ self valueBlock: [ anObject ]
]
