Class {
	#name : 'LuiJSObjectexamples',
	#superclass : 'LuiSeasideComponentExamples',
	#instVars : [
		'requestContext'
	],
	#category : 'Lcs-WebComponentsTests-Examples',
	#package : 'Lcs-WebComponentsTests',
	#tag : 'Examples'
}

{ #category : 'as yet unclassified' }
LuiJSObjectexamples >> createCodec [
	^ GRNullCodec new
]

{ #category : 'as yet unclassified' }
LuiJSObjectexamples >> createHandlers [
	^ #()
]

{ #category : 'as yet unclassified' }
LuiJSObjectexamples >> createRequest [
	^ WARequest new
]

{ #category : 'as yet unclassified' }
LuiJSObjectexamples >> createRequestContext [
	^ WARequestContext request: self createRequest response: self createResponse codec: self createCodec
]

{ #category : 'as yet unclassified' }
LuiJSObjectexamples >> createResponse [
	^ WABufferedResponse new
]

{ #category : 'as yet unclassified' }
LuiJSObjectexamples >> performExample: aJSObject [

	requestContext := self createRequestContext.
	WACurrentRequestContext 
		use: self requestContext
		during: [
			self
				pushAll: self createHandlers
				during: [ aJSObject javascriptContentOn: WACurrentRequestContext soleInstance ] ]
]

{ #category : 'as yet unclassified' }
LuiJSObjectexamples >> pushAll: aCollection during: aBlock [ 
	^ aCollection isEmpty
		ifTrue: [ aBlock value ]
		ifFalse: [
			self requestContext
				push: aCollection first
				during: [ self pushAll: aCollection allButFirst during: aBlock ] ]
]

{ #category : 'accessing' }
LuiJSObjectexamples >> requestContext [
	^ requestContext
]

{ #category : 'accessing' }
LuiJSObjectexamples >> requestContext: anObject [
	requestContext := anObject
]
