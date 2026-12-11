Class {
	#name : 'LcsAllowInitialNullRule',
	#superclass : 'LcsBaseValidationRule',
	#instVars : [
		'nullInstance'
	],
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
	value = self nullInstance ifFalse: [ ^ false ].
	self slotDefinition isInitialNullAllowed ifTrue: [ ^ true ].

	LcsRuleValidationError
		signalInvalidValue: value
		rule: self
		inSlot: self slotDefinition
		oldValue: oldValue
		context: aDomainObject.
	^ false
]

{ #category : 'accessing' }
LcsAllowInitialNullRule >> nullInstance [
	^ nullInstance
]

{ #category : 'accessing' }
LcsAllowInitialNullRule >> nullInstance: anObject [
	nullInstance := anObject
]
