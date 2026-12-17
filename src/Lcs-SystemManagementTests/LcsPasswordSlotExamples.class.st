Class {
	#name : 'LcsPasswordSlotExamples',
	#superclass : 'LcsExamples',
	#category : 'Lcs-SystemManagementTests-Examples',
	#package : 'Lcs-SystemManagementTests',
	#tag : 'Examples'
}

{ #category : 'examples' }
LcsPasswordSlotExamples >> auditorOnSlotWithNilPassword [
	<gtExample>
	| slot auditor |
	slot := self newSlot.
	auditor := LcsConditionsValidator newOn: self.
	slot audit: auditor currentValue: nil context: 'xxxx'.
	self assert: auditor errorDescriptions size = 1.
	self assert: auditor errorDescriptions first equals: '''password'' slot has value "nil" which is an invalid slot type.'.
	^ auditor
]

{ #category : 'examples' }
LcsPasswordSlotExamples >> auditorOnSlotWithNullPassword [
	<gtExample>
	| slot auditor |
	slot := self newSlot.
	auditor := LcsConditionsValidator newOn: self.
	slot audit: auditor currentValue: '' context: 'xxxx'.
	self assert: auditor errorDescriptions size = 1.
	"self assert: auditor errorDescriptions first equals:'Null is not allowed'."
	^ auditor
]

{ #category : 'examples' }
LcsPasswordSlotExamples >> auditorOnSlotWithValidPasssword [
	<gtExample>
	| slot auditor |
	slot := self newSlot.
	auditor := self newAuditor.
	slot
		audit: auditor
		currentValue: 'abcde#3$A'
		context: 'xxxx'.
	self assert: auditor errorDescriptions isEmpty.
	^ auditor
]

{ #category : 'examples' }
LcsPasswordSlotExamples >> newAuditor [
	^ LcsConditionsValidator newOn: self
]

{ #category : 'examples' }
LcsPasswordSlotExamples >> newSlot [
	<gtExample>
	| aSlot blockString rule |
	blockString := '[ :value :domainObject :oldValue | 
		value ifNotEmpty: [ LcsPasswordHasher hashPassword: value ] ]'.
	aSlot := LcsPasswordSlot new.
	self assert: aSlot slotName equals: 'password'.
	self assert: aSlot allowInitialNull.
	self assert: (aSlot slotTypes includes: String).
	self assert: aSlot slotTypeRules collectionSize = 2.
	self assert: aSlot validationRules collectionSize = 2.
	self
		assert: aSlot presaveTransformBlock printString
		equals: blockString.
	self assert: aSlot inputComponentClass equals: LuiPasswordInputWrapper.
	
	rule := aSlot slotTypeRules first.
	self assert: (rule isKindOf: LcsAllowNullSlotTypeRule).
	self assert: rule slotType equals: String.
	rule := aSlot validationRules first.
	self assert: (rule isKindOf: LcsAllowInitialNullRule).
	self assert: rule nullInstance equals: ''.
	
	
	aSlot inputComponentClass.
	self should: [ aSlot isSatisfiedBy: 'abc' ] raise: LcsRuleValidationError.
	self shouldnt: [ aSlot isSatisfiedBy: 'A1sdfajs$dd1' ] raise: LcsRuleValidationError.
	^ aSlot
]

{ #category : 'examples' }
LcsPasswordSlotExamples >> passwordSlotWithNoValidation [
	<gtExample>
	| slot |
	slot := LcsPasswordSlot new
		makeDirectUpdateOfVariable;
		removeValidationRuleWithDescription: 'Password is required';
		yourself.
	self assert: slot validationRules collection size equals: 1.
	slot isSatisfiedBy: 'abc'.
	self shouldnt: [ slot isSatisfiedBy: 'abc' ] raise: LcsSlotValidationError.
	slot 
]

{ #category : 'examples' }
LcsPasswordSlotExamples >> signInPasswordSlot [
	<gtExample>
	| slot |
	slot := LcsSignInPasswordSlot new.
	self assert: slot minLength equals: 8.
	self assert: slot maxLength isNil.
	slot maxLength: 12.
	self assert: slot maxLength equals: 12.
	self should: [ slot isSatisfiedBy: 'abc' ] raise: LcsRuleValidationError.
	self shouldnt: [ slot isSatisfiedBy: 'A1bcdfghijw$' ] raise: LcsRuleValidationError.
	slot 
]

{ #category : 'examples' }
LcsPasswordSlotExamples >> validateAuditOfSlotTypeRulesForSlot [
	<gtExample>
	| slot auditor msg |
	slot := self newSlot.
	msg := 'Password must be least 8 characters long and include at least one number, one special character (+-/\*~<>=@,%|&?!·÷±×) and one uppercase character'.
	
	auditor := LcsConditionsValidator newOn: self.
	slot audit: auditor currentValue: '' context: 'context'.
	self assert: auditor errorDescriptions size equals: 1.
	self assert: auditor errorDescriptions first equals: msg.

	auditor := LcsConditionsValidator newOn: self.
	slot audit: auditor currentValue: 'abc' context: 'context'.
	self assert: auditor errorDescriptions size equals: 1.
	self assert: auditor errorDescriptions first equals: msg.

	auditor := LcsConditionsValidator newOn: self.
	slot audit: auditor currentValue: nil context: 'context'.
	self assert: auditor errorDescriptions size equals: 1.
	self assert: auditor errorDescriptions first equals: '''password'' slot has value "nil" which is an invalid slot type.'.

	auditor := LcsConditionsValidator newOn: self.
	slot audit: auditor currentValue: 'A123dcdeeee' context: 'context'.
	self assert: auditor errorDescriptions size equals: 1.
	self assert: auditor errorDescriptions first equals: msg.
	
	auditor := LcsConditionsValidator newOn: self.
	slot audit: auditor currentValue: 'A$123d' context: 'context'.
	self assert: auditor errorDescriptions size equals: 1.
	self assert: auditor errorDescriptions first equals: msg.

	auditor := LcsConditionsValidator newOn: self.
	slot audit: auditor currentValue: 'R0bot$123' context: 'context'.
	self assert: auditor errorDescriptions size equals: 0.

	^ slot
]

{ #category : 'examples' }
LcsPasswordSlotExamples >> validateValidationRulesForSlot [
	<gtExample>
	| slot rule |
	slot := self newSlot.
	rule := slot validationRules ruleWithDescription: 'Is Null Valid For Initialization Rule'.
	self assert: (rule isKindOf: LcsAllowInitialNullRule).
	self assert: rule validationErrorMessage equals: 'Attempt to initialize slot with null when in a state other than initialization'.

	self 
		assert: (rule isSatisfiedBy: '' context: 'xxxx' oldValue: nil "LcsApplicationEnvironment undefinedObject") 
		description: 'This is the right type'.
	self 
		deny: (rule isSatisfiedBy: '' context: 'xxxx' oldValue: '') 
		description: 'Empty string is only allowed to replace nil'.
	self 
		deny: (rule isSatisfiedBy: 'Abcd12efg#' context: 'xxxx' oldValue: '') 
		description: 'Fails because this rule is for initial value of null string'.
	self 
		deny: (rule isSatisfiedBy: 250 context: 'xxxx' oldValue: '') 
		description: 'Fails because this rule is for initial value of null string'.

	"self 
		should: [ rule audit: '' context: 'xxxx' ]
		raise: LcsSlotValidationError
		description: 'From an audit perspective, an empty string is 
						an invalid value when the object is persisted'."
	self 
		deny: ( rule audit: nil context: 'xxxx' ) 
		description: 'Invalid type but for this rule it evaluates to true'.
	
	rule := slot validationRules ruleWithDescription: 'Password is required'.
	self assert: (rule isKindOf: LcsValidationRule).
	self assert: rule validationErrorMessage equals: 'Password must be least 8 characters long and include at least one number, one special character (+-/\*~<>=@,%|&?!·÷±×) and one uppercase character'.

	self 
		assert: (rule audit: 'Abcd12efg#' context: 'xxxx') 
		description: 'This is the right type'.
	self 
		should: [ rule audit: '' context: 'xxxx' ] 
		raise: LcsSlotValidationError 
		description: 'Invalid type for persistence of the domain object'.
		
	self 
		should: [ slot audit: nil context: 'xxxx' ] 
		raise: LcsInvalidSlotTypeError description: 'Invalid type'.
		
	^ slot

]
