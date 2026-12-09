Class {
	#name : 'LuiInputErrorMessage',
	#superclass : 'LuiBaseErrorMessage',
	#category : 'Lcs-WebComponents-Core',
	#package : 'Lcs-WebComponents',
	#tag : 'Core'
}

{ #category : 'defaults' }
LuiInputErrorMessage >> defaultCssClasses [
	^ OrderedCollection
		with: LuiCssClassesMap / #inputErrorMessage
		with: LuiCssClassesMap / #hideErrorMessage
]

{ #category : 'decorations - updating' }
LuiInputErrorMessage >> hideError [
	super hideError.
	self removeCssClass: LuiCssClassesMap / #showErrorMessage. 
	self addCssClass: LuiCssClassesMap / #hideErrorMessage
]

{ #category : 'decorations - updating' }
LuiInputErrorMessage >> showError: aSignal [
	super showError: aSignal.
	self removeCssClass: LuiCssClassesMap / #hideErrorMessage.
	self addCssClass: LuiCssClassesMap / #showErrorMessage
]
