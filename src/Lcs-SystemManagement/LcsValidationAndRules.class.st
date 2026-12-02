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
LcsValidationAndRules >> validate: aValue context: aDomainObject oldValue: anOldValue [
	self collection do: [ :eachRule | 
		(eachRule
			validate: aValue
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
