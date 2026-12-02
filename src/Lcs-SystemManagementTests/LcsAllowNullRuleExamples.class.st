Class {
	#name : 'LcsAllowNullRuleExamples',
	#superclass : 'LcsExamples',
	#category : 'Lcs-SystemManagementTests-Examples',
	#package : 'Lcs-SystemManagementTests',
	#tag : 'Examples'
}

{ #category : 'as yet unclassified' }
LcsAllowNullRuleExamples >> ruleWithNullAllowed [
	<gtExample>
	| rule slot|
	slot := LcsStringSlot new.
	slot allowNull: true.
	rule := LcsAllowNullRule new.
	slot addValidationRule: rule.
	self assert: rule description equals: rule defaultDescription.
	self assert: rule errorMessage equals: rule defaultErrorMessage.
	self assert: rule auditMessage equals: rule defaultAuditMessage.

	self assert: (rule isValid: '' domainObject: 'xxx' oldValue: nil).
	self assert: (rule isValid: 'abc' domainObject: 'xxx' oldValue: nil).
	self assert: (rule isValid: 'abc' domainObject: 'xxx' oldValue: 'def').
	self assert: (rule isValid: 'abc' domainObject: 'xxx' oldValue: '').
	self assert: (rule isValid: '' domainObject: 'xxx' oldValue: '').
	self assert: (rule isValid: '' domainObject: 'xxx' oldValue: 'abc').
	self deny: (rule isValid: nil domainObject: 'xxx' oldValue: nil).
	self deny: (rule isValid: nil domainObject: 'xxx' oldValue: 'nil').
	self deny: (rule isValid: nil domainObject: 'xxx' oldValue: '').
]

{ #category : 'as yet unclassified' }
LcsAllowNullRuleExamples >> ruleWithNullNotAllowed [
	<gtExample>
	| rule slot|
	slot := LcsStringSlot new.
	slot allowNull: false.
	rule := LcsAllowNullRule new.
	slot addValidationRule: rule.
	self assert: rule description equals: rule defaultDescription.
	self assert: rule errorMessage equals: rule defaultErrorMessage.
	self assert: rule auditMessage equals: rule defaultAuditMessage.

	self deny: (rule isValid: '' domainObject: 'xxx' oldValue: nil).
	self assert: (rule isValid: 'abc' domainObject: 'xxx' oldValue: nil).
	self assert: (rule isValid: 'abc' domainObject: 'xxx' oldValue: 'def').
	self assert: (rule isValid: 'abc' domainObject: 'xxx' oldValue: '').
	self deny: (rule isValid: '' domainObject: 'xxx' oldValue: '').
	self deny: (rule isValid: '' domainObject: 'xxx' oldValue: 'abc').
	self deny: (rule isValid: nil domainObject: 'xxx' oldValue: nil).
	self deny: (rule isValid: nil domainObject: 'xxx' oldValue: 'nil').
	self deny: (rule isValid: nil domainObject: 'xxx' oldValue: '').
]
