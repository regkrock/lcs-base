Class {
	#name : 'LcsAllowInitialNilSlotTypeRule',
	#superclass : 'LcsBaseSlotTypeRule',
	#category : 'Lcs-SystemManagement-Slot',
	#package : 'Lcs-SystemManagement',
	#tag : 'Slot'
}

{ #category : 'defaults' }
LcsAllowInitialNilSlotTypeRule >> defaultConditionBlock [
	^ [ :value :parentDomainObject :oldValue | self isSatisfiedBy: value context: parentDomainObject oldValue: oldValue ]
]

{ #category : 'defaults' }
LcsAllowInitialNilSlotTypeRule >> defaultDescription [
	^ 'Nil Slot Type Allowed On Initialization'
]

{ #category : 'defaults' }
LcsAllowInitialNilSlotTypeRule >> defaultErrorMessage [
	^ 'Nil is not allowed in slot'
]

{ #category : 'testing' }
LcsAllowInitialNilSlotTypeRule >> isNilAllowed [
	^ self slotDefinition ifNil: [ false ] ifNotNil: [ :slot | slot allowInitialNil ] 
]

{ #category : 'testing' }
LcsAllowInitialNilSlotTypeRule >> isNilRule [
	^ true
]

{ #category : 'defaults' }
LcsAllowInitialNilSlotTypeRule >> isSatisfiedBy: value context: parentDomainObject oldValue: oldValue [
	value notNil ifTrue: [ ^ false ].
	oldValue notNil
		ifTrue: [ self signalInvalidSlotTypeError: value for: parentDomainObject.
			^ false ].
	self isNilAllowed
		ifTrue: [ ^ true ]
		ifFalse: [ self signalInvalidSlotTypeError: value for: parentDomainObject.
			^ false ]
]

{ #category : 'defaults' }
LcsAllowInitialNilSlotTypeRule >> validateValue: value domainObject: parentDomainObject oldValue: oldValue [ 
	value isNil ifFalse: [ ^ true ].
	self isNilAllowed ifTrue: [ ^ true ].
	self signalInvalidSlotTypeError: value for: parentDomainObject.
	^ false
]
