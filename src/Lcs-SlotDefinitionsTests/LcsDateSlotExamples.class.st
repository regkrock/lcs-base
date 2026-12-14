Class {
	#name : 'LcsDateSlotExamples',
	#superclass : 'LcsExamples',
	#category : 'Lcs-SlotDefinitionsTests-Examples',
	#package : 'Lcs-SlotDefinitionsTests',
	#tag : 'Examples'
}

{ #category : 'tests' }
LcsDateSlotExamples >> newSlot [
	<gtExample>
	| slot |
	slot := LcsDateSlot new.
	self assert: slot slotName isNil.
	self assert: slot initialValue equals: nil.
	self assert: slot allowInitialNil equals: true.
	self assert: slot validationRules collectionSize = 1.
	self assert: slot validationRules collection any class equals: LcsAllowInitialNilRule.
	^ slot
]

{ #category : 'tests' }
LcsDateSlotExamples >> slotWithChangedInitialValueBlock [
	<gtExample>
	| slot |
	slot := self newSlot.
	self assert: slot initialValue equals: nil.

	slot initialValueBlock: slot todayInitialValueBlock.
	self assert: slot initialValue equals: Date today.

	slot initialValueBlock: [ Date today subtractDays: 10 ].
	self assert: slot initialValue equals: (Date today subtractDays: 10).
	^ slot
]
