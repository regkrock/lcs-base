Class {
	#name : 'LuiSignInButton',
	#superclass : 'LuiButton',
	#category : 'Lcs-WebComponents-Core',
	#package : 'Lcs-WebComponents',
	#tag : 'Core'
}

{ #category : 'initialize' }
LuiSignInButton >> initialize [
	super initialize.
	self 
		componentName: 'signInButton';
		cssClass: LuiCssClassesMap / #signInButton;
		label: 'Sign In'

		
]

{ #category : 'rendering' }
LuiSignInButton >> model [
	^ self parentComponent
]

{ #category : 'rendering' }
LuiSignInButton >> renderComponentOn: html [
	super renderComponentOn: html
]
