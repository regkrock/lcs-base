Class {
	#name : 'LuiMaxAttribute',
	#superclass : 'LuiComponentAttribute',
	#category : 'Lcs-WebComponents-Attributes',
	#package : 'Lcs-WebComponents',
	#tag : 'Attributes'
}

{ #category : 'generated method' }
LuiMaxAttribute class >> attributeName [
	^ #max
]

{ #category : 'generated method' }
LuiMaxAttribute >> _attributeValueString [
	(self _attributeValue isKindOf: Date) ifTrue: [ ^ self _attributeValue yyyymmdd ].
	^ super cachedValueString
]

{ #category : 'generated method' }
LuiMaxAttribute >> attributeObjectForTag: aTagBrush [ 
	(self cachedValue isKindOf: Date) ifTrue: [ ^ self cachedValue yyyymmdd ].
	^ super  attributeObjectForTag: aTagBrush 
]

{ #category : 'generated method' }
LuiMaxAttribute >> cachedValueString [
	(self cachedValue isKindOf: Date) ifTrue: [ ^ self cachedValue yyyymmdd ].
	^ super cachedValueString
]

{ #category : 'generated method' }
LuiMaxAttribute >> max [
	^ self cachedValue
]

{ #category : 'generated method' }
LuiMaxAttribute >> max: anObject [
	^ self valueBlock: [ anObject ]
]

{ #category : 'generated method' }
LuiMaxAttribute >> tagAttributeSetterSelector [
	^ #max:
]
