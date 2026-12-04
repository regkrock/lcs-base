Class {
	#name : 'LcsPasswordAgainSlot',
	#superclass : 'LcsPasswordSlot',
	#category : 'Lcs-SystemManagement-Slot',
	#package : 'Lcs-SystemManagement',
	#tag : 'Slot'
}

{ #category : 'defaults' }
LcsPasswordAgainSlot >> defaultSlotName [
	^ 'passwordAgain'
]

{ #category : 'initialize' }
LcsPasswordAgainSlot >> passwordValidationRule [
	^ LcsValidationRule new
		conditionBlock: [ :value :domainObject :oldValue | 
			LcsPasswordHasher verifyPassword: value againstStoredHash: domainObject password  ];
		description: 'Password Again is required';
		errorMessage: 'Confirmation password does not match password';
		yourself
]
