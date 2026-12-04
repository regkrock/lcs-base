Class {
	#name : 'LcsAllowInitialNullRule',
	#superclass : 'LcsBaseValidationRule',
	#category : 'Lcs-SystemManagement-Slot',
	#package : 'Lcs-SystemManagement',
	#tag : 'Slot'
}

{ #category : 'defaults' }
LcsAllowInitialNullRule >> defaultAuditMessage [
	^ 'Null is not allowed'
]

{ #category : 'defaults' }
LcsAllowInitialNullRule >> defaultConditionBlock [
	^ [ :value :parentDomainObject :oldValue | 
		self isSatisfiedBy: value domainObject: parentDomainObject oldValue: oldValue ]
]

{ #category : 'defaults' }
LcsAllowInitialNullRule >> defaultDescription [
	^ 'Is Null Valid For Initialization Rule'
]

{ #category : 'defaults' }
LcsAllowInitialNullRule >> defaultErrorMessage [
	^ 'Attempt to initialize slot with null when in a state other than initialization'
]

{ #category : 'testing' }
LcsAllowInitialNullRule >> isSatisfiedBy: value domainObject: aDomainObject oldValue: oldValue [
	oldValue notNil ifTrue: [ ^ false ].
	(self slotDefinition isNullObject: value) ifFalse: [ ^ false ].
	self slotDefinition isInitialNullAllowed 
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
