Class {
	#name : 'LcsAllowNilRule',
	#superclass : 'LcsBaseValidationRule',
	#category : 'Lcs-SystemManagement-Slot',
	#package : 'Lcs-SystemManagement',
	#tag : 'Slot'
}

{ #category : 'defaults' }
LcsAllowNilRule >> defaultConditionBlock [
	^ [ :value :parentDomainObject :oldValue | self isValid: value domainObject: parentDomainObject oldValue: oldValue ]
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
LcsAllowNilRule >> isValid: value domainObject: domainObject oldValue: oldValue [
	value isNil ifTrue: [ ^ self slotDefinition isNilAllowed ]. 
	^true
]
