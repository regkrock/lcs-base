Class {
	#name : 'LuiPopoverTargetAttribute',
	#superclass : 'LuiComponentAttribute',
	#category : 'Lcs-WebComponents-Attributes',
	#package : 'Lcs-WebComponents',
	#tag : 'Attributes'
}

{ #category : 'generated method' }
LuiPopoverTargetAttribute class >> attributeName [
	^ 'popovertarget'
]

{ #category : 'generated method' }
LuiPopoverTargetAttribute >> popovertarget [
	^ self cachedValue
]

{ #category : 'generated method' }
LuiPopoverTargetAttribute >> popovertarget: anObject [
	^ self valueBlock: [ anObject ]
]

{ #category : 'generated method' }
LuiPopoverTargetAttribute >> tagAttributeSetterSelector [
	^ #attributeAt:put:
]
