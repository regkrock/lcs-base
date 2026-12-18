Class {
	#name : 'LuiConfirmPasswordInput',
	#superclass : 'LuiPasswordInput',
	#category : 'Lcs-WebComponents-Widgets',
	#package : 'Lcs-WebComponents',
	#tag : 'Widgets'
}

{ #category : 'error messages' }
LuiConfirmPasswordInput >> inputErrorMessage [
	^ 'The passwords do not match'
]

{ #category : 'rendering' }
LuiConfirmPasswordInput >> passwordInputComponentId [
	^ self parentComponent passwordInputComponent componentId
]

{ #category : 'rendering' }
LuiConfirmPasswordInput >> renderComponentOn: html [
    | validateScript |
    validateScript := LuiMatchInputsScript new
        firstId: self passwordInputComponentId;
        secondId: self componentId;
        errorId: self errorMessageComponent componentId;
        errorMessage: self inputErrorMessage;
        html: html;
        yourself.
	html passwordInput
		addCommonAttributes: self;
		"onChange: (self handleCallbackAndRenderDependents: html);"
		onChange: validateScript;
		callback: [ :value | self handleCallbackValue: value ];
		"onInvalid: self preventDefaultAndShowError;"
		value: self displayValue
]
