Class {
	#name : 'LcsValidationOrRules',
	#superclass : 'LcsValidationRules',
	#category : 'Lcs-SystemManagement-Slot',
	#package : 'Lcs-SystemManagement',
	#tag : 'Slot'
}

{ #category : 'testing' }
LcsValidationOrRules >> isOrRules [
	^ true
]

{ #category : 'validations' }
LcsValidationOrRules >> validate: aValue context: aDomainObject oldValue: anOldValue [
	self collection isEmpty ifTrue: [ ^ true ].
	self collection do: [ :eachRule | 
		(eachRule
			validate: aValue
			context: aDomainObject
			oldValue: anOldValue) ifTrue: [  ^ true ] ].
	LcsRuleValidationError
		signalInvalidValue: aValue
		rule: self
		inSlot: self parent
		oldValue: anOldValue
		context: aDomainObject.
	^ false
]
