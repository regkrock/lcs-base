Class {
	#name : 'LcsEmailSlotExamples',
	#superclass : 'LcsExamples',
	#category : 'Lcs-LegalEntitiesTests-Examples',
	#package : 'Lcs-LegalEntitiesTests',
	#tag : 'Examples'
}

{ #category : 'examples' }
LcsEmailSlotExamples >> newSlot [
	<gtExample>
	| slot |
	slot := LcsEmailSlot new.
	self assert: slot slotName equals: 'email'.
	^ slot
]
