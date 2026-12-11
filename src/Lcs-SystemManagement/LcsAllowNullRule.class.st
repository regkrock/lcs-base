Class {
	#name : 'LcsAllowNullRule',
	#superclass : 'LcsBaseValidationRule',
	#instVars : [
		'nullInstance'
	],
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
LcsAllowNullRule >> isSatisfiedBy: aValue domainObject: aDomainObject oldValue: anOldValue [
	(self slotDefinition isNullObject: aValue) ifFalse: [ ^ false ].
	self slotDefinition isNullAllowed ifTrue: [ ^ true ].

	LcsRuleValidationError
		signalInvalidValue: aValue
		rule: self
		inSlot: self slotDefinition
			oldValue: anOldValue
		context: aDomainObject.
		
	^ false
]

{ #category : 'accessing' }
LcsAllowNullRule >> nullInstance [
	^ nullInstance
]

{ #category : 'accessing' }
LcsAllowNullRule >> nullInstance: anObject [
	nullInstance := anObject
]
