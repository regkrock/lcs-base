Class {
	#name : 'LcsAllowNilRule',
	#superclass : 'LcsBaseValidationRule',
	#category : 'Lcs-SystemManagement-Slot',
	#package : 'Lcs-SystemManagement',
	#tag : 'Slot'
}

{ #category : 'defaults' }
LcsAllowNilRule >> defaultConditionBlock [
	^ [ :value :parentDomainObject :oldValue | self isSatisfiedBy: value domainObject: parentDomainObject oldValue: oldValue ]
]

{ #category : 'defaults' }
LcsAllowNilRule >> defaultDescription [
	^ 'Is Nil Valid Rule'
]

{ #category : 'defaults' }
LcsAllowNilRule >> defaultErrorMessage [
	^ 'Attempt to set slot to nil when nil not allowed'
]

{ #category : 'testing' }
LcsAllowNilRule >> isSatisfiedBy: aValue domainObject: aDomainObject oldValue: anOldValue [
	aValue notNil ifTrue: [ ^ false ].
	self slotDefinition isNilAllowed
		ifTrue: [ ^ true ]
		ifFalse: [ 	
			LcsRuleValidationError
				signalInvalidValue: aValue
				rule: self
				inSlot: self slotDefinition
				oldValue: anOldValue
				context: aDomainObject.
			^ false]
]
