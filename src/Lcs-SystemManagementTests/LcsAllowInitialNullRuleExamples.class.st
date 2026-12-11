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
	slot beAllowInitialNull.

	rule := slot validationRules first.
	self assert: (rule isKindOf: LcsAllowInitialNullRule).
	self assert: rule description equals: rule defaultDescription.
	self assert: rule errorMessage equals: rule defaultErrorMessage.
	self assert: rule auditMessage equals: rule defaultAuditMessage.

	self assert: (rule isSatisfiedBy: '' domainObject: 'xxx' oldValue: nil).
	self deny: (rule isSatisfiedBy: 'abc' domainObject: 'xxx' oldValue: nil).
	self deny: (rule isSatisfiedBy: 'abc' domainObject: 'xxx' oldValue: 'def').
	self deny: (rule isSatisfiedBy: 'abc' domainObject: 'xxx' oldValue: '').
	self deny: (rule isSatisfiedBy: '' domainObject: 'xxx' oldValue: 'abc').
	self deny: (rule isSatisfiedBy: nil domainObject: 'xxx' oldValue: nil).
	self deny: (rule isSatisfiedBy: nil domainObject: 'xxx' oldValue: '').
]

{ #category : 'as yet unclassified' }
LcsAllowInitialNullRuleExamples >> ruleWithInitialNullNotAllowed [
	<gtExample>
	| rule slot|
	slot := LcsStringSlot new.
	self deny: slot allowInitialNull equals: true.
	slot allowInitialNull: false.
	rule := (LcsAllowInitialNullRule new
				nullInstance: '';
				yourself).
	slot addValidationRule: rule.
	self assert: rule description equals: rule defaultDescription.
	self assert: rule errorMessage equals: rule defaultErrorMessage.
	self assert: rule auditMessage equals: rule defaultAuditMessage.

	self should: [(rule isSatisfiedBy: '' domainObject: 'xxx' oldValue: nil)] raise: LcsRuleValidationError.
	self deny: (rule isSatisfiedBy: 'abc' domainObject: 'xxx' oldValue: nil).

	self deny: (rule isSatisfiedBy: 'abc' domainObject: 'xxx' oldValue: 'def').
	self deny: (rule isSatisfiedBy: 'abc' domainObject: 'xxx' oldValue: '').
	
	slot allowInitialNull: true.
	self assert: (rule isSatisfiedBy: '' domainObject: 'xxx' oldValue: nil).
	self deny: (rule isSatisfiedBy: '' domainObject: 'xxx' oldValue: 'abc').
	self deny: (rule isSatisfiedBy: nil domainObject: 'xxx' oldValue: nil).
	self deny: (rule isSatisfiedBy: nil domainObject: 'xxx' oldValue: '').
]
