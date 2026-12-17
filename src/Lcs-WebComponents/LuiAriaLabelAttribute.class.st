Class {
	#name : 'LuiAriaLabelAttribute',
	#superclass : 'LuiComponentAttribute',
	#category : 'Lcs-WebComponents-Attributes',
	#package : 'Lcs-WebComponents',
	#tag : 'Attributes'
}

{ #category : 'generated method' }
LuiAriaLabelAttribute class >> attributeName [
	^ #'aria-label'
]

{ #category : 'generated method' }
LuiAriaLabelAttribute >> ariaLabel [
	^ self cachedValue
]

{ #category : 'generated method' }
LuiAriaLabelAttribute >> ariaLabel: anObject [
	^ self valueBlock: [ anObject ]
]

{ #category : 'generated method' }
LuiAriaLabelAttribute >> tagAttributeSetterSelector [
	^ #attributeAt:put:
]
