Class {
	#name : 'LcsAllowInitialNilRule',
	#superclass : 'LcsBaseValidationRule',
	#category : 'Lcs-SystemManagement-Slot',
	#package : 'Lcs-SystemManagement',
	#tag : 'Slot'
}

{ #category : 'validation' }
LcsAllowInitialNilRule >> audit: aValue context: aDomainObject [
	^ false
]

{ #category : 'defaults' }
LcsAllowInitialNilRule >> defaultAuditMessage [
	^ 'Nil is not allowed'
]

{ #category : 'defaults' }
LcsAllowInitialNilRule >> defaultConditionBlock [
	^ [ :value :parentDomainObject :oldValue | 
		self isSatisfiedBy: value domainObject: parentDomainObject oldValue: oldValue ]
]

{ #category : 'defaults' }
LcsAllowInitialNilRule >> defaultDescription [
	^ 'Nil Valid For Initialization Rule'
]

{ #category : 'defaults' }
LcsAllowInitialNilRule >> defaultErrorMessage [
	^ 'Attempt to initialize slot with nil when in a state other than initialization'
]

{ #category : 'defaults' }
LcsAllowInitialNilRule >> isSatisfiedBy: value domainObject: aDomainObject oldValue: oldValue [ 
	oldValue notNil ifTrue: [ ^ false ].
	value notNil ifTrue: [ ^ false ].
	self slotDefinition isInitialNilAllowed
		ifTrue: [ ^ true ]
		ifFalse: [ 	
			LcsRuleValidationError
				signalInvalidValue: value
				rule: self
				inSlot: self slotDefinition
				oldValue: oldValue
				context: aDomainObject.
			^ false]
]
