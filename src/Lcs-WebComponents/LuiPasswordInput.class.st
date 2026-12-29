Class {
	#name : 'LuiPasswordInput',
	#superclass : 'LuiTextInput',
	#category : 'Lcs-WebComponents-Widgets',
	#package : 'Lcs-WebComponents',
	#tag : 'Widgets'
}

{ #category : 'commands' }
LuiPasswordInput >> beCurrentPasswordAutocomplete [
	self autocomplete: 'current-password'
]

{ #category : 'commands' }
LuiPasswordInput >> beNewPasswordAutocomplete [
	self autocomplete: 'new-password'
]

{ #category : 'gt views' }
LuiPasswordInput >> gtViewBaseTagName [
	^ super gtViewBaseTagName , ' type=''password'''
]

{ #category : 'initialize' }
LuiPasswordInput >> initialize [
	super initialize.
	self removeDependentComponent: self.
	self onInvalid: (LuiJSCheckValidityFunction newOn: self).
	self onChange: (LuiJSPasswordOnChangeFunction newOn: self)
]

{ #category : 'rendering' }
LuiPasswordInput >> renderComponentOn: html [
	html passwordInput
		addCommonAttributes: self;
		onChange: (self handleCallbackAndRenderDependents: html);
		value: self displayValue
]
