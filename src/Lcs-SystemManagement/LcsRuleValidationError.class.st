Class {
	#name : 'LcsRuleValidationError',
	#superclass : 'LcsSlotValidationBaseError',
	#category : 'Lcs-SystemManagement-Error',
	#package : 'Lcs-SystemManagement',
	#tag : 'Error'
}

{ #category : 'validations' }
LcsRuleValidationError class >> signalInvalidValue: aValue rule: aRule inSlot: aSlotDefinition oldValue: anOldValue context: aDomainObject [ 
	^ self new
		signalInvalidValue: aValue
		rule: aRule
		inSlot: aSlotDefinition
		context: aDomainObject
		oldValue: anOldValue
]

{ #category : 'gt viewls' }
LcsRuleValidationError >> gtValidationRulesView: aView [
	<gtView>
	<gtExceptionView>
	^ aView list
		title: 'Validation Rules';
		priority: 2;
		object: [ self rule ]
]

{ #category : 'validations' }
LcsRuleValidationError >> signalInvalidValue: aValue rule: aRule inSlot: aSlotDefinition context: aDomainObject oldValue: anOldValue [ 
	self value: aValue.
	self rule: aRule.
	self slotDefinition: aSlotDefinition.
	self context: aDomainObject.
	self oldValue: anOldValue.
	self signal: aRule validationErrorMessage.
	^ self
]
