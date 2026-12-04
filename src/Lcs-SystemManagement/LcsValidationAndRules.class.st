Class {
	#name : 'LcsValidationAndRules',
	#superclass : 'LcsValidationRules',
	#category : 'Lcs-SystemManagement-Slot',
	#package : 'Lcs-SystemManagement',
	#tag : 'Slot'
}

{ #category : 'testing' }
LcsValidationAndRules >> isAndRules [
	^ true
]

{ #category : 'validations' }
LcsValidationAndRules >> isSatisfiedBy: aValue context: aDomainObject oldValue: anOldValue [
	self collection do: [ :eachRule | 
		(eachRule
			isSatisfiedBy: aValue
			context: aDomainObject
			oldValue: anOldValue)
				ifFalse: [ 
					LcsRuleValidationError
						signalInvalidValue: aValue
						rule: eachRule
						inSlot: self parent
						oldValue: anOldValue
						context: aDomainObject.
					^ false ] ].
	^ true
]
