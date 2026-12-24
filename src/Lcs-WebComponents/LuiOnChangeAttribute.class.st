Class {
	#name : 'LuiOnChangeAttribute',
	#superclass : 'LuiJavascriptAttribute',
	#category : 'Lcs-WebComponents-Attributes',
	#package : 'Lcs-WebComponents',
	#tag : 'Attributes'
}

{ #category : 'generated method' }
LuiOnChangeAttribute class >> attributeName [
	^ #onChange
]

{ #category : 'rendering' }
LuiOnChangeAttribute >> attributeObjectForTag: aTagBrush [
	^ self cachedValue 
		html: aTagBrush;
		yourself
]

{ #category : 'generated method' }
LuiOnChangeAttribute >> onChange [
	^ self cachedValue
]

{ #category : 'generated method' }
LuiOnChangeAttribute >> onChange: anObject [
	^ self valueBlock: [ anObject ]
]
