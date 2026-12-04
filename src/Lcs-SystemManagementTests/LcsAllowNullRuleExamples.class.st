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

	self assert: (rule isSatisfiedBy: '' domainObject: 'xxx' oldValue: nil).
	self deny: (rule isSatisfiedBy: 'abc' domainObject: 'xxx' oldValue: nil).
	self deny: (rule isSatisfiedBy: 'abc' domainObject: 'xxx' oldValue: 'def').
	self deny: (rule isSatisfiedBy: 'abc' domainObject: 'xxx' oldValue: '').
	self assert: (rule isSatisfiedBy: '' domainObject: 'xxx' oldValue: '').
	self assert: (rule isSatisfiedBy: '' domainObject: 'xxx' oldValue: 'abc').
	self deny: (rule isSatisfiedBy: nil domainObject: 'xxx' oldValue: nil).
	self deny: (rule isSatisfiedBy: nil domainObject: 'xxx' oldValue: 'nil').
	self deny: (rule isSatisfiedBy: nil domainObject: 'xxx' oldValue: '').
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

	self should: [ rule isSatisfiedBy: '' domainObject: 'xxx' oldValue: nil ] raise: LcsRuleValidationError.
	self deny: (rule isSatisfiedBy: 'abc' domainObject: 'xxx' oldValue: nil).
	self deny: (rule isSatisfiedBy: 'abc' domainObject: 'xxx' oldValue: 'def').
	self deny: (rule isSatisfiedBy: 'abc' domainObject: 'xxx' oldValue: '').
	self should: [ rule isSatisfiedBy: '' domainObject: 'xxx' oldValue: '' ] raise: LcsRuleValidationError.
	self should: [ rule isSatisfiedBy: '' domainObject: 'xxx' oldValue: 'abc' ] raise: LcsRuleValidationError.
	self deny: (rule isSatisfiedBy: nil domainObject: 'xxx' oldValue: nil).
	self deny: (rule isSatisfiedBy: nil domainObject: 'xxx' oldValue: 'nil').
	self deny: ( rule isSatisfiedBy: nil domainObject: 'xxx' oldValue: '' ).
]
