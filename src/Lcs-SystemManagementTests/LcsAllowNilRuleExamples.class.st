Class {
	#name : 'LcsAllowNilRuleExamples',
	#superclass : 'LcsExamples',
	#category : 'Lcs-SystemManagementTests-Examples',
	#package : 'Lcs-SystemManagementTests',
	#tag : 'Examples'
}

{ #category : 'examples' }
LcsAllowNilRuleExamples >> ruleWithNilAllowed [
	<gtExample>
	| rule slot|
	slot := LcsStringSlot new.
	slot allowNil: true.
	rule := LcsAllowNilRule new.
	slot addValidationRule: rule.
	self assert: rule description equals: rule defaultDescription.
	self assert: rule errorMessage equals: rule defaultErrorMessage.
	self assert: rule auditMessage equals: rule defaultAuditMessage.

	self assert: (rule isValid: nil domainObject: 'xxx' oldValue: nil).
	self assert: (rule isValid: nil domainObject: 'xxx' oldValue: 'def').
	self assert: (rule isValid: 'abc' domainObject: 'xxx' oldValue: nil).
	self assert: (rule isValid: 'abc' domainObject: 'xxx' oldValue: 'def').
	self assert: (rule isValid: '' domainObject: 'xxx' oldValue: nil).
	self assert: (rule isValid: '' domainObject: 'xxx' oldValue: 'abc').
	self assert: (rule isValid: nil domainObject: 'xxx' oldValue: nil).
	self assert: (rule isValid: nil domainObject: 'xxx' oldValue: 'nil').
	self assert: (rule isValid: nil domainObject: 'xxx' oldValue: '').
]

{ #category : 'examples' }
LcsAllowNilRuleExamples >> ruleWithNilNotAllowed [
	<gtExample>
	| rule slot|
	slot := LcsStringSlot new.
	slot allowNil: false.
	rule := LcsAllowNilRule new.
	slot addValidationRule: rule.
	self assert: rule description equals: rule defaultDescription.
	self assert: rule errorMessage equals: rule defaultErrorMessage.
	self assert: rule auditMessage equals: rule defaultAuditMessage.

	self deny: (rule isValid: nil domainObject: 'xxx' oldValue: nil).
	self deny: (rule isValid: nil domainObject: 'xxx' oldValue: 'def').
	self assert: (rule isValid: 'abc' domainObject: 'xxx' oldValue: nil).
	self assert: (rule isValid: 'abc' domainObject: 'xxx' oldValue: 'def').
	self assert: (rule isValid: '' domainObject: 'xxx' oldValue: nil).
	self assert: (rule isValid: '' domainObject: 'xxx' oldValue: 'abc').
	self deny: (rule isValid: nil domainObject: 'xxx' oldValue: nil).
	self deny: (rule isValid: nil domainObject: 'xxx' oldValue: 'nil').
	self deny: (rule isValid: nil domainObject: 'xxx' oldValue: '').
]
