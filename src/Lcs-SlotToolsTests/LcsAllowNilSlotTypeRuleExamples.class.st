Class {
	#name : 'LcsAllowNilSlotTypeRuleExamples',
	#superclass : 'LcsExamples',
	#category : 'Lcs-SlotToolsTests-Examples',
	#package : 'Lcs-SlotToolsTests',
	#tag : 'Examples'
}

{ #category : 'examples' }
LcsAllowNilSlotTypeRuleExamples >> conditionWithNilAllowed [
	<gtExample>
	| rule numberSlot|
	rule := self newRule.
	numberSlot := LcsNumberSlotExamples new newSlot.
	self should: [ rule isSatisfiedBy: nil ] raise: LcsInvalidSlotTypeError.
	numberSlot slotTypeRules addFirstRule: rule.
	numberSlot  allowNil: true.
	self shouldnt: [ rule isSatisfiedBy: nil ] raise: LcsInvalidSlotTypeError.
	^ rule
]

{ #category : 'examples' }
LcsAllowNilSlotTypeRuleExamples >> newRule [
	<gtExample>
	| rule |
	rule := LcsAllowNilSlotTypeRule new.
	self assert: rule description equals: LcsAllowNilSlotTypeRule new defaultDescription.
	self assert: rule conditionBlock printString equals: LcsAllowNilSlotTypeRule new defaultConditionBlock printString.
	self assert: rule errorMessage equals: LcsAllowNilSlotTypeRule new defaultErrorMessage.
	^ rule
]

{ #category : 'examples' }
LcsAllowNilSlotTypeRuleExamples >> nilNotAllowedError [
	<gtExample>
	<noTest>
	| rule numberSlot|
	rule := self newRule.
	numberSlot := LcsNumberSlotExamples new newSlot.
	numberSlot addSlotTypeRule: rule.
	self should: [ rule isSatisfiedBy: nil ] raise: LcsInvalidSlotTypeError.
	^ rule
]

{ #category : 'examples' }
LcsAllowNilSlotTypeRuleExamples >> ruleWithNilNotAllowed [
	<gtExample>
	| numberSlot|
	numberSlot := LcsNumberSlotExamples new newSlot.
	numberSlot beAllowNil.
	self assert: numberSlot isNilAllowed.
	self assert: numberSlot slotTypeRules collection size = 2.
	self assert: numberSlot validationRules collection size = 1.
	self assert: (numberSlot isSatisfiedBy: nil).
	self shouldnt: [ numberSlot isSatisfiedBy: nil ] raise: LcsSlotValidationError.
	self assert: (numberSlot isSatisfiedBy: nil context: 'aaa' oldValue: 1).
	^ numberSlot slotTypeRules collection first
]
