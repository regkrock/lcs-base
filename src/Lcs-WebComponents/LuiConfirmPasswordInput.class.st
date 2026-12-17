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
        errorMessage: 'Passwords do not match.';
        html: html;
        yourself.
	html passwordInput
		addCommonAttributes: self;
		"onChange: (self handleCallbackAndRenderDependents: html);"
		onChange: validateScript;
		callback: [ :value | self handleCallbackValue: value ];
		onInvalid: self preventDefaultAndShowError;
		value: self displayValue
]

{ #category : 'rendering' }
LuiConfirmPasswordInput >> setCustomValidity [
	"1. Set custom validity on the raw DOM element (this)"
	^ (JSStream on: 'this.setCustomValidity(this.value !== document.getElementById("' , self passwordInputComponentId, '").value ? "Passwords do not match." : "")') 
	,
    "2. Check overall validity and update UI"
	(JSStream on: 'if (!this.checkValidity()) { $("#', self errorMessageId, '").text(this.validationMessage).show(); } else { $("#', self errorMessageId, '").hide(); }')
]
