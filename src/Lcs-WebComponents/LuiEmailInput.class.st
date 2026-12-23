Class {
	#name : 'LuiEmailInput',
	#superclass : 'LuiAbstractTextAreaComponent',
	#category : 'Lcs-WebComponents-Widgets',
	#package : 'Lcs-WebComponents',
	#tag : 'Widgets'
}

{ #category : 'gt views' }
LuiEmailInput >> gtViewBaseTagName [
	^ super gtViewBaseTagName , ' type=''email'''
]

{ #category : 'accessing - attribute' }
LuiEmailInput >> maxLength [
	^ self attributes maxLength
]

{ #category : 'accessing - attribute' }
LuiEmailInput >> maxLength: anObject [
	^ self attributes maxLength: anObject
]

{ #category : 'accessing - attribute' }
LuiEmailInput >> minLength [
	^ self attributes minLength
]

{ #category : 'accessing - attribute' }
LuiEmailInput >> minLength: anObject [
	^ self attributes minLength: anObject
]

{ #category : 'rendering' }
LuiEmailInput >> renderComponentOn: html [
	html emailInput 
		addCommonAttributes: self;
		onChange: (self handleCallbackAndRenderDependents: html);
		value: self displayValue
]
