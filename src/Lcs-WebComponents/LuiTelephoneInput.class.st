Class {
	#name : 'LuiTelephoneInput',
	#superclass : 'LuiAbstractTextAreaComponent',
	#category : 'Lcs-WebComponents-Widgets',
	#package : 'Lcs-WebComponents',
	#tag : 'Widgets'
}

{ #category : 'gt views' }
LuiTelephoneInput >> gtViewBaseTagName [
	^ super gtViewBaseTagName , ' type=''tel'''
]

{ #category : 'accessing - attribute' }
LuiTelephoneInput >> maxLength [
	^ self attributes maxLength
]

{ #category : 'accessing - attribute' }
LuiTelephoneInput >> maxLength: anObject [
	^ self attributes maxLength: anObject
]

{ #category : 'accessing - attribute' }
LuiTelephoneInput >> minLength [
	^ self attributes minLength
]

{ #category : 'accessing - attribute' }
LuiTelephoneInput >> minLength: anObject [
	^ self attributes minLength: anObject
]

{ #category : 'rendering' }
LuiTelephoneInput >> renderComponentOn: html [
	html telephoneInput
		addCommonAttributes: self;
		onChange: (self handleCallbackAndRenderDependents: html);
		value: self displayValue
]
