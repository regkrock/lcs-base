Class {
	#name : 'LcsSignInProcess',
	#superclass : 'LcsSupportDomainObject',
	#instVars : [
		'password',
		'userId'
	],
	#category : 'Lcs-SystemManagement-Domain',
	#package : 'Lcs-SystemManagement',
	#tag : 'Domain'
}

{ #category : 'slot definitions' }
LcsSignInProcess class >> passwordSlotDefinition [
	<accessorSlotDefinition>
	^ LcsPasswordSlot new
		makeDirectUpdateOfVariable;
		removeValidationRuleWithDescription: 'Password is required';
		yourself
]

{ #category : 'slot definitions' }
LcsSignInProcess class >> userIdSlotDefinition [
	<accessorSlotDefinition>
	^ LcsStringSlot new
		slotName: 'userId';
		makeDirectUpdateOfVariable;
		yourself
]

{ #category : 'accessing' }
LcsSignInProcess >> password [
	^ self slotVarNamed: 'password'
]

{ #category : 'accessing' }
LcsSignInProcess >> password: anObject [
	self slotVarNamed: 'password' put: anObject
]

{ #category : 'events' }
LcsSignInProcess >> signInUser [
	| user |
	user := [ self currentSystem securityModule userWithId: self userId ]
				on: LcsItemNotFoundError
				do: [ :s | s return: nil ].
	user ifNil: [
		LcsSigninError signal:  'Invalid User Id and Password combination'.
		^ false ].
	(user verifyPassword: self password) ifFalse: [
		LcsSigninError signal:  'Invalid User Id and Password combination'.
		^ false ].
	self currentSystem currentUser: user.
	^ true
]

{ #category : 'accessing' }
LcsSignInProcess >> userId [
	^ self slotVarNamed: 'userId'
]

{ #category : 'accessing' }
LcsSignInProcess >> userId: anObject [
	self slotVarNamed: 'userId' put: anObject
]
