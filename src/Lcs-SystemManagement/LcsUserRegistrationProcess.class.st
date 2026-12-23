Class {
	#name : 'LcsUserRegistrationProcess',
	#superclass : 'LcsModel',
	#instVars : [
		'password',
		'userId',
		'confirmPassword',
		'firstName',
		'familyName',
		'email',
		'dateOfBirth',
		'phoneNumber'
	],
	#category : 'Lcs-SystemManagement-Domain',
	#package : 'Lcs-SystemManagement',
	#tag : 'Domain'
}

{ #category : 'slot definitions' }
LcsUserRegistrationProcess class >> confirmPasswordSlotDefinition [
	<accessorSlotDefinition>
	| tmp2 |
	tmp2 := LcsConfirmaPsswordSlot new.
	tmp2
		slotName: 'confirmPassword';
		makeDirectUpdateOfVariable.
	^ tmp2 yourself
]

{ #category : 'slot definitions' }
LcsUserRegistrationProcess class >> dateOfBirthSlotDefinition [
	<accessorSlotDefinition>
	^ LcsDateOfBirthSlot new
]

{ #category : 'slot definitions' }
LcsUserRegistrationProcess class >> emailSlotDefinition [
	<accessorSlotDefinition>
	^ LcsEmailSlot new
		slotName: 'email';
		required: true;
		yourself
]

{ #category : 'slot definitions' }
LcsUserRegistrationProcess class >> familyNameSlotDefinition [
	<accessorSlotDefinition>
	^ LcsStringSlot new
		slotName: 'familyName';
		addSlotTypeRule: LcsAllowNullSlotTypeRule new;
		addSlotTypeRule: LcsInstanceIsKindOfSlotTypesRule new;
		beAllowInitialNull;
		required: true;
		yourself
]

{ #category : 'slot definitions' }
LcsUserRegistrationProcess class >> firstNameSlotDefinition [
	<accessorSlotDefinition>
	^ LcsStringSlot new
		slotName: 'firstName';
		addSlotType: String;
		addSlotTypeRule: LcsAllowNullSlotTypeRule new;
		addSlotTypeRule: LcsInstanceIsKindOfSlotTypesRule new;
		beAllowInitialNull;
		required: true;
		yourself
]

{ #category : 'slot definitions' }
LcsUserRegistrationProcess class >> passwordSlotDefinition [
	<accessorSlotDefinition>
	^ LcsPasswordSlot new
		makeDirectUpdateOfVariable;
		tooltip: 'Password must be least 8 characters long and include at least one number, one special character (' , Character specialCharacters , ') and one uppercase character';
		yourself
]

{ #category : 'slot definitions' }
LcsUserRegistrationProcess class >> phoneNumberSlotDefinition [
	<accessorSlotDefinition>
	^ LcsPhoneNumberSlot new
		slotName: 'phoneNumber';
		required: true;
		yourself
]

{ #category : 'slot definitions' }
LcsUserRegistrationProcess class >> userIdSlotDefinition [
	<accessorSlotDefinition>
	^ LcsStringSlot new
		slotName: 'userId';
		beRequired;
		beAllowInitialNull;
		minLength: 3;
		addValidationRule: (
			LcsValidationAndRules new 
				addRuleBlock: [ :value :domainObject : oldValue | value notEmpty ]
					description: 'User Id is required';
				addRuleBlock: [ :value :domainObject : oldValue | 
					domainObject isUserIdUnique: value oldValue: oldValue ]
						description: 'User Id already exists, please choose a different User Id';
				yourself);
		makeDirectUpdateOfVariable;
		tooltip: 'Create a user id. It must be at least 3 characters long and it must be unique to the system.';
		yourself
]

{ #category : 'accessing' }
LcsUserRegistrationProcess >> confirmPassword [
	^ self slotVarNamed: 'confirmPassword'
]

{ #category : 'accessing' }
LcsUserRegistrationProcess >> confirmPassword: anObject [
	self slotVarNamed: 'confirmPassword' put: anObject
]

{ #category : 'accessing' }
LcsUserRegistrationProcess >> dateOfBirth [
	^ self slotVarNamed: 'dateOfBirth'
]

{ #category : 'accessing' }
LcsUserRegistrationProcess >> dateOfBirth: anObject [
	self slotVarNamed: 'dateOfBirth' put: anObject
]

{ #category : 'accessing' }
LcsUserRegistrationProcess >> email [
	^ self slotVarNamed: 'email'
]

{ #category : 'accessing' }
LcsUserRegistrationProcess >> email: anObject [
	self slotVarNamed: 'email' put: anObject
]

{ #category : 'accessing' }
LcsUserRegistrationProcess >> familyName [
	^ self slotVarNamed: 'familyName'
]

{ #category : 'accessing' }
LcsUserRegistrationProcess >> familyName: anObject [
	self slotVarNamed: 'familyName' put: anObject
]

{ #category : 'accessing' }
LcsUserRegistrationProcess >> firstName [
	^ self slotVarNamed: 'firstName'
]

{ #category : 'accessing' }
LcsUserRegistrationProcess >> firstName: anObject [
	self slotVarNamed: 'firstName' put: anObject
]

{ #category : 'testing' }
LcsUserRegistrationProcess >> isUserIdUnique: value oldValue: oldValue [
	(oldValue isNil and: [ value isEmpty ]) ifTrue: [ ^ true ].
	^ (self currentSystem securityModule hasUserWithId: value) not
]

{ #category : 'accessing' }
LcsUserRegistrationProcess >> password [
	^ self slotVarNamed: 'password'
]

{ #category : 'accessing' }
LcsUserRegistrationProcess >> password: anObject [
	self slotVarNamed: 'password' put: anObject
]

{ #category : 'accessing' }
LcsUserRegistrationProcess >> phoneNumber [
	^ self slotVarNamed: 'phoneNumber'
]

{ #category : 'accessing' }
LcsUserRegistrationProcess >> phoneNumber: anObject [
	self slotVarNamed: 'phoneNumber' put: anObject
]

{ #category : 'events' }
LcsUserRegistrationProcess >> registerUser [
	| user |
	user := [ self currentSystem securityModule userWithId: self userId ]
				on: LcsItemNotFoundError
				do: [ :s | s return: nil ]. 
				
	user ifNotNil: [
		LcsSigninError signal:  'User id already exists'.
		^ false ].

	user isNil ifTrue: [
		LcsSigninError signal:  'A user id must be specified'.
		^ false].
	(user verifyPassword: self password) ifFalse: [
		LcsSigninError signal:  'Invalid User Id and Password combination'.
		^ false ].
	self currentSystem currentUser: user.
	^ true
]

{ #category : 'as yet unclassified' }
LcsUserRegistrationProcess >> saveChanges [
	self halt.
]

{ #category : 'accessing' }
LcsUserRegistrationProcess >> userId [
	^ self slotVarNamed: 'userId'
]

{ #category : 'accessing' }
LcsUserRegistrationProcess >> userId: anObject [
	self slotVarNamed: 'userId' put: anObject
]
