Class {
	#name : 'LuiErrorMessage',
	#superclass : 'LuiDiv',
	#category : 'Lcs-WebComponents-Core',
	#package : 'Lcs-WebComponents',
	#tag : 'Core'
}

{ #category : 'defaults' }
LuiErrorMessage >> defaultCssClasses [
	^ OrderedCollection with: LuiCssClassesMap / #errorMessage
]

{ #category : 'initialize' }
LuiErrorMessage >> initialize [
	super initialize
]
