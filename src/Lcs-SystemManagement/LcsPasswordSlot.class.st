Class {
	#name : 'LcsPasswordSlot',
	#superclass : 'LcsStringSlot',
	#category : 'Lcs-SystemManagement-Slot',
	#package : 'Lcs-SystemManagement',
	#tag : 'Slot'
}

{ #category : 'configuration' }
LcsPasswordSlot >> allowInitialNullRule [
	^ super allowInitialNullRule
		errorMessage: 'Password is required';
		yourself
]

{ #category : 'initialize' }
LcsPasswordSlot >> alphabet [
	^ Character alphabet
]

{ #category : 'initialize' }
LcsPasswordSlot >> beNoPasswordHashing [
	^ self presaveTransformBlock: self defaultPresaveTransformBlock
]

{ #category : 'defaults' }
LcsPasswordSlot >> defaultMinLength [
	^ 8
]

{ #category : 'defaults' }
LcsPasswordSlot >> defaultSlotName [
	^ 'password'
]

{ #category : 'initialize' }
LcsPasswordSlot >> initialize [
	super initialize.
	self slotName: self defaultSlotName.
	self beAllowInitialNull.
	self beRequired.
	self addValidationRule: self passwordValidationRule.
	self presaveTransformBlock: self passwordHashingBlock.
	self minLength: self defaultMinLength.
	self pattern: ('(?=.*\d)(?=.*[A-Z])(?=.*[^A-Za-z0-9]).{<1s>,}' expandMacrosWith: self minLength asString)
]

{ #category : 'initialize' }
LcsPasswordSlot >> passwordHashingBlock [
	^ [ :value :domainObject :oldValue | 
		value ifNotEmpty: [ LcsPasswordHasher hashPassword: value ] ]
]

{ #category : 'initialize' }
LcsPasswordSlot >> passwordNoHashingBlock [
	^ self defaultPresaveTransformBlock
]

{ #category : 'initialize' }
LcsPasswordSlot >> passwordValidationRule [
	^ LcsValidationRule new
		conditionBlock: [ :value :domainObject :oldValue | 
			value size >= 8 and: [
				value size <= (self maxLength ifNil: [ 9999 ])  and: [
				((value matchesRegex: '.*[0-9].*')) and: [
				(value matchesRegex: '.*[A-Z].*') and: [ 
				(value matchesRegex: '.*[^A-Za-z0-9].*') ] ] ] ] ];
		description: 'Password is required';
		errorMessage: 'Password must be least 8 characters long and include at least one number, one special character (' , Character specialCharacters , ') and one uppercase character';
		yourself
]

{ #category : 'initialize' }
LcsPasswordSlot >> specialCharacters [
	^ '+-/\*~<>=@,%|&?!·÷±×#$'
]

{ #category : 'initialize' }
LcsPasswordSlot >> uppercaseAlphabet [
	^ Character alphabet asUppercase
]
