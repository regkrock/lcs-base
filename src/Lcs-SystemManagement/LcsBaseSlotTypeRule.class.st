Class {
	#name : 'LcsBaseSlotTypeRule',
	#superclass : 'LcsBaseRule',
	#category : 'Lcs-SystemManagement-Slot',
	#package : 'Lcs-SystemManagement',
	#tag : 'Slot'
}

{ #category : 'validation' }
LcsBaseSlotTypeRule >> isSatisfiedBy: aValue context: aDomainObject oldValue: anOldValue [
	^self conditionBlock
		cull: aValue
		cull: aDomainObject
		cull: anOldValue 
]

{ #category : 'error signalling' }
LcsBaseSlotTypeRule >> signalInvalidSlotTypeError: value for: aDomainObject [ 
	^ LcsInvalidSlotTypeError
		signalInvalidType: value
		rule: self
		inSlot: self slotDefinition
		context: aDomainObject
]
