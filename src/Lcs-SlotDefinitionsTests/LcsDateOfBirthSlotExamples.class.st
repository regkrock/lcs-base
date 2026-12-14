Class {
	#name : 'LcsDateOfBirthSlotExamples',
	#superclass : 'LcsExamples',
	#category : 'Lcs-SlotDefinitionsTests-Examples',
	#package : 'Lcs-SlotDefinitionsTests',
	#tag : 'Examples'
}

{ #category : 'tests' }
LcsDateOfBirthSlotExamples >> invalidSlotTypeError [
	<gtExample>
	<noTest>
	| slot |
	slot := self newSlot.
	(slot validateSlotType: 'futureDate').
	^ slot
]

{ #category : 'tests' }
LcsDateOfBirthSlotExamples >> newSlot [
	<gtExample>
	| slot |
	slot := LcsDateOfBirthSlot new.
	self assert: slot slotName equals: 'dateOfBirth'.
	self assert: slot initialValue equals: nil.
	self assert: slot maximum equals: Date today.
	self assert: slot minimum equals: slot earliestBirthdate.
	self assert: slot validationRules collectionSize = 2.
	self verifyValidationConditions: slot.
	^ slot
]

{ #category : 'tests' }
LcsDateOfBirthSlotExamples >> slotValidationError [
	<gtExample>
	<noTest>
	| slot |
	slot := self newSlot.
	(slot isSatisfiedBy: (Date today addDays: 1) context: nil oldValue: nil).
	^ slot
]

{ #category : 'tests' }
LcsDateOfBirthSlotExamples >> slotWithChangedInitialValueBlock [
	<gtExample>
	| initialValue dateOfBirthSlot |
	dateOfBirthSlot := self newSlot.
	initialValue := dateOfBirthSlot initialValue.
	self assert: dateOfBirthSlot initialValue equals:nil.

	dateOfBirthSlot initialValueBlock: [ Date today subtractDays: 10 ].
	self assert: dateOfBirthSlot initialValue equals: (Date today subtractDays: 10).
	^ dateOfBirthSlot
]

{ #category : 'examples' }
LcsDateOfBirthSlotExamples >> validateAuditOfSlotTypeRulesForSlot [
	<gtExample>
	| slot auditor msg |
	slot := self newSlot.
	msg := 'Password must be least 8 characters long and include at least one number, one special character (+-/\*~<>=@,%|&?!·÷±×) and one uppercase character'.
	
	auditor := LcsConditionsValidator newOn: self.
	slot audit: auditor currentValue: '' context: 'context'.
	self assert: auditor errorDescriptions size equals: 1.
	self assert: auditor errorDescriptions first equals: '''dateOfBirth'' slot has value "''''" which is an invalid slot type.'.

	auditor := LcsConditionsValidator newOn: self.
	slot audit: auditor currentValue: 'abc' context: 'context'.
	self assert: auditor errorDescriptions size equals: 1.
	self assert: auditor errorDescriptions first equals: '''dateOfBirth'' slot has value "''abc''" which is an invalid slot type.'.

	auditor := LcsConditionsValidator newOn: self.
	slot audit: auditor currentValue: nil context: 'context'.
	self assert: auditor errorDescriptions size equals: 1.
	self assert: auditor errorDescriptions first equals: '''dateOfBirth'' slot has value "nil" which is an invalid slot type.'.

	auditor := LcsConditionsValidator newOn: self.
	slot audit: auditor currentValue: Date today context: 'context'.
	self assert: auditor errorDescriptions size equals: 0.
	"self assert: auditor errorDescriptions first equals: msg."
	
	auditor := LcsConditionsValidator newOn: self.
	slot audit: auditor currentValue: (Date today addDays: 1) context: 'context'.
	self assert: auditor errorDescriptions size equals: 1.
	self assert: auditor errorDescriptions first equals: 'Value is out of range'.

	auditor := LcsConditionsValidator newOn: self.
	slot audit: auditor currentValue: (Date today subtractDays: (200*365)) context: 'context'.
	self assert: auditor errorDescriptions size equals: 1.
	self assert: auditor errorDescriptions first equals: 'Value is out of range'.

	^ slot
]

{ #category : 'tests' }
LcsDateOfBirthSlotExamples >> verifyValidationConditions: slot [
	| futureDate |

	self assert: slot isRequired.
	self assert: slot allowInitialNil.

	futureDate := Date today addDays: 1.
	self
		should: [ slot isSatisfiedBy: 'futureDate' context: nil oldValue: nil ]
		raise: LcsInvalidSlotTypeError
		description: 'Invalid type - a string, not a date'.
	self deny: slot allowNil. 
	self
		shouldnt: [ slot validateSlotType: nil context: nil oldValue: nil ]
		raise: LcsInvalidSlotTypeError
		description: 'Nil is not allowed, so should raise an invalid type'.
	self
		assert: (slot validateSlotType: nil context: nil oldValue: nil)
		description: 'Nil is allowed, so shouldnt raise an invalid type'.

	slot beDisallowNil.
	self assert: (slot isSatisfiedBy: Date today context: nil oldValue: nil ).
	self
		should: [ slot isSatisfiedBy: futureDate context: nil oldValue: nil ]
		raise: LcsSlotValidationError.
	self
		should: [ slot isSatisfiedBy: futureDate context: nil ]
		raise: Error
		description: 'DomainObject is nil so cannot get oldValue. An error is signalled'.
	self
		should: [ slot isSatisfiedBy: futureDate context: nil oldValue: nil ]
		raise: LcsSlotValidationError
]
