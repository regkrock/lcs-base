Class {
	#name : 'LuiMaxLengthAttribute',
	#superclass : 'LuiComponentAttribute',
	#category : 'Lcs-WebComponents',
	#package : 'Lcs-WebComponents'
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
