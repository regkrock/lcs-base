Class {
	#name : 'LuiJSCheckValidityFunction',
	#superclass : 'LuiJSObject',
	#instVars : [
		'',
		'errorId',
		'errorMessage'
	],
	#category : 'Lcs-WebComponents-Javascript',
	#package : 'Lcs-WebComponents',
	#tag : 'Javascript'
}

{ #category : 'accessing' }
LuiJSCheckValidityFunction >> errorId [
	^ errorId
]

{ #category : 'accessing' }
LuiJSCheckValidityFunction >> errorId: anObject [
	errorId := anObject
]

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
	^ (aJSsCanvas jQuery id: self errorId value)
		addClass: self hideErrorMessageCssClass;
		removeClass: self showErrorMessageCssClass;
		text: '';
		yourself
]

{ #category : 'css' }
LuiJSCheckValidityFunction >> hideErrorMessageCssClass [
	^ LuiCssClassesMap / #hideErrorMessage
]

{ #category : 'rendering' }
LuiJSCheckValidityFunction >> javascriptContentOn: aJsCanvas [
    aJsCanvas
        javascript: 'event.preventDefault();';
        javascript: '$("';
        javascript: (self parentComponent errorMessageIdSelector ifNil: [ 'missing' ]);
        javascript: '").text("';
        javascript: self parentComponent inputErrorMessage;
        javascript: '").removeClass("';
        javascript: (LuiCssClassesMap /#hideErrorMessage);
        javascript: '").addClass("';
        javascript: (LuiCssClassesMap /#showErrorMessage);
        javascript: '");'
]

{ #category : 'js instance' }
LuiJSCheckValidityFunction >> showError: aJSsCanvas [
	^ (aJSsCanvas jQuery id: self errorId value)
		addClass: self showErrorMessageCssClass;
		removeClass: self hideErrorMessageCssClass;
		text: self errorMessage;
		yourself
]

{ #category : 'css' }
LuiJSCheckValidityFunction >> showErrorMessageCssClass [
	^ LuiCssClassesMap / #showErrorMessage
]
