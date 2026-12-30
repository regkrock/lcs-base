Class {
	#name : 'LuiJSPasswordOnChangeFunction',
	#superclass : 'LuiJSObject',
	#instVars : [
		'callback'
	],
	#category : 'Lcs-WebComponents-Javascript',
	#package : 'Lcs-WebComponents',
	#tag : 'Javascript'
}

{ #category : 'rendering' }
LuiJSPasswordOnChangeFunction >> addDependentComponentsTo: dependentsJsObject [
	^ dependentsJsObject script: [ :js | 
		self dependentComponents do: [ :eachComponent | 
			js render: ((
				js jQuery id: eachComponent parentComponentId) 
					load html: [ :html | eachComponent parentComponent renderDetailsOn: html ]) ] ]
]

{ #category : 'rendering' }
LuiJSPasswordOnChangeFunction >> addDependentComponentsTo: ajaxObject canvas: aJSCanvas [
	| dependentsJsObject |
	self hasDependentComponents ifFalse: [ ^ self ].
	dependentsJsObject := aJSCanvas jQuery ajax.
	self addDependentComponentsTo: dependentsJsObject.
	ajaxObject onSuccess: ajaxObject
]

{ #category : 'accessing' }
LuiJSPasswordOnChangeFunction >> callback [
	^ callback
]

{ #category : 'accessing' }
LuiJSPasswordOnChangeFunction >> callback: anObject [
	callback := anObject
]

{ #category : 'rendering' }
LuiJSPasswordOnChangeFunction >> checkValidityScriptOn: aJSCanvas [
	^ (aJSCanvas javascript alias: 'document')
		call: 'getElementById' with: self parentComponentId;
		call: 'checkValidity'
]

{ #category : 'rendering' }
LuiJSPasswordOnChangeFunction >> clearAndHideErrorMessage: aJSCanvas [
	aJSCanvas render: (
		(aJSCanvas jQuery id: self errorMessageId)
			text: '';
			removeClass: LuiCssClassesMap / #showErrorMessage;
			addClass: LuiCssClassesMap / #hideErrorMessage;
			yourself)
]

{ #category : 'decoration' }
LuiJSPasswordOnChangeFunction >> dependentComponents [
	^ self parentComponent dependentComponents
]

{ #category : 'testing' }
LuiJSPasswordOnChangeFunction >> hasDependentComponents [
	self parentComponent isNil ifTrue: [ ^ false ].
	^ self parentComponent hasDependentComponents
]

{ #category : 'rendering' }
LuiJSPasswordOnChangeFunction >> javascriptContentOn: aJSCanvas [
	| ajaxObject |
	ajaxObject := aJSCanvas jQuery ajax.
	ajaxObject
		script: [ :s | self clearAndHideErrorMessage: s ];
		callback: [ :value | self parentComponent handleCallbackValue: value ]
			value: (aJSCanvas jQuery id: self parentComponentId) value.

	self addDependentComponentsTo: ajaxObject canvas: aJSCanvas.
	ajaxObject 
		condition: (self checkValidityScriptOn: aJSCanvas).
	aJSCanvas render: ajaxObject
]
