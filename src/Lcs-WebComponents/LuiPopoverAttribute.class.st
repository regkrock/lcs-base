Class {
	#name : 'LuiPopoverAttribute',
	#superclass : 'LuiComponentAttribute',
	#category : 'Lcs-WebComponents',
	#package : 'Lcs-WebComponents'
}

{ #category : 'generated method' }
LuiPopoverAttribute class >> attributeName [
	^ #popover
]

{ #category : 'generated method' }
LuiPopoverAttribute >> popover [
	^ self cachedValue
]

{ #category : 'generated method' }
LuiPopoverAttribute >> popover: anObject [
	^ self valueBlock: [ anObject ]
]

{ #category : 'generated method' }
LuiPopoverAttribute >> tagAttributeSetterSelector [
	^ #attributeAt:put:
]
