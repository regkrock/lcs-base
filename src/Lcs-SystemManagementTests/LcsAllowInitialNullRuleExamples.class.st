Class {
	#name : 'LcsAllowInitialNullRuleExamples',
	#superclass : 'LcsExamples',
	#category : 'Lcs-SystemManagementTests-Examples',
	#package : 'Lcs-SystemManagementTests',
	#tag : 'Examples'
}

{ #category : 'as yet unclassified' }
LcsAllowInitialNullRuleExamples >> ruleWithInitialNullAllowed [
	<gtExample>
	| rule slot|
	slot := LcsStringSlot new.
	slot allowInitialNull: true.
	rule := LcsAllowInitialNullRule new.
	slot addValidationRule: rule.
	self assert: rule description equals: rule defaultDescription.
	self assert: rule errorMessage equals: rule defaultErrorMessage.
	self assert: rule auditMessage equals: rule defaultAuditMessage.

	self assert: (rule isValid: '' domainObject: 'xxx' oldValue: nil).
	self assert: (rule isValid: 'abc' domainObject: 'xxx' oldValue: nil).
	self assert: (rule isValid: 'abc' domainObject: 'xxx' oldValue: 'def').
	self assert: (rule isValid: 'abc' domainObject: 'xxx' oldValue: '').
	self deny: (rule isValid: '' domainObject: 'xxx' oldValue: 'abc').
	self deny: (rule isValid: nil domainObject: 'xxx' oldValue: nil).
	self deny: (rule isValid: nil domainObject: 'xxx' oldValue: '').
]

{ #category : 'as yet unclassified' }
LcsAllowInitialNullRuleExamples >> ruleWithInitialNullNotAllowed [
	<gtExample>
	| rule slot|
	slot := LcsStringSlot new.
	slot allowInitialNull: false.
	rule := LcsAllowInitialNullRule new.
	slot addValidationRule: rule.
	self assert: rule description equals: rule defaultDescription.
	self assert: rule errorMessage equals: rule defaultErrorMessage.
	self assert: rule auditMessage equals: rule defaultAuditMessage.

	self deny: (rule isValid: '' domainObject: 'xxx' oldValue: nil).
	self assert: (rule isValid: 'abc' domainObject: 'xxx' oldValue: nil).
	self assert: (rule isValid: 'abc' domainObject: 'xxx' oldValue: 'def').
	self assert: (rule isValid: 'abc' domainObject: 'xxx' oldValue: '').
	self deny: (rule isValid: '' domainObject: 'xxx' oldValue: 'abc').
	self deny: (rule isValid: nil domainObject: 'xxx' oldValue: nil).
	self deny: (rule isValid: nil domainObject: 'xxx' oldValue: '').
]
