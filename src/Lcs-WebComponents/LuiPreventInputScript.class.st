Class {
	#name : 'LuiPreventInputScript',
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
LuiPreventInputScript >> errorId [
	^ errorId
]

{ #category : 'accessing' }
LuiPreventInputScript >> errorId: anObject [
	errorId := anObject
]

{ #category : 'accessing' }
LuiPreventInputScript >> errorMessage [
	^ errorMessage ifNil: ['Passwords do not match']
]

{ #category : 'accessing' }
LuiPreventInputScript >> errorMessage: aString [
	errorMessage := aString
]

{ #category : 'js instance' }
LuiPreventInputScript >> hideError: aJSsCanvas [
	^ (aJSsCanvas jQuery id: self errorId value)
		addClass: self hideErrorMessageCssClass;
		removeClass: self showErrorMessageCssClass;
		text: '';
		yourself
]

{ #category : 'css' }
LuiPreventInputScript >> hideErrorMessageCssClass [
	^ LuiCssClassesMap / #hideErrorMessage
]

{ #category : 'rendering' }
LuiPreventInputScript >> javascriptContentOn: aJsCanvas [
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
LuiPreventInputScript >> showError: aJSsCanvas [
	^ (aJSsCanvas jQuery id: self errorId value)
		addClass: self showErrorMessageCssClass;
		removeClass: self hideErrorMessageCssClass;
		text: self errorMessage;
		yourself
]

{ #category : 'css' }
LuiPreventInputScript >> showErrorMessageCssClass [
	^ LuiCssClassesMap / #showErrorMessage
]
