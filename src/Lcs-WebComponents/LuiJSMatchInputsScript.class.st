Class {
	#name : 'LuiJSMatchInputsScript',
	#superclass : 'LuiJSObject',
	#instVars : [
		'',
		'errorMessage'
	],
	#category : 'Lcs-WebComponents-Javascript',
	#package : 'Lcs-WebComponents',
	#tag : 'Javascript'
}

{ #category : 'accessing' }
LuiJSMatchInputsScript >> errorMessage [
	^ errorMessage ifNil: [ errorMessage := self inputErrorMessage ]
]

{ #category : 'accessing' }
LuiJSMatchInputsScript >> errorMessage: aString [
	errorMessage := aString
]

{ #category : 'rendering' }
LuiJSMatchInputsScript >> hideError: aJSsCanvas [
	^ (aJSsCanvas jQuery id: self errorMessageId)
		text: '';
		addClass: self hideErrorMessageCssClass;
		removeClass: self showErrorMessageCssClass;
		yourself
]

{ #category : 'css' }
LuiJSMatchInputsScript >> hideErrorMessageCssClass [
	^ LuiCssClassesMap / #hideErrorMessage
]

{ #category : 'accessing' }
LuiJSMatchInputsScript >> inputErrorMessage [
	^ (self parentComponent ifNil: [ ^ 'missingInputErrorMessage' ]) inputErrorMessage
]

{ #category : 'rendering' }
LuiJSMatchInputsScript >> javascriptContentOn: aJsCanvas [
    aJsCanvas
        javascript: 'var p1 = document.getElementById(';
        javascript: self passwordInputId;
        javascript: '); var p2 = document.getElementById(';
        javascript: self parentComponentId;
        javascript: '); if (p1.value !== p2.value) { p2.setCustomValidity(';
        javascript: self errorMessage;
        javascript: '); ';
        render: (self showError: aJsCanvas);
        javascript: '} else { p2.setCustomValidity(""); ';
        render: (self hideError: aJsCanvas);
        javascript: '; }';
        javascript: 'document.getElementById(';
        javascript: self parentComponentId;
        javascript: ').checkValidity()'
]

{ #category : 'accessing' }
LuiJSMatchInputsScript >> passwordInputId [
	^ (self parentComponent ifNil: [ ^ 'missingPasswordInputId' ]) passwordInputId
]

{ #category : 'rendering' }
LuiJSMatchInputsScript >> showError: aJSsCanvas [
	^ (aJSsCanvas jQuery id: self errorMessageId)
		text: self errorMessage;
		addClass: self showErrorMessageCssClass;
		removeClass: self hideErrorMessageCssClass;
		yourself
]

{ #category : 'css' }
LuiJSMatchInputsScript >> showErrorMessageCssClass [
	^ LuiCssClassesMap / #showErrorMessage
]
