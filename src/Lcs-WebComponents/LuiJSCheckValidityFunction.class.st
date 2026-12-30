Class {
	#name : 'LuiJSCheckValidityFunction',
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
LuiJSCheckValidityFunction >> errorMessage [
	^ errorMessage ifNil: ['Passwords do not match']
]

{ #category : 'accessing' }
LuiJSCheckValidityFunction >> errorMessage: aString [
	errorMessage := aString
]

{ #category : 'js instance' }
LuiJSCheckValidityFunction >> hideError: aJSsCanvas [
	^ (aJSsCanvas jQuery id: self errorMessageId)
		addClass: self hideErrorMessageCssClass;
		removeClass: self showErrorMessageCssClass;
		text: '';
		yourself
]

{ #category : 'css' }
LuiJSCheckValidityFunction >> hideErrorMessageCssClass [
	^ LuiCssClassesMap / #hideErrorMessage
]

{ #category : 'accessing' }
LuiJSCheckValidityFunction >> inputErrorMessage [
	^ (self parentComponent ifNil: [ ^ 'missing error message' ]) inputErrorMessage
]

{ #category : 'rendering' }
LuiJSCheckValidityFunction >> javascriptContentOn: aJsCanvas [
	aJsCanvas
		javascript: 'event.preventDefault();';
		javascript: '$("';
		javascript: self errorMessageId;
		javascript: '").text("';
		javascript: self inputErrorMessage;
		javascript: '").removeClass("';
		javascript: self hideErrorMessageCssClass;
		javascript: '").addClass("';
		javascript: self showErrorMessageCssClass;
		javascript: '");'
]

{ #category : 'js instance' }
LuiJSCheckValidityFunction >> showError: aJSsCanvas [
	^ (aJSsCanvas jQuery id: self errorMessageId)
		addClass: self showErrorMessageCssClass;
		removeClass: self hideErrorMessageCssClass;
		text: self errorMessage;
		yourself
]

{ #category : 'css' }
LuiJSCheckValidityFunction >> showErrorMessageCssClass [
	^ LuiCssClassesMap / #showErrorMessage
]
