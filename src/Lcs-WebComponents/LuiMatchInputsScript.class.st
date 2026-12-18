Class {
	#name : 'LuiMatchInputsScript',
	#superclass : 'JSObject',
	#instVars : [
		'firstId',
		'secondId',
		'errorId',
		'html',
		'errorMessage'
	],
	#category : 'Lcs-WebComponents-Javascript',
	#package : 'Lcs-WebComponents',
	#tag : 'Javascript'
}

{ #category : 'accessing' }
LuiMatchInputsScript >> errorId [
	^ errorId
]

{ #category : 'accessing' }
LuiMatchInputsScript >> errorId: anObject [
	errorId := anObject
]

{ #category : 'accessing' }
LuiMatchInputsScript >> errorMessage [
	^ errorMessage ifNil: ['Passwords do not match']
]

{ #category : 'accessing' }
LuiMatchInputsScript >> errorMessage: aString [
	errorMessage := aString
]

{ #category : 'accessing' }
LuiMatchInputsScript >> firstId [
	^ firstId
]

{ #category : 'accessing' }
LuiMatchInputsScript >> firstId: anObject [
	firstId := anObject
]

{ #category : 'private' }
LuiMatchInputsScript >> hideError: aJSsCanvas [
	^ (aJSsCanvas jQuery id: self errorId)
		addClass: self hideErrorMessageCssClass;
		removeClass: self showErrorMessageCssClass;
		text: '';
		yourself
]

{ #category : 'private' }
LuiMatchInputsScript >> hideErrorMessageCssClass [
	^ LuiCssClassesMap / #hideErrorMessage
]

{ #category : 'accessing' }
LuiMatchInputsScript >> html [
	^ html
]

{ #category : 'accessing' }
LuiMatchInputsScript >> html: anObject [
	html := anObject
]

{ #category : 'rendering' }
LuiMatchInputsScript >> javascriptContentOn: aJsCanvas [
    aJsCanvas
        javascript: 'var p1 = document.getElementById(';
        render: firstId;
        javascript: '); var p2 = document.getElementById(';
        render: secondId;
        javascript: '); if (p1.value !== p2.value) { p2.setCustomValidity(';
        render: self errorMessage;
        javascript: '); ';
        render: (self showError: aJsCanvas);
        javascript: '} else { p2.setCustomValidity(""); ';
        render: (self hideError: aJsCanvas);
        javascript: '; }';
        javascript: 'document.getElementById(';
        render: secondId;
        javascript: ').checkValidity()'
]

{ #category : 'accessing' }
LuiMatchInputsScript >> secondId [
	^ secondId
]

{ #category : 'accessing' }
LuiMatchInputsScript >> secondId: anObject [
	secondId := anObject
]

{ #category : 'private' }
LuiMatchInputsScript >> showError: aJSsCanvas [
	^ (aJSsCanvas jQuery id: self errorId)
		addClass: self showErrorMessageCssClass;
		removeClass: self hideErrorMessageCssClass;
		text: self errorMessage;
		yourself
]

{ #category : 'private' }
LuiMatchInputsScript >> showErrorMessageCssClass [
	^ LuiCssClassesMap / #showErrorMessage
]
