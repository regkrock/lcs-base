Class {
	#name : 'LcsOrValidationRulesExamples',
	#superclass : 'LcsExamples',
	#category : 'Lcs-SlotToolsTests-Examples',
	#package : 'Lcs-SlotToolsTests',
	#tag : 'Examples'
}

{ #category : 'examples' }
LcsOrValidationRulesExamples >> initialNullAllowedButMustHaveContentsToSave [
	<gtExample>
	| rules slot |
	slot := LcsStringSlot new.
	"rules := slot validationRules."
	rules := LcsValidationAndRules new"self newOrRules".
	slot validationRules: rules.
	self assert: rules parent equals: slot.
	slot beAllowInitialNull.
	self assert: rules collection size = 1.
	self should: [ rules isSatisfiedBy: nil ] raise: LcsRuleValidationError.
	self assert: (rules isSatisfiedBy: String new)
]

{ #category : 'examples' }
LcsOrValidationRulesExamples >> newOrRules [
	<gtExample>
	| rules |
	rules := LcsValidationOrRules new.
	self assert: rules collection isEmpty.
	self assert: rules parent isNil.
	self assert: (rules collection isKindOf: OrderedCollection).
	self assert: (rules isSatisfiedBy: Date today).
	self assert: ( rules isSatisfiedBy: (Date today addDays: 1)). 
	self assert: (rules isSatisfiedBy: 'xxx').
	self assert: (rules isSatisfiedBy: nil).
	self assert: (rules isSatisfiedBy: String new).
	self assert: rules description isEmpty.
	self assert: rules asCreationString equals: 
'LcsValidationOrRules new'.
	^ rules
]
