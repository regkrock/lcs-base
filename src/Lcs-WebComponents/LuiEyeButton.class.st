Class {
	#name : 'LuiEyeButton',
	#superclass : 'LuiButton',
	#category : 'Lcs-WebComponents-Widgets',
	#package : 'Lcs-WebComponents',
	#tag : 'Widgets'
}

{ #category : 'defaults' }
LuiEyeButton >> defaultCssClasses [
	^ OrderedCollection with: LuiCssClassesMap / #togglePassword
]

{ #category : 'initialize' }
LuiEyeButton >> initialize [
	super initialize.
	self componentName: 'eyeButton'.
	self attributes attributeAt: 'arial-label' put: 'Show password'.
]
