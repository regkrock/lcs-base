Class {
	#name : 'LcsSlotTypeRulesExamples',
	#superclass : 'LcsExamples',
	#category : 'Lcs-SlotToolsTests-Examples',
	#package : 'Lcs-SlotToolsTests',
	#tag : 'Examples'
}

{ #category : 'examples' }
LcsSlotTypeRulesExamples >> newRules [
	<gtExample>
	| rules |
	rules := LcsSlotTypeRules new.
	self assert: rules collection isEmpty.
	self assert: rules parent isNil.
	self assert: (rules collection isKindOf: OrderedCollection).
	self should: [ rules isSatisfiedBy: Date today ] raise: LcsInvalidSlotTypeError.
	self should: [ rules isSatisfiedBy: nil ] raise: LcsInvalidSlotTypeError.
	self assert: rules asCreationString equals: 'LcsSlotTypeRules new'.
	^ rules
]

{ #category : 'examples' }
LcsSlotTypeRulesExamples >> noRulesError [
	<gtExample>
	<noTest>
	| rules |
	rules := self newRules.
	self assert: rules collection isEmpty.
	self should: [ rules isSatisfiedBy: Date today ] raise: LcsInvalidSlotTypeError.
	^ rules
]

{ #category : 'examples' }
LcsSlotTypeRulesExamples >> numberSlotTypeRules [
	<gtExample>
	| rules slot |
	slot := LcsNumberSlotExamples new newSlot.
	rules := slot slotTypeRules.
	self assert: rules hasElements.
	self assert: rules collection size = 1.
	self assert: (rules collection any isKindOf: LcsInstanceIsKindOfSlotTypesRule).
	self assert: (rules isSatisfiedBy: 1).
	self assert: (rules isSatisfiedBy: 1 context: nil).
	self should: [ rules isSatisfiedBy: 'a' ] raise: LcsInvalidSlotTypeError.
	self should: [ rules isSatisfiedBy: nil ] raise: LcsInvalidSlotTypeError.
	self assert: rules asCreationString equals: 
'LcsSlotTypeRules new
	addRule: (
		LcsInstanceIsKindOfSlotTypesRule new);
	yourself'.
	^ rules
]

{ #category : 'examples' }
LcsSlotTypeRulesExamples >> numberSlotTypeRulesWithInvalidTypeError [
	<gtExample>
	<noTest>
	| rules |
	rules := self numberSlotTypeRules.
	self should: [ rules isSatisfiedBy: 'a' ] raise: LcsInvalidSlotTypeError.
	^ rules
]

{ #category : 'examples' }
LcsSlotTypeRulesExamples >> numberTypeRulesAndInitialNilIsAllowed [
	<gtExample>
	| rules slot |
	slot := LcsNumberSlotExamples new newSlot.
	self should: [ rules isSatisfiedBy: nil ] raise: Error.
	slot beAllowInitialNil.
	rules := slot slotTypeRules.
	self assert: rules collection size = 2.
	rules isSatisfiedBy: nil.
	self assert: (rules isSatisfiedBy: 1).
	self should: [ rules isSatisfiedBy: 'a' ] raise: LcsInvalidSlotTypeError.
	self assert: rules asCreationString equals: 
'LcsSlotTypeRules new
	addRule: (
		LcsAllowNilSlotTypeRule new);
	addRule: (
		LcsInstanceIsKindOfSlotTypesRule new);
	yourself'.
	^ rules
]

{ #category : 'examples' }
LcsSlotTypeRulesExamples >> numberTypeRulesAndInitialNulIsAllowed [
	<gtExample>
	| rules slot |
	slot := LcsNumberSlotExamples new newSlot.
	self should: [ rules isSatisfiedBy: nil ] raise: Error.
	slot beAllowInitialNull.
	rules := slot slotTypeRules.
	self assert: rules collection size = 2.
	self assert: rules asCreationString equals: 
'LcsSlotTypeRules new
	addRule: (
		LcsAllowNullSlotTypeRule new);
	addRule: (
		LcsInstanceIsKindOfSlotTypesRule new);
	yourself'.
	^ rules
]

{ #category : 'examples' }
LcsSlotTypeRulesExamples >> numberTypeRulesAndNilIsAllowed [
	<gtExample>
	| rules slot |
	slot := LcsNumberSlotExamples new newSlot.
	self should: [ rules isSatisfiedBy: nil ] raise: Error.
	slot beAllowNil.
	rules := slot slotTypeRules.
	self assert: rules collection size = 2.
	rules isSatisfiedBy: nil.
	self assert: (rules isSatisfiedBy: 1).
	self should: [ rules isSatisfiedBy: 'a' ] raise: LcsInvalidSlotTypeError.
	self assert: rules asCreationString equals: 
'LcsSlotTypeRules new
	addRule: (
		LcsAllowNilSlotTypeRule new);
	addRule: (
		LcsInstanceIsKindOfSlotTypesRule new);
	yourself'.
	^ rules
]

{ #category : 'examples' }
LcsSlotTypeRulesExamples >> numberTypeRulesAndNilIsNotAllowed [
	<gtExample>
	| rules slot |
	slot := LcsNumberSlotExamples new newSlot.
	self should: [ rules isSatisfiedBy: nil ] raise: Error.
	slot beAllowNil.
	rules := slot slotTypeRules.
	self assert: rules collection size = 2.
	rules isSatisfiedBy: nil.
	self assert: (rules isSatisfiedBy: 1).
	self should: [ rules isSatisfiedBy: 'a' ] raise: LcsInvalidSlotTypeError.
	slot beDisallowNil.
	self assert: rules collection size = 1.
	self should: [ rules isSatisfiedBy: nil ] raise: LcsInvalidSlotTypeError.
	self assert: (rules isSatisfiedBy: 1).
	self should: [ rules isSatisfiedBy: 'a' ] raise: LcsInvalidSlotTypeError.
	self assert: rules asCreationString equals: 
'LcsSlotTypeRules new
	addRule: (
		LcsInstanceIsKindOfSlotTypesRule new);
	yourself'.
	^ rules
]

{ #category : 'examples' }
LcsSlotTypeRulesExamples >> rulesWithInstanceIsMemberOfSlotTypeRuleButNoSlot [
	<gtExample>
	| rules |
	rules := self newRules.
	rules addRule: (LcsInstanceIsKindOfSlotTypesRule new).
	self assert: rules hasElements.
	self assert: rules collection size = 1.
	self assert: (rules collection any isKindOf: LcsInstanceIsKindOfSlotTypesRule).
	self should: [ rules isSatisfiedBy: 1 ] raise: LcsInvalidSlotTypeError.
	self assert: rules asCreationString equals: 
'LcsSlotTypeRules new
	addRule: (
		LcsInstanceIsKindOfSlotTypesRule new);
	yourself'.
	^ rules
]

{ #category : 'examples' }
LcsSlotTypeRulesExamples >> rulesWithInstanceIsMemberOfSlotTypeRuleButNoSlot_InvalidTypeError [
	<gtExample>
	<noTest>
	| rules slot|
	rules := self newRules.
	rules addRule: (LcsInstanceIsKindOfSlotTypesRule new).
	self assert: rules hasElements.
	self assert: rules collection size = 1.
	self assert: (rules collection any isKindOf: LcsInstanceIsKindOfSlotTypesRule).
	self should: [ rules isSatisfiedBy: 1 ] raise: LcsInvalidSlotTypeError.
	slot := LcsIntegerSlot new.
	slot slotTypeRules isSatisfiedBy: 1.
	^ rules
]
