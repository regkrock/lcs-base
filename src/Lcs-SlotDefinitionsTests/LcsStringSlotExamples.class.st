Class {
	#name : 'LcsStringSlotExamples',
	#superclass : 'LcsExamples',
	#category : 'Lcs-SlotDefinitionsTests-Examples',
	#package : 'Lcs-SlotDefinitionsTests',
	#tag : 'Examples'
}

{ #category : 'examples' }
LcsStringSlotExamples >> lastNameSlot [
	<gtExample>
	| slot |
	slot := self newSlot
			slotName: 'lastName';
			yourself.
	self assert: slot slotName equals: 'lastName'.
	self assert: (slot isSatisfiedBy: '' context: nil oldValue: nil).
	self assert: (slot isSatisfiedBy: 'sadf' context: nil oldValue: nil).
	self should: [ slot isSatisfiedBy: nil context: nil oldValue: nil ] raise: LcsInvalidSlotTypeError.
	^ slot
]

{ #category : 'examples' }
LcsStringSlotExamples >> lastNameSlotAllowingInitialNilAndRequiring2To10Characters [
	<gtExample>
	| slot |
	slot := self lastNameSlotRequiring2To10Characters.
	slot beAllowInitialNil.

	self assert: (slot isSatisfiedBy: 'ab' context: nil oldValue: nil).
	self assert: (slot isSatisfiedBy: nil context: nil oldValue: nil).
	self 
		should: [ slot isSatisfiedBy: '' context: nil oldValue: nil ] 
		raise: LcsRuleValidationError 
		description: 'Empty string is too short'.
	self 
		should: [ slot isSatisfiedBy: nil context: nil oldValue: 'abc' ] 
		raise: LcsInvalidSlotTypeError 
		description: 'Can store a nill only if the old value is nil'.
	self 
		should: [ slot isSatisfiedBy: 'a' context: nil oldValue: nil ] 
		raise: LcsRuleValidationError 
		description: 'String is too short'.
	self 
		should: [ slot isSatisfiedBy: 'kasdjflasjdflasdfksdfsad' context: nil oldValue: nil ] 
		raise: LcsRuleValidationError 
		description: 'String is too long'.
	^ slot
]

{ #category : 'examples' }
LcsStringSlotExamples >> lastNameSlotAllowingInitialNull [
	<gtExample>
	| slot |
	slot := self lastNameSlot.
	slot beAllowInitialNull.

	self assert: (slot isSatisfiedBy: 'ab' context: nil oldValue: 'ad').
	self assert: (slot isSatisfiedBy: 'ab' context: nil oldValue: nil).
	self assert: (slot isSatisfiedBy: '' context: nil oldValue: nil).
	self 
		should: [ slot isSatisfiedBy: nil context: nil oldValue: nil ]
		raise: LcsInvalidSlotTypeError.
	^ slot
]

{ #category : 'examples' }
LcsStringSlotExamples >> lastNameSlotAllowingInitialNullAndRequiring2To10Characters [
	<gtExample>
	| slot |
	slot := self lastNameSlotRequiring2To10Characters.
	slot beAllowInitialNull.

	self assert: (slot isSatisfiedBy: 'ab' context: nil oldValue: nil).
	self assert: (slot isSatisfiedBy: '' context: nil oldValue: nil).
	self 
		should: [ slot isSatisfiedBy: '' context: nil oldValue: 'abc' ] 
		raise: LcsInvalidSlotTypeError 
		description: 'Can store a null string only if the old value is nil'.
	self 
		should: [ slot isSatisfiedBy: 'a' context: nil oldValue: nil ] 
		raise: LcsRuleValidationError 
		description: 'String is too short'.
	self 
		should: [ slot isSatisfiedBy: 'kasdjflasjdflasdfksdfsad' context: nil oldValue: nil ] 
		raise: LcsRuleValidationError 
		description: 'String is too long'.
	^ slot
]

{ #category : 'examples' }
LcsStringSlotExamples >> lastNameSlotAllowingInitialNullAndRequiringAtLeast2CharactersAfterThat [
	<gtExample>
	| slot |
	slot := self lastNameStringSlotWhereNameMustBeAtLeastTwoCharactersLong.
	slot beAllowInitialNull.
	self assert: slot validationRules collectionSize = 2.
	self assert: slot validationRules collection first class equals: LcsAllowInitialNullRule.

	self 
		assert: (slot isSatisfiedBy: 'ab' context: nil oldValue: nil) 
		description: 'Two or more characters is allowed'.
	self 
		should: [ slot isSatisfiedBy: '' context: nil oldValue: 'abc' ] 
		raise: LcsInvalidSlotTypeError 
		description: 'Null is not allowed if the old value is not nil'.
	self 
		assert: (slot isSatisfiedBy: '' context: nil oldValue: nil ) 
		description: 'Null value should be allowed only if existing value is nil'.
	self 
		should: [ slot isSatisfiedBy: 'a' context: nil oldValue: nil ] 
		raise: LcsRuleValidationError 
		description: 'String is too short'.
	^ slot
]

{ #category : 'examples' }
LcsStringSlotExamples >> lastNameSlotAllowingNilAndRequiring2To10Characters [
	<gtExample>
	| slot |
	slot := self lastNameSlotRequiring2To10Characters.
	slot beAllowNil.

	self assert: (slot isSatisfiedBy: 'ab' context: nil oldValue: nil).
	self assert: (slot isSatisfiedBy: nil context: nil oldValue: nil).
	self assert: (slot isSatisfiedBy: nil context: nil oldValue: 'abc').
	self 
		should: [ slot isSatisfiedBy: '' context: nil oldValue: nil ] 
		raise: LcsRuleValidationError 
		description: 'Empty string is too short'.
	self 
		should: [ slot isSatisfiedBy: 'a' context: nil oldValue: nil ] 
		raise: LcsRuleValidationError 
		description: 'String is too short'.
	self 
		should: [ slot isSatisfiedBy: 'kasdjflasjdflasdfksdfsad' context: nil oldValue: nil ] 
		raise: LcsRuleValidationError 
		description: 'String is too long'.
	^ slot
]

{ #category : 'examples' }
LcsStringSlotExamples >> lastNameSlotAllowingNull [
	<gtExample>
	| slot |
	slot := self lastNameSlot.
	slot beAllowNull.
	self assert: (slot slotTypeRules collection size = 2). 
	self assert: (slot slotTypeRules first class == LcsAllowNullSlotTypeRule).

	self assert: (slot slotTypeRules isSatisfiedBy: '' context: nil oldValue: nil).
	self assert: (slot slotTypeRules isSatisfiedBy: 'ab' context: nil oldValue: nil).
	self should: [ slot slotTypeRules isSatisfiedBy: 123 context: nil oldValue: nil ] raise: LcsInvalidSlotTypeError.
	
	self assert: (slot validationRules isSatisfiedBy: '' context: nil oldValue: nil).
	self assert: (slot validationRules isSatisfiedBy: 'ab' context: nil oldValue: nil).
	self 
		shouldnt: [ slot validationRules isSatisfiedBy: 123 context: nil oldValue: nil ] 
		raise: LcsInvalidSlotTypeError 
		description: 'There are no rules, so it passes'.
	
	self assert: (slot isSatisfiedBy: '' context: nil oldValue: nil).
	self assert: (slot isSatisfiedBy: 'ab' context: nil oldValue: nil).
	self should: [ slot isSatisfiedBy: 123 context: nil oldValue: nil ] raise: LcsInvalidSlotTypeError.
	^ slot
]

{ #category : 'examples' }
LcsStringSlotExamples >> lastNameSlotAllowingNullAndRequiring2To10Characters [
	<gtExample>
	| slot |
	slot := self lastNameSlotRequiring2To10Characters.
	slot beAllowNull.

	self assert: (slot isSatisfiedBy: 'ab' context: nil oldValue: nil).
	self assert: (slot isSatisfiedBy: '' context: nil oldValue: nil).
	self assert: (slot isSatisfiedBy: '' context: nil oldValue: 'abc').

	self 
		should: [ (slot isSatisfiedBy: nil context: nil oldValue: nil) ]
		raise: LcsInvalidSlotTypeError .
	self 
		should: [ (slot isSatisfiedBy: nil context: nil oldValue: 'abc') ]
		raise: LcsInvalidSlotTypeError .

	self 
		should: [ slot isSatisfiedBy: 'a' context: nil oldValue: nil ] 
		raise: LcsRuleValidationError 
		description: 'String is too short'.
	self 
		should: [ slot isSatisfiedBy: 'kasdjflasjdflasdfksdfsad' context: nil oldValue: nil ] 
		raise: LcsRuleValidationError 
		description: 'String is too long'.
	^ slot
]

{ #category : 'examples' }
LcsStringSlotExamples >> lastNameSlotRequiring2To10Characters [
	<gtExample>
	| slot |
	slot := self lastNameSlot.
	slot validationRules addRule: (
		LcsValidationAndRules new
			addRuleBlock: [ :value :parentDomainObject :oldValue | value size <= 10 ] 
				description: 'Maximum 10 characters';
			addRuleBlock: [ :value :parentDomainObject :oldValue | value size >= 2 ]
				description: 'Minmum of 2 characters';
			yourself).
	self assert: slot validationRules collectionSize = 1.
	self assert: slot validationRules collection first collectionSize equals: 2.

	self assert: (slot isSatisfiedBy: 'ab' context: nil oldValue: nil).
	self should: [ slot isSatisfiedBy: '' context: nil oldValue: nil ] raise: LcsRuleValidationError.
	self 
		should: [ slot isSatisfiedBy: '' context: nil oldValue: 'abc' ] 
		raise: LcsRuleValidationError 
		description: 'Can store a null string only if the old value is nil'.
	self 
		should: [ slot isSatisfiedBy: 'a' context: nil oldValue: nil ] 
		raise: LcsRuleValidationError 
		description: 'String is too short'.
	self 
		should: [ slot isSatisfiedBy: 'kasdjflasjdflasdfksdfsad' context: nil oldValue: nil ] 
		raise: LcsRuleValidationError 
		description: 'String is too long'.
	^ slot
]

{ #category : 'examples' }
LcsStringSlotExamples >> lastNameStringSlotWhereNameMustBeAtLeastTwoCharactersLong [
	<gtExample>
	| slot validationRule|
	validationRule := LcsValidationRule new
				description: 'Last Name must contain at least two charcters';
				conditionBlock: [ :value | value size > 1 ];
				yourself.
	slot := self lastNameSlot
			slotName: 'lastName';
			addValidationRule: validationRule;
			yourself.
	self should: [slot isSatisfiedBy: '' context: nil oldValue: nil] raise: LcsRuleValidationError.
	self assert: (slot isSatisfiedBy: 'sadf' context: nil oldValue: nil).
	self should: [ slot isSatisfiedBy: nil context: nil oldValue: nil ] raise: LcsInvalidSlotTypeError.
	^ slot
]

{ #category : 'examples' }
LcsStringSlotExamples >> newSlot [
	<gtExample>
	| slot |
	slot := LcsStringSlot new.
	self assert: slot slotTypes size = 1.
	self assert: (slot slotTypes includes: String).
	self assert: (slot validationRules hasNoElements).
	self assert: slot initialValue = ''.
	self assert: slot allowNil == false.
	self assert: slot allowNull == false.
	self assert: (slot isNullObject: '').
	
	self assert: (slot slotTypeRules isSatisfiedBy: '' context: nil oldValue: nil).
	self assert: (slot slotTypeRules isSatisfiedBy: 'ab' context: nil oldValue: nil).
	self should: [ slot slotTypeRules isSatisfiedBy: 123 context: nil oldValue: nil ] raise: LcsInvalidSlotTypeError.
	
	self assert: (slot validationRules isSatisfiedBy: '' context: nil oldValue: nil).
	self assert: (slot validationRules isSatisfiedBy: 'ab' context: nil oldValue: nil).
	self 
		shouldnt: [ slot validationRules isSatisfiedBy: 123 context: nil oldValue: nil ] 
		raise: LcsInvalidSlotTypeError 
		description: 'There are no rules, so it passes'.
	
	self assert: (slot isSatisfiedBy: '' context: nil oldValue: nil).
	self assert: (slot isSatisfiedBy: 'ab' context: nil oldValue: nil).
	self should: [ slot isSatisfiedBy: 123 context: nil oldValue: nil ] raise: LcsInvalidSlotTypeError.
	^ slot
]
