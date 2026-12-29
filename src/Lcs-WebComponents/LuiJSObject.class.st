Class {
	#name : 'LuiJSObject',
	#superclass : 'JSObject',
	#instVars : [
		'parentComponent'
	],
	#category : 'Lcs-WebComponents-Javascript',
	#package : 'Lcs-WebComponents',
	#tag : 'Javascript'
}

{ #category : 'instance creation' }
LuiJSObject class >> newOn: aComponent [
	^ self new
		initializeOn: aComponent;
		yourself
]

{ #category : 'gt views' }
LuiJSObject >> gtRenderedFor: aView [
	<gtView>
	^ aView textEditor
		title: 'HTML';
		priority: 80;
		text: [ "self renderedJavascript" ];
		actionUpdateButton
]

{ #category : 'initialize' }
LuiJSObject >> initializeOn: aComponent [
	self parentComponent: aComponent
]

{ #category : 'accessing' }
LuiJSObject >> parentComponent [
	^ parentComponent
]

{ #category : 'accessing' }
LuiJSObject >> parentComponent: anObject [
	parentComponent := anObject
]

{ #category : 'render' }
LuiJSObject >> renderedJavascript [
	| stream |
	self printString.
	stream := WriteStream on: String new.
	JSJavascriptCanvas builder
		render: self
		on: stream.
	^ stream contents
]
