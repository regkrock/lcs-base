Class {
	#name : 'LcsSlotTypeRules',
	#superclass : 'LcsBaseRules',
	#category : 'Lcs-SystemManagement-Slot',
	#package : 'Lcs-SystemManagement',
	#tag : 'Slot'
}

{ #category : 'comparing' }
LcsSlotTypeRules >> = aRules [
	(aRules isKindOf: LcsSlotTypeRules) ifFalse: [ ^ false ].
	^ self collection = aRules collection
]

{ #category : 'validations' }
LcsSlotTypeRules >> audit: aValue context: aDomainObject [
	self collection isEmpty ifTrue: [ 
		LcsInvalidSlotTypeError 
			signalNoRulesToValidateType: aValue
			forSlot: self slotDefinition
			for: nil ].
	self collection do: [ :eachRule | (eachRule audit: aValue context: aDomainObject) ifTrue: [ ^ true ] ].
	^ false
]

{ #category : 'comparing' }
LcsSlotTypeRules >> hash [
	^ self collection inject: self identityHash into: [ :each :hash | hash bitXor: each hash ]
]

{ #category : 'validations' }
LcsSlotTypeRules >> isSatisfiedBy: aValue context: aDomainObject oldValue: anOldValue [
	self collection isEmpty ifTrue: [ 
		LcsInvalidSlotTypeError 
			signalNoRulesToValidateType: aValue
			forSlot: self slotDefinition
			for: nil ].
	self collection do: [ :eachRule | 
		(eachRule isSatisfiedBy: aValue context: aDomainObject oldValue: anOldValue) 
			ifTrue: [ ^ true ] ].
	^ true
]

{ #category : 'configuration' }
LcsSlotTypeRules >> ruleClass [
	^ LcsBaseSlotTypeRule
]

{ #category : 'magritte' }
LcsSlotTypeRules >> validationRulesDescriptionClasses [
	^ { LcsValidationRule }
]
