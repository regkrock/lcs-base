Class {
	#name : 'LuiCssClassesMap',
	#superclass : 'LcsObject',
	#instVars : [
		'cssClassesMap'
	],
	#classInstVars : [
		'Singleton'
	],
	#category : 'Lcs-WebComponents-Libraries',
	#package : 'Lcs-WebComponents',
	#tag : 'Libraries'
}

{ #category : 'accessing' }
LuiCssClassesMap class >> / aSymbol [
	^ self singleton cssClassFor: aSymbol
]

{ #category : 'singleton' }
LuiCssClassesMap class >> reset [
	self singleton: nil.
	self singleton
]

{ #category : 'accessing' }
LuiCssClassesMap class >> singleton [
	^ Singleton ifNil: [ Singleton := self basicNew initialize ]
]

{ #category : 'accessing' }
LuiCssClassesMap class >> singleton: anObject [
	Singleton := anObject
]

{ #category : 'css classes' }
LuiCssClassesMap >> applicationArea [
	^ 'applicationArea'
]

{ #category : 'css classes' }
LuiCssClassesMap >> applicationRoot [
	^ 'applicationRoot'
]

{ #category : 'css classes' }
LuiCssClassesMap >> arrowLabel [
	^ 'arrow-label'
]

{ #category : 'css classes' }
LuiCssClassesMap >> brand [
	^ 'brand'
]

{ #category : 'css classes' }
LuiCssClassesMap >> buttonBar [
	^ 'buttonBar'
]

{ #category : 'as yet unclassified' }
LuiCssClassesMap >> createCssClassMethodFor: aSymbol [
	| sourceCode |
	sourceCode := '<1s>
	^ ''<1s>''' expandMacrosWith: aSymbol.
	(RBAddMethodChange
		compile: sourceCode
		in: self class
		classified: 'css classes') executeNotifying: [  ]
]

{ #category : 'as yet unclassified' }
LuiCssClassesMap >> cssClassFor: aSymbol [
	| cssClassName |
	cssClassName := self cssClassesMap at: aSymbol ifAbsent: [ nil ].
	cssClassName ifNotNil: [ ^ cssClassName ].

	(self respondsTo: aSymbol) ifFalse: [ self createCssClassMethodFor: aSymbol ].
	
	(self respondsTo: aSymbol) ifTrue: [ ^ self cssClassesMap at: aSymbol put: (self perform: aSymbol) ].
	
	^ aSymbol
]

{ #category : 'accessing' }
LuiCssClassesMap >> cssClassesMap [
	^ cssClassesMap
]

{ #category : 'accessing' }
LuiCssClassesMap >> cssClassesMap: anObject [
	cssClassesMap := anObject
]

{ #category : 'css classes' }
LuiCssClassesMap >> errorMessage [
	^ 'errorMessage'
]

{ #category : 'css classes' }
LuiCssClassesMap >> example [
	^ 'example'
]

{ #category : 'css classes' }
LuiCssClassesMap >> fieldInputWrapper [
	^ 'fieldInputWrapper'
]

{ #category : 'css classes' }
LuiCssClassesMap >> hideErrorMessage [
	^ 'hideErrorMessage'
]

{ #category : 'css classes' }
LuiCssClassesMap >> informationButton [
	^ 'informationButton'
]

{ #category : 'initialize' }
LuiCssClassesMap >> initialize [
	super initialize.
	self cssClassesMap: Dictionary new
]

{ #category : 'css classes' }
LuiCssClassesMap >> inputErrorMessage [
	^ 'inputErrorMessage'
]

{ #category : 'css classes' }
LuiCssClassesMap >> inputField [
	^ 'inputField'
]

{ #category : 'css classes' }
LuiCssClassesMap >> inputFieldError [
	^ 'inputFieldError'
]

{ #category : 'css classes' }
LuiCssClassesMap >> inputFieldLabel [
	^ 'inputFieldLabel'
]

{ #category : 'css classes' }
LuiCssClassesMap >> isVisible [
	^ 'isVisible'
]

{ #category : 'css classes' }
LuiCssClassesMap >> labelAndInputRow [
	^ 'labelAndInputRow'
]

{ #category : 'css class names' }
LuiCssClassesMap >> logo [
	^ 'logo'
]

{ #category : 'css classes' }
LuiCssClassesMap >> logoImage [
	^ 'logoImage'
]

{ #category : 'css classes' }
LuiCssClassesMap >> menu [
	^ 'menu'
]

{ #category : 'css classes' }
LuiCssClassesMap >> menuItemTextClass [
	^ 'menuItemTextClass'
]

{ #category : 'css classes' }
LuiCssClassesMap >> menuToggle [
	^ 'menu-toggle'
]

{ #category : 'css classes' }
LuiCssClassesMap >> menuToggleCheckbox [
	^ 'menu-toggle-checkbox'
]

{ #category : 'css classes' }
LuiCssClassesMap >> mobileMenuButton [
	^ 'mobile-menu-btn'
]

{ #category : 'css classes' }
LuiCssClassesMap >> navItem [
	^ 'nav-item'
]

{ #category : 'css classes' }
LuiCssClassesMap >> navLinks [
	^ 'nav-links'
]

{ #category : 'css classes' }
LuiCssClassesMap >> navbar [
	^ 'navbar'
]

{ #category : 'css classes' }
LuiCssClassesMap >> newToSeasMessageGroup [
	^ 'newToSeasMessageGroup'
]

{ #category : 'css classes' }
LuiCssClassesMap >> pageHeader [
	^ 'pageHeader'
]

{ #category : 'css classes' }
LuiCssClassesMap >> pageTitle [
	^ 'pageTitle'
]

{ #category : 'css classes' }
LuiCssClassesMap >> passwordWrapper [
	^ 'passwordWrapper'
]

{ #category : 'css classes' }
LuiCssClassesMap >> pushButton [
	^ 'pushButton'
]

{ #category : 'css classes' }
LuiCssClassesMap >> radioButtonAndLabel [
	^ 'radioButtonAndLabel'
]

{ #category : 'css classes' }
LuiCssClassesMap >> radioButtons [
	^ 'radioButtons'
]

{ #category : 'css classes' }
LuiCssClassesMap >> showErrorMessage [
	^ 'showErrorMessage'
]

{ #category : 'css classes' }
LuiCssClassesMap >> signInButton [
	^ 'signInButton'
]

{ #category : 'css classes' }
LuiCssClassesMap >> signInForm [
	^ 'signInForm'
]

{ #category : 'css classes' }
LuiCssClassesMap >> signInWrapper [
	^ 'signInWrapper'
]

{ #category : 'css classes' }
LuiCssClassesMap >> signinText [
	^ 'signinText'
]

{ #category : 'css classes' }
LuiCssClassesMap >> socailMediaLinks [
	^ 'socailMediaLinks'
]

{ #category : 'css classes' }
LuiCssClassesMap >> socialMedia [
	^ 'socialMedia'
]

{ #category : 'css classes' }
LuiCssClassesMap >> socialMediaLinks [
	^ 'sm-links'
]

{ #category : 'css classes' }
LuiCssClassesMap >> submenu [
	^ 'submenu'
]

{ #category : 'css classes' }
LuiCssClassesMap >> submenuItem [
	^ 'submenu-item'
]

{ #category : 'css classes' }
LuiCssClassesMap >> submenuRight [
	^ 'submenu-right'
]

{ #category : 'css classes' }
LuiCssClassesMap >> submenuToggle [
	^ 'submenu-toggle'
]

{ #category : 'css classes' }
LuiCssClassesMap >> togglePassword [
	^ 'togglePassword'
]

{ #category : 'css classes' }
LuiCssClassesMap >> tooltip [
	^ 'tooltip'
]

{ #category : 'css classes' }
LuiCssClassesMap >> topHeader [
	^ 'topHeader'
]

{ #category : 'css classes' }
LuiCssClassesMap >> twoColumnsBySixRows [
	^ 'twoColumnsBySixRows'
]

{ #category : 'css classes' }
LuiCssClassesMap >> verticalInputField [
	^ 'verticalInputField'
]

{ #category : 'css classes' }
LuiCssClassesMap >> verticalInputGroup [
	^ 'verticalInputGroup'
]

{ #category : 'css classes' }
LuiCssClassesMap >> verticalInputLabel [
	^ 'verticalInputLabel'
]

{ #category : 'css classes' }
LuiCssClassesMap >> visibilityOff [
	^ 'visibilityOff'
]

{ #category : 'css classes' }
LuiCssClassesMap >> visibilityOn [
	^ 'visibilityOn'
]
