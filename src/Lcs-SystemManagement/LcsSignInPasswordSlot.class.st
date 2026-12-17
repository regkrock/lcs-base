Class {
	#name : 'LcsSignInPasswordSlot',
	#superclass : 'LcsPasswordSlot',
	#category : 'Lcs-SystemManagement-Slot',
	#package : 'Lcs-SystemManagement',
	#tag : 'Slot'
}

{ #category : 'initialize' }
LcsSignInPasswordSlot >> initialize [
	super initialize.
	self beNoPasswordHashing.
	"self removeValidationRuleWithDescription: 'Password is required';"
]
