Class {
	#name : 'LcsAllowNullRule',
	#superclass : 'LcsBaseValidationRule',
	#category : 'Lcs-SystemManagement-Slot',
	#package : 'Lcs-SystemManagement',
	#tag : 'Slot'
}

{ #category : 'defaults' }
LcsAllowNullRule >> defaultConditionBlock [
	^ [ :value :parentDomainObject :oldValue | 
		self isSatisfiedBy: value domainObject: parentDomainObject oldValue: oldValue ]
]

{ #category : 'defaults' }
LcsAllowNullRule >> defaultDescription [
	^ 'Is Null Valid Rule'
]

{ #category : 'defaults' }
LcsAllowNullRule >> defaultErrorMessage [
	^ 'Attempt to set slot to null when null not allowed'
]

{ #category : 'defaults' }
LcsAllowNullRule >> isSatisfiedBy: value domainObject: domainObject oldValue: oldValue [
	value isNil ifTrue: [ ^ false ].
	(self slotDefinition isNullObject: value)
		ifTrue: [ ^ self slotDefinition isNullAllowed ].
	^ true
]
