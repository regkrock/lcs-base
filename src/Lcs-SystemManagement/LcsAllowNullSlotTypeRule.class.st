Class {
	#name : 'LcsAllowNullSlotTypeRule',
	#superclass : 'LcsBaseSlotTypeRule',
	#instVars : [
		'slotType',
		''
	],
	#category : 'Lcs-SystemManagement-Slot',
	#package : 'Lcs-SystemManagement',
	#tag : 'Slot'
}

{ #category : 'defaults' }
LcsAllowNullSlotTypeRule >> defaultConditionBlock [
	^ [ :value :parentDomainObject :oldValue | 	
		self isSatisfiedBy: value domainObject: parentDomainObject oldValue: oldValue ]
]

{ #category : 'defaults' }
LcsAllowNullSlotTypeRule >> defaultDescription [
	^ 'Null Slot Type Allowed'
]

{ #category : 'defaults' }
LcsAllowNullSlotTypeRule >> defaultErrorMessage [
	^ 'Null is not allowed in slot'
]

{ #category : 'testing' }
LcsAllowNullSlotTypeRule >> isInitialNullAllowed [
	^ self slotDefinition
		ifNil: [ false ]
		ifNotNil: [ :slot | slot allowInitialNull ]
]

{ #category : 'testing' }
LcsAllowNullSlotTypeRule >> isNullAllowed [
	^ self slotDefinition
		ifNil: [ false ]
		ifNotNil: [ :slot | slot allowNull ]
]

{ #category : 'testing' }
LcsAllowNullSlotTypeRule >> isNullObject: value [ 
	^ self slotDefinition ifNil: [ false ] ifNotNil: [ :slot | slot isNullObject: value  ] 
]

{ #category : 'defaults' }
LcsAllowNullSlotTypeRule >> isSatisfiedBy: value domainObject: parentDomainObject oldValue: oldValue [ 
	(value isKindOf: self slotType ) ifTrue: [ ^ true ].
	self signalInvalidSlotTypeError: value for: parentDomainObject.
	^ false
]

{ #category : 'accessing' }
LcsAllowNullSlotTypeRule >> slotType [
	^ slotType
]

{ #category : 'accessing' }
LcsAllowNullSlotTypeRule >> slotType: anObject [
	slotType := anObject
]
