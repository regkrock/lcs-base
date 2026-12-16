Class {
	#name : 'LuiMinAttribute',
	#superclass : 'LuiComponentAttribute',
	#category : 'Lcs-WebComponents-Attributes',
	#package : 'Lcs-WebComponents',
	#tag : 'Attributes'
}

{ #category : 'generated method' }
LuiMinAttribute class >> attributeName [
	^ #min
]

{ #category : 'as yet unclassified' }
LuiMinAttribute >> _attributeValueString [
	(self _attributeValue isKindOf: Date) ifTrue: [ ^ self _attributeValue yyyymmdd ].
	^ super cachedValueString
]

{ #category : 'rendering' }
LuiMinAttribute >> attributeObjectForTag: aTagBrush [ 
	(self cachedValue isKindOf: Date) ifTrue: [ ^ self cachedValue yyyymmdd ].
	^ super  attributeObjectForTag: aTagBrush 
]

{ #category : 'as yet unclassified' }
LuiMinAttribute >> cachedValueString [
	(self cachedValue isKindOf: Date) ifTrue: [ ^ self cachedValue yyyymmdd ].
	^ super cachedValueString
]

{ #category : 'generated method' }
LuiMinAttribute >> min [
	^ self cachedValue
]

{ #category : 'generated method' }
LuiMinAttribute >> min: anObject [
	^ self valueBlock: [ anObject ]
]

{ #category : 'generated method' }
LuiMinAttribute >> tagAttributeSetterSelector [
	^ #min:
]
