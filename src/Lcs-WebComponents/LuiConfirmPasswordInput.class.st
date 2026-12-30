Class {
	#name : 'LuiConfirmPasswordInput',
	#superclass : 'LuiPasswordInput',
	#category : 'Lcs-WebComponents-Widgets',
	#package : 'Lcs-WebComponents',
	#tag : 'Widgets'
}

{ #category : 'initialize' }
LuiConfirmPasswordInput >> initialize [
	super initialize.
	self onChange: (LuiJSMatchInputsScript newOn: self)
]

{ #category : 'error messages' }
LuiConfirmPasswordInput >> inputErrorMessage [
	^ 'The passwords do not match'
]

{ #category : 'rendering' }
LuiConfirmPasswordInput >> passwordInputId [
	^ (self parentComponent respondsTo: #passwordInputComponent)
		ifTrue: [ self parentComponent componentId]
		ifFalse: ['missingPasswordInputId' ]
]

{ #category : 'rendering' }
LuiConfirmPasswordInput >> renderComponentOn: html [
	html passwordInput
		addCommonAttributes: self;
		callback: [ :value | self handleCallbackValue: value ];
		value: self displayValue
]
