Class {
	#name : 'LuEmailInput',
	#superclass : 'LuiAbstractTextAreaComponent',
	#category : 'Lcs-WebComponents-Widgets',
	#package : 'Lcs-WebComponents',
	#tag : 'Widgets'
}

{ #category : 'gt views' }
LuEmailInput >> gtViewBaseTagName [
	^ super gtViewBaseTagName , ' type=''email'''
]

{ #category : 'accessing - attribute' }
LuEmailInput >> maxLength [
	^ self attributes maxLength
]

{ #category : 'accessing - attribute' }
LuEmailInput >> maxLength: anObject [
	^ self attributes maxLength: anObject
]

{ #category : 'accessing - attribute' }
LuEmailInput >> minLength [
	^ self attributes minLength
]

{ #category : 'accessing - attribute' }
LuEmailInput >> minLength: anObject [
	^ self attributes minLength: anObject
]

{ #category : 'rendering' }
LuEmailInput >> renderComponentOn: html [
	html emailInput 
		addCommonAttributes: self;
		onChange: (self handleCallbackAndRenderDependents: html);
		value: self displayValue
]
