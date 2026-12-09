Class {
	#name : 'LuiErrorMessage',
	#superclass : 'LuiBaseErrorMessage',
	#category : 'Lcs-WebComponents-Core',
	#package : 'Lcs-WebComponents',
	#tag : 'Core'
}

{ #category : 'defaults' }
LuiErrorMessage >> defaultCssClasses [
	^ OrderedCollection with: LuiCssClassesMap / #errorMessage
]
