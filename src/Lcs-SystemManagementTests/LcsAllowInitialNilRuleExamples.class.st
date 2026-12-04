Class {
	#name : 'LcsAllowInitialNilRuleExamples',
	#superclass : 'LcsExamples',
	#category : 'Lcs-SystemManagementTests-Examples',
	#package : 'Lcs-SystemManagementTests',
	#tag : 'Examples'
}

{ #category : 'as yet unclassified' }
LcsAllowInitialNilRuleExamples >> ruleWithInitialNilAllowed [
	<gtExample>
	| rule slot|
	slot := LcsStringSlot new.
	slot allowInitialNil: true.
	rule := LcsAllowInitialNilRule new.
	slot addValidationRule: rule.
	self assert: rule description equals: rule defaultDescription.
	self assert: rule errorMessage equals: rule defaultErrorMessage.
	self assert: rule auditMessage equals: rule defaultAuditMessage.

	self deny: (rule isSatisfiedBy: '' domainObject: 'xxx' oldValue: nil).
	self deny: (rule isSatisfiedBy: 'abc' domainObject: 'xxx' oldValue: nil).
	self deny: (rule isSatisfiedBy: 'abc' domainObject: 'xxx' oldValue: 'def').
	self deny: (rule isSatisfiedBy: '' domainObject: 'xxx' oldValue: 'abc').
	self assert: (rule isSatisfiedBy: nil domainObject: 'xxx' oldValue: nil).
	self deny: (rule isSatisfiedBy: nil domainObject: 'xxx' oldValue: '').
	^ rule
]

{ #category : 'as yet unclassified' }
LcsAllowInitialNilRuleExamples >> ruleWithInitialNilNotAllowed [
	<gtExample>
	| rule slot|
	slot := LcsStringSlot new.
	slot allowInitialNil: false.
	rule := LcsAllowInitialNilRule new.
	slot addValidationRule: rule.
	self assert: rule description equals: rule defaultDescription.
	self assert: rule errorMessage equals: rule defaultErrorMessage.
	self assert: rule auditMessage equals: rule defaultAuditMessage.

	self deny: (rule isSatisfiedBy: '' domainObject: 'xxx' oldValue: nil).
	self deny: (rule isSatisfiedBy: 'abc' domainObject: 'xxx' oldValue: nil).
	self deny: (rule isSatisfiedBy: 'abc' domainObject: 'xxx' oldValue: 'def').
	self deny: (rule isSatisfiedBy: '' domainObject: 'xxx' oldValue: 'abc').
	self should: [(rule isSatisfiedBy: nil domainObject: 'xxx' oldValue: nil)] raise: LcsRuleValidationError.
	self deny: (rule isSatisfiedBy: nil domainObject: 'xxx' oldValue: '').
	
	slot allowInitialNil: true.
	self assert: (rule isSatisfiedBy: nil domainObject: 'xxx' oldValue: nil).
	^ slot  
]
