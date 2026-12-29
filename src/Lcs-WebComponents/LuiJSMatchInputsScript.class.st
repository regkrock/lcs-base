Class {
	#name : 'LuiJSMatchInputsScript',
	#superclass : 'LuiJSObject',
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
LuiJSMatchInputsScript >> errorId [
	^ errorId
]

{ #category : 'accessing' }
LuiJSMatchInputsScript >> errorId: anObject [
	errorId := anObject
]

{ #category : 'accessing' }
LuiJSMatchInputsScript >> errorMessage [
	^ errorMessage ifNil: ['Passwords do not match']
]

{ #category : 'accessing' }
LuiJSMatchInputsScript >> errorMessage: aString [
	errorMessage := aString
]

{ #category : 'accessing' }
LuiJSMatchInputsScript >> firstId [
	^ firstId
]

{ #category : 'accessing' }
LuiJSMatchInputsScript >> firstId: anObject [
	firstId := anObject
]

{ #category : 'private' }
LuiJSMatchInputsScript >> hideError: aJSsCanvas [
	^ (aJSsCanvas jQuery id: self errorId value)
		addClass: self hideErrorMessageCssClass;
		removeClass: self showErrorMessageCssClass;
		text: '';
		yourself
]

{ #category : 'private' }
LuiJSMatchInputsScript >> hideErrorMessageCssClass [
	^ LuiCssClassesMap / #hideErrorMessage
]

{ #category : 'accessing' }
LuiJSMatchInputsScript >> html [
	^ html
]

{ #category : 'accessing' }
LuiJSMatchInputsScript >> html: anObject [
	html := anObject
]

{ #category : 'rendering' }
LuiJSMatchInputsScript >> javascriptContentOn: aJsCanvas [
    aJsCanvas
        javascript: 'var p1 = document.getElementById(';
        javascript: ((self firstId value) ifNil: [ 'missing']);
        javascript: '); var p2 = document.getElementById(';
        javascript: ((self secondId value) ifNil: [ 'missing']);
        javascript: '); if (p1.value !== p2.value) { p2.setCustomValidity(';
        javascript: self errorMessage value;
        javascript: '); ';
        render: (self showError: aJsCanvas);
        javascript: '} else { p2.setCustomValidity(""); ';
        render: (self hideError: aJsCanvas);
        javascript: '; }';
        javascript: 'document.getElementById(';
        javascript: ((self secondId value) ifNil: [ 'missing']);
        javascript: ').checkValidity()'
]

{ #category : 'accessing' }
LuiJSMatchInputsScript >> secondId [
	^ secondId
]

{ #category : 'accessing' }
LuiJSMatchInputsScript >> secondId: anObject [
	secondId := anObject
]

{ #category : 'private' }
LuiJSMatchInputsScript >> showError: aJSsCanvas [
	^ (aJSsCanvas jQuery id: self errorId value)
		addClass: self showErrorMessageCssClass;
		removeClass: self hideErrorMessageCssClass;
		text: self errorMessage;
		yourself
]

{ #category : 'private' }
LuiJSMatchInputsScript >> showErrorMessageCssClass [
	^ LuiCssClassesMap / #showErrorMessage
]
