Class {
	#name : 'LuiConfirmPasswordInput',
	#superclass : 'LuiPasswordInput',
	#category : 'Lcs-WebComponents-Widgets',
	#package : 'Lcs-WebComponents',
	#tag : 'Widgets'
}

{ #category : 'rendering' }
LuiConfirmPasswordInput >> errorMessageComponentId [
	^ self errorMessageComponent
		ifNil: [ '<no errorMessageComponent>' ]
		ifNotNil: [ :e | e componentId ]
]

{ #category : 'initialize' }
LuiConfirmPasswordInput >> initialize [
	super initialize.
	self
		onChange: (
			(LuiMatchInputsScript newOn: self)
				firstId: [ self passwordInputComponentId ];
				secondId: [ self componentId ];
				errorId: [ self errorMessageComponentId ];
				errorMessage: self inputErrorMessage;
				yourself).
	self onInvalid: (
		(LuiPreventInputScript newOn: self))
			
]

{ #category : 'error messages' }
LuiConfirmPasswordInput >> inputErrorMessage [
	^ 'The passwords do not match'
]

{ #category : 'rendering' }
LuiConfirmPasswordInput >> passwordInputComponentId [
	^ (self parentComponent respondsTo: #passwordInputComponent)
		ifTrue: [ self parentComponent componentId]
		ifFalse: ['<no passwordInputComponent>' ]
]

{ #category : 'rendering' }
LuiConfirmPasswordInput >> renderComponentOn: html [
	html passwordInput
		addCommonAttributes: self;
		callback: [ :value | self handleCallbackValue: value ];
		value: self displayValue
]
