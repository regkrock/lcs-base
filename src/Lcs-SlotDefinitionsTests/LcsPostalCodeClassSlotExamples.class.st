Class {
	#name : 'LcsPostalCodeClassSlotExamples',
	#superclass : 'LcsExamples',
	#category : 'Lcs-SlotDefinitionsTests-Examples',
	#package : 'Lcs-SlotDefinitionsTests',
	#tag : 'Examples'
}

{ #category : 'examples' }
LcsPostalCodeClassSlotExamples >> newSlot [
	<gtExample>
	| slot |
	slot := LcsPostalCodeClassSlot new.
	self assert: slot slotName equals: 'postalCodeClass'.
	self assert: slot slotTypeRules collection size = 1.
	self assert: slot slotTypeRules any class == LcsClassIsMemberSlotTypesRule.
	self assert: slot parent isNil.
	self assert: slot domainClass isNil.
	self assert: slot validationRules hasNoElements.
	self assert: slot initialValue equals: LcsGenericPostalCode.
	self assert: slot superclassClass equals: LcsBasePostCode.
	LcsBasePostCode subclassesDo: [ :each |
		self assert: (slot slotTypes includes: each) ].
	self assert: (slot isSatisfiedBy: LcsGenericPostalCode).
	self assert: (slot isSatisfiedBy: LcsCanadaPostalCode).
	self should: [ slot isSatisfiedBy: nil ] raise: LcsInvalidSlotTypeError.
	self should: [ slot isSatisfiedBy: LcsBasePostCode ] raise: LcsInvalidSlotTypeError.
	^ slot
]

{ #category : 'examples' }
LcsPostalCodeClassSlotExamples >> slotWithValidationError [
	<gtExample>
	<noTest>
	| slot |
	slot := self newSlot.
	slot isSatisfiedBy: LcsBasePostCode.
	^ slot
]
