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
LuiJSPasswordOnChangeFunction >> addRenderingOfComponent: aComponent to: aJSCanvas [
	aJSCanvas
		render: ((aJSCanvas jQuery id: aComponent parentComponentId) load
				html: [ :html | aComponent parentComponent renderDetailsOn: html ])
]

{ #category : 'accessing' }
LuiJSPasswordOnChangeFunction >> callback [
	^ callback
]

{ #category : 'accessing' }
LuiJSPasswordOnChangeFunction >> callback: anObject [
	callback := anObject
]

{ #category : 'as yet unclassified' }
LuiJSPasswordOnChangeFunction >> clearAndHideErrorMessage: aJSScript [
	^ (aJSScript jQuery id: self errorMessageId)
		value: '';
		removeClass: LuiCssClassesMap / #showErrorMessage;
		addClass: LuiCssClassesMap / #hideErrorMessage;
		yourself
]

{ #category : 'as yet unclassified' }
LuiJSPasswordOnChangeFunction >> errorMessageId [
	^ (self parentComponent respondsTo: #errorMessageId)
		ifTrue: [ self parentComponent errorMessageId]
		ifFalse: [ 'missingErrorMessageId' ]
]

{ #category : 'rendering' }
LuiJSPasswordOnChangeFunction >> javascriptContentOn2: aJSCanvas [
    aJSCanvas
		render: (self clearAndHideErrorMessage: aJSCanvas);
		render: (aJSCanvas jQuery ajax callback: [ :value | self parentComponent handleCallbackValue: value ]
			value: (aJSCanvas jQuery id: self parentComponent componentId) value).
	self renderDependentComponentsOn: aJSCanvas.
	aJSCanvas
		render: (aJSCanvas jQuery ajax condition: self parentComponent checkValidityFunction).
]

{ #category : 'rendering' }
LuiJSPasswordOnChangeFunction >> javascriptContentOn: aJSCanvas [
	"aJSCanvas render: (
		aJSCanvas jQuery ajax
			render: (self clearAndHideErrorMessage: aJSCanvas);
			callback: [ :value | self parentComponent handleCallbackValue: value ]
				value: (aJSCanvas jQuery id: self parentComponentId) value;
			onSuccess: (self renderDependentComponentsOn: aJSCanvas);
			condition: self parentComponent checkValidityFunction)"
]

{ #category : 'components - querying' }
LuiJSPasswordOnChangeFunction >> parentComponentId [
	^ self parentComponent componentId
]

{ #category : 'rendering' }
LuiJSPasswordOnChangeFunction >> renderDependentComponentsOn: aJSCanvas [ 
	self parentComponent hasDependentComponents ifFalse: [ ^ self ].
	self parentComponent dependentComponents do: [ :eachComponent |
		self addRenderingOfComponent: eachComponent to: aJSCanvas ].
]
