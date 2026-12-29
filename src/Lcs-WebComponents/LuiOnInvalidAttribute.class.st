Class {
	#name : 'LuiOnInvalidAttribute',
	#superclass : 'LuiJavascriptAttribute',
	#category : 'Lcs-WebComponents-Attributes',
	#package : 'Lcs-WebComponents',
	#tag : 'Attributes'
}

{ #category : 'generated method' }
LuiOnInvalidAttribute class >> attributeName [
	^ #onInvalid
]

{ #category : 'rendering' }
LuiOnInvalidAttribute >> attributeObjectForTag: aTagBrush [
	^ self cachedValue
]

{ #category : 'generated method' }
LuiOnInvalidAttribute >> onInvalid [
	^ self cachedValue
]

{ #category : 'generated method' }
LuiOnInvalidAttribute >> onInvalid: anObject [
	^ self valueBlock: [ anObject ]
]
