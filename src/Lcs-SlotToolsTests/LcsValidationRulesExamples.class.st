Class {
	#name : 'LcsValidationRulesExamples',
	#superclass : 'LcsExamples',
	#category : 'Lcs-SlotToolsTests-Examples',
	#package : 'Lcs-SlotToolsTests',
	#tag : 'Examples'
}

{ #category : 'examples' }
LcsValidationRulesExamples >> initialNilAndTwoDateAndRules [
	<gtExample>
	| rules dateRules |
	rules := LcsValidationOrRules new.
	rules addRule: LcsAllowInitialNilRule new.
	dateRules := rules addRule: (
		LcsValidationAndRules new 
			description: 'Validate Date';
			addRule: LcsValidationRuleExamples new dateOnOrAfterTodayRule;
			addRule: LcsValidationRuleExamples new dateOnOrBeforeTodayRule;
			yourself).
	self assert: (rules isSatisfiedBy: Date today).
	self should: [ rules isSatisfiedBy: (Date today addDays: 1) ] raise: LcsRuleValidationError. 
	self should: [ rules isSatisfiedBy: (Date today subtractDays: 1) ] raise: LcsRuleValidationError. 
	self assert: rules asCreationString equals: 
'LcsValidationOrRules new
	addRule: (
		LcsAllowInitialNilRule new);
	addRule: (
		LcsValidationAndRules new
			description: ''Validate Date'';
			addRule: (
				LcsValidationRule new
					description: ''Date must be today or beyond'';
					conditionBlock: [ :newDate | newDate >= Date today ];
					yourself);
			addRule: (
				LcsValidationRule new
					description: ''Date must be on or before today'';
					conditionBlock: [ :newDate | newDate <= Date today ];
					yourself);
			yourself);
	yourself'.
	^ rules
]

{ #category : 'examples' }
LcsValidationRulesExamples >> initialNilAndTwoDateRules [
	<gtExample>
	| rules dateRules |
	rules := LcsValidationOrRules new.
	rules addRule: LcsAllowInitialNilRule new.
	dateRules := rules addRule: (
		LcsValidationAndRules new 
			description: 'Validate Date';
			addRule: LcsValidationRuleExamples new dateOnOrAfterTodayRule;
			addRule: LcsValidationRuleExamples new dateOnOrBeforeTodayRule;
			yourself).
			
	self assert: (rules isSatisfiedBy: Date today).
	self should: [ rules isSatisfiedBy: (Date today addDays: 1) ] raise: LcsRuleValidationError. 
	self should: [ rules isSatisfiedBy: (Date today subtractDays: 1) ] raise: LcsRuleValidationError. 
	self assert: rules asCreationString equals: 
'LcsValidationOrRules new
	addRule: (
		LcsAllowInitialNilRule new);
	addRule: (
		LcsValidationAndRules new
			description: ''Validate Date'';
			addRule: (
				LcsValidationRule new
					description: ''Date must be today or beyond'';
					conditionBlock: [ :newDate | newDate >= Date today ];
					yourself);
			addRule: (
				LcsValidationRule new
					description: ''Date must be on or before today'';
					conditionBlock: [ :newDate | newDate <= Date today ];
					yourself);
			yourself);
	yourself'.
	^ rules
]

{ #category : 'examples' }
LcsValidationRulesExamples >> newAddValidationRules [
	<gtExample>
	| rules |
	rules := LcsValidationAndRules new.
	self assert: rules collection isEmpty.
	self assert: rules parent isNil.
	self assert: (rules collection isKindOf: OrderedCollection).
	self assert: (rules isSatisfiedBy: Date today).
	self assert: ( rules isSatisfiedBy: (Date today addDays: 1)). 
	self assert: (rules isSatisfiedBy: 'xxx').
	self assert: rules asCreationString equals: 'LcsValidationAndRules new'.
	^ rules
]

{ #category : 'examples' }
LcsValidationRulesExamples >> rulesWithDateOnOrAfterTodayRule [
	<gtExample>
	| rule rules |
	rule := LcsValidationRuleExamples new dateOnOrAfterTodayRule.
	rules := self newAddValidationRules.
	rules addRule: rule.
	self assert: (rules isSatisfiedBy: Date today).
	self
		should: [ rules isSatisfiedBy: (Date today subtractDays: 1) ]
		raise: LcsRuleValidationError.
	self assert: rules asCreationString equals: 
'LcsValidationAndRules new
	addRule: (
		LcsValidationRule new
			description: ''Date must be today or beyond'';
			conditionBlock: [ :newDate | newDate >= Date today ];
			yourself);
	yourself'.
	^ rules
]

{ #category : 'examples' }
LcsValidationRulesExamples >> rulesWithDateOnOrBeforeTodayRule [
	<gtExample>
	| rules |
	rules := self newAddValidationRules.
	rules addRule: LcsValidationRuleExamples new dateOnOrBeforeTodayRule.
	self assert: (rules isSatisfiedBy: Date today).
	self should: [ rules isSatisfiedBy: (Date today addDays: 1) ] raise: LcsRuleValidationError. 
	^ rules
]

{ #category : 'examples' }
LcsValidationRulesExamples >> rulesWithRuleAddedAndThenRemoved [
	<gtExample>
	| rule rules |
	rules := self rulesWithDateOnOrAfterTodayRule.
	rule := rules collection at: 1.
	rules removeRule: rule.
	self assert: rules collection isEmpty.
	^ rules
]

{ #category : 'examples' }
LcsValidationRulesExamples >> twoDateRules [
	<gtExample>
	| rules |
	rules := self newAddValidationRules.
	rules addRule: LcsValidationRuleExamples new dateOnOrAfterTodayRule.
	rules addRule: LcsValidationRuleExamples new dateOnOrBeforeTodayRule.
	self assert: rules collection size = 2.
	self assert: (rules isSatisfiedBy: Date today).
	self should: [ rules isSatisfiedBy: (Date today addDays: 1) ] raise: LcsRuleValidationError. 
	self should: [ rules isSatisfiedBy: (Date today subtractDays: 1) ] raise: LcsRuleValidationError. 
	self assert: rules asCreationString equals: 
'LcsValidationAndRules new
	addRule: (
		LcsValidationRule new
			description: ''Date must be today or beyond'';
			conditionBlock: [ :newDate | newDate >= Date today ];
			yourself);
	addRule: (
		LcsValidationRule new
			description: ''Date must be on or before today'';
			conditionBlock: [ :newDate | newDate <= Date today ];
			yourself);
	yourself'.
	^ rules
]
