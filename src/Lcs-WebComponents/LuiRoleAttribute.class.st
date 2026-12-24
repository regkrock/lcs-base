Class {
	#name : 'LuiRoleAttribute',
	#superclass : 'LuiComponentAttribute',
	#category : 'Lcs-WebComponents-Attributes',
	#package : 'Lcs-WebComponents',
	#tag : 'Attributes'
}

{ #category : 'generated method' }
LuiRoleAttribute class >> attributeName [
	^ #role
]

{ #category : 'generated method' }
LuiRoleAttribute >> role [
	^ self cachedValue
]

{ #category : 'generated method' }
LuiRoleAttribute >> role: anObject [
	^ self valueBlock: [ anObject ]
]

{ #category : 'generated method' }
LuiRoleAttribute >> tagAttributeSetterSelector [
	^ #attributeAt:put:
]
