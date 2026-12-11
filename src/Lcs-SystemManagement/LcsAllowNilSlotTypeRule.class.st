Class {
	#name : 'LcsAllowNilSlotTypeRule',
	#superclass : 'LcsBaseSlotTypeRule',
	#category : 'Lcs-SystemManagement-Slot',
	#package : 'Lcs-SystemManagement',
	#tag : 'Slot'
}

{ #category : 'validation' }
LcsAllowNilSlotTypeRule >> audit: aValue context: aDomainObject [
	"Ignore this rule when auditing as this is a transitory state only applicable to the initial creation of the object. Its state must change for it to be saved" 
	^ false
]

{ #category : 'defaults' }
LcsAllowNilSlotTypeRule >> defaultConditionBlock [
	^ [ :value :parentDomainObject :oldValue | 
		self isSatisfiedBy: value domainObject: parentDomainObject oldValue: oldValue  ]
]

{ #category : 'defaults' }
LcsAllowNilSlotTypeRule >> defaultDescription [
	^ 'Nil Slot Type Allowed'
]

{ #category : 'defaults' }
LcsAllowNilSlotTypeRule >> defaultErrorMessage [
	^ 'Nil is not allowed in slot'
]

{ #category : 'testing' }
LcsAllowNilSlotTypeRule >> isInitialNilAllowed [
	^ self slotDefinition ifNil: [ false ] ifNotNil: [ :slot | slot allowInitialNil ]
]

{ #category : 'testing' }
LcsAllowNilSlotTypeRule >> isNilAllowed [
	^ self slotDefinition ifNil: [ false ] ifNotNil: [ :slot | slot allowNil ] 
]

{ #category : 'testing' }
LcsAllowNilSlotTypeRule >> isNilRule [
	^ true
]

{ #category : 'defaults' }
LcsAllowNilSlotTypeRule >> isSatisfiedBy: value domainObject: parentDomainObject oldValue: oldValue [ 
	value isNil ifFalse: [ ^ false ].
	self isNilAllowed ifTrue: [ ^ true ].
	self isInitialNilAllowed ifTrue: [
		oldValue isNil 
			ifTrue: [ ^true ]
			ifFalse: [
				self signalInvalidSlotTypeError: value for: parentDomainObject .
				^ false ] ].
	self signalInvalidSlotTypeError: value for: parentDomainObject .
	^ false
]
