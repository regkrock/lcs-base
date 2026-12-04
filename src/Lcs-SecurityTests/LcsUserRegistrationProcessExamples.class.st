Class {
	#name : 'LcsUserRegistrationProcessExamples',
	#superclass : 'LcsExamples',
	#category : 'Lcs-SecurityTests-Examples',
	#package : 'Lcs-SecurityTests',
	#tag : 'Examples'
}

{ #category : 'examples' }
LcsUserRegistrationProcessExamples >> newUserRegistrationProcess [
	<gtExample>
	| registration |
	registration := LcsUserRegistrationProcess new.
	self assert: registration userId isEmpty.
	self assert: registration password isEmpty.
	self assert: registration passwordAgain isEmpty.
	self assert: registration firstName isEmpty.
	self assert: registration familyName isEmpty.
	self assert: (registration dateOfBirth equals: Date today).
	self assert: registration email isEmpty.
	self assert: registration phoneNumber isEmpty.
	^ registration
]

{ #category : 'examples' }
LcsUserRegistrationProcessExamples >> userRegistrationUserValidation [
	<gtExample>
	| registration |
	registration := self newUserRegistrationProcess.

	self should: [ registration userId: 'superuser' ] raise: LcsRuleValidationError.
	self 
		assert: (
			[ registration userId: 'superuser' ] 
				on: LcsRuleValidationError 
				do: [ :s | s return: s messageText]) 
		equals: 'User Id already exists, please choose a different User Id'.

	self assert: registration userId equals: ''.

	registration userId: 'foo'.
	self assert: registration userId equals: 'foo'.
	
	self should: [ registration userId: '' ] raise: LcsInvalidSlotTypeError.
	
	self 
		assert: (
			[ registration userId: '' ] 
				on: LcsInvalidSlotTypeError 
				do: [ :s | s return: s messageText])
		equals: 'Attempt to update userId  slot("LcsStringSlot") in "LcsUserRegistrationProcess" with: '''''.

	self should: [ registration userId: nil ] raise: LcsInvalidSlotTypeError.
	self 
		assert: ([ registration userId: nil ] 
					on: LcsInvalidSlotTypeError 
					do: [ :s | s return: s messageText]) 
		equals: 'Attempt to update userId  slot("LcsStringSlot") in "LcsUserRegistrationProcess" with: nil'.

	self 
		assert: (
			[ registration userId: '' ] 
				on: LcsInvalidSlotTypeError 
				do: [ :s | s return: s messageText]) 
		equals: 'Attempt to update userId  slot("LcsStringSlot") in "LcsUserRegistrationProcess" with: '''''. 

	self assert: registration userId equals: 'foo'.
	^ registration
]
