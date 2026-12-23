Extension { #name : 'LcsEmailSlotExamples' }

{ #category : '*Lcs-WebComponentsTests' }
LcsEmailSlotExamples >> defaultInputClass [
	<gtExample>
	| slot |
	slot := self newSlot.
	self assert: slot defaultInputComponentClass equals: LuiEmailInput.
	^ slot
]

{ #category : '*Lcs-WebComponentsTests' }
LcsEmailSlotExamples >> validateEmailAddress [
	<gtExample>
	| slot |
	slot := self newSlot.
	self assert: ( slot  isSatisfiedBy: 'a@b.com' context: 'xxxx' oldValue: nil ).
	self assert: ( slot  isSatisfiedBy: 'a@b.c' context: 'xxxx' oldValue: nil ).
	self should: [ slot  isSatisfiedBy: 'a@b' context: 'xxxx' oldValue: nil ] raise: LcsRuleValidationError.
	self should: [ slot  isSatisfiedBy: 'a' context: 'xxxx' oldValue: nil ] raise: LcsRuleValidationError.
	self should: [ slot  isSatisfiedBy: 'a' context: '' oldValue: nil ] raise: LcsRuleValidationError.
	self should: [ slot  isSatisfiedBy: nil context: 'xxxx' oldValue: nil ] raise: LcsInvalidSlotTypeError.
	^ slot
]
