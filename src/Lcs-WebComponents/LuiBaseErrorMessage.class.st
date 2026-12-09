Class {
	#name : 'LuiBaseErrorMessage',
	#superclass : 'LuiDiv',
	#category : 'Lcs-WebComponents-Core',
	#package : 'Lcs-WebComponents',
	#tag : 'Core'
}

{ #category : 'decorations - updating' }
LuiBaseErrorMessage >> hideError [
	self text: ''
]

{ #category : 'decorations - updating' }
LuiBaseErrorMessage >> showError: aSignalOrString [
	self text: (
		aSignalOrString isString
			ifTrue: [ aSignalOrString ]
			ifFalse: [ aSignalOrString messageText ])
]
