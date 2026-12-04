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
	self assert: (LcsPasswordHasher verifyPassword: '' againstStoredHash: registration password).
	self assert: registration firstName isEmpty.
	self assert: registration familyName isEmpty.
	self assert: (registration dateOfBirth equals: Date today).
	self assert: registration email isEmpty.
	self assert: registration phoneNumber isEmpty.
	^ registration
]

{ #category : 'examples' }
LcsUserRegistrationProcessExamples >> userRegistrationPasswordAgainValidation [
	<gtExample>
	| registration |
	registration := self userRegistrationPasswordValidation.

	self 
		assert: [ registration passwordAgain: '' ] 
		error: LcsInvalidSlotTypeError 
		messageEquals: 'Attempt to update passwordAgain  slot("LcsPasswordAgainSlot") in "LcsUserRegistrationProcess" with: '''''.
		
	self 
		assert: [ registration passwordAgain: 'asdf' ] 
		error: LcsRuleValidationError 
		messageEquals: 'Confirmation password does not match password'.

	
	registration passwordAgain: 'A1$bcdefg'.
	self assert: (LcsPasswordHasher verifyPassword: 'A1$bcdefg' againstStoredHash: registration passwordAgain).
	self deny: registration passwordAgain equals: 'A1$bcdefg'.
	
	"self assert: registration password equals: registration passwordAgain."

	^ registration
]

{ #category : 'examples' }
LcsUserRegistrationProcessExamples >> userRegistrationPasswordValidation [
	<gtExample>
	| registration |
	registration := self userRegistrationUserIdValidation.

	self assert: [ registration password: '' ] error: LcsInvalidSlotTypeError messageEquals: 'Attempt to update password  slot("LcsPasswordSlot") in "LcsUserRegistrationProcess" with: '''''.
	self 
		assert: [ registration password: 'asdf' ] 
		error: LcsRuleValidationError 
		messageEquals: 'Password must be least 8 characters long and include at least one number, one special character (+-/\*~<>=@,%|&?!·÷±×) and one uppercase character'.

	
	registration password: 'A1$bcdefg'.
	self assert: (LcsPasswordHasher verifyPassword: 'A1$bcdefg' againstStoredHash: registration password).
	self deny: registration password equals: 'A1$bcdefg'.

	^ registration
]

{ #category : 'examples' }
LcsUserRegistrationProcessExamples >> userRegistrationUserIdValidation [
	<gtExample>
	| registration |
	registration := self newUserRegistrationProcess.

	self 
		assert: [ registration userId: 'superuser' ] 
		error: LcsRuleValidationError 
		messageEquals: 'User Id already exists, please choose a different User Id'.

	self assert: registration userId equals: ''.

	registration userId: 'foo'.
	self assert: registration userId equals: 'foo'.
	
	self 
		assert: [ registration userId: '' ] error: LcsInvalidSlotTypeError 
		messageEquals: 'Attempt to update userId  slot("LcsStringSlot") in "LcsUserRegistrationProcess" with: '''''.

	self 
		assert: [ registration userId: nil ] error: LcsInvalidSlotTypeError 
		messageEquals: 'Attempt to update userId  slot("LcsStringSlot") in "LcsUserRegistrationProcess" with: nil'.

	self 
		assert: [ registration userId: '' ] 
		error: LcsInvalidSlotTypeError 
		messageEquals: 'Attempt to update userId  slot("LcsStringSlot") in "LcsUserRegistrationProcess" with: '''''. 

	self assert: registration userId equals: 'foo'.
	^ registration
]
