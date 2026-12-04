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
LcsValidationOrRules >> isSatisfiedBy: aValue context: aDomainObject oldValue: anOldValue [
	self collection isEmpty ifTrue: [ ^ true ].
	self collection
		do: [ :eachRule | 
			(eachRule
				isSatisfiedBy: aValue
				context: aDomainObject
				oldValue: anOldValue)
				ifTrue: [ ^ true ] ].
	^ true
]
