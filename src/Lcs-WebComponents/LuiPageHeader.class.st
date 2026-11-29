Class {
	#name : 'LuiPageHeader',
	#superclass : 'LuiComponent',
	#instVars : [
		'level'
	],
	#category : 'Lcs-WebComponents-Core',
	#package : 'Lcs-WebComponents',
	#tag : 'Core'
}

{ #category : 'defaults' }
LuiPageHeader >> addNavigationMenuBuiltFrom: aNavigationMenuDefinition [
	| component |
	component := LuiNavigationMenu new.
	self addComponent: component.
	component addNavigationMenuBuiltFrom: (LuiNavigationMenuDefinitionExamples new navigationMenuWithThreeMenuItemDefinitions).
	^ component
]

{ #category : 'defaults' }
LuiPageHeader >> beStandardPageHeader [
	self organizationLogoComponent.
	self pageTitleComponent.
	self signInButtonBar.
]

{ #category : 'defaults' }
LuiPageHeader >> defaultCssClasses [
	^ OrderedCollection with: LuiCssClassesMap / #pageHeader
]

{ #category : 'inititalize' }
LuiPageHeader >> initialize [
	super initialize.
	self componentName: 'pageHeader'
]

{ #category : 'components - querying' }
LuiPageHeader >> navigationBar [
	^ self componentNamed: 'navbar'
]

{ #category : 'defaults' }
LuiPageHeader >> organizationLogoComponent [
	^ self
		componentNamed: self organizationLogoComponentName
		ifNil: [ self addComponent: (LuiObsoleteButton named: self organizationLogoComponentName) ]
]

{ #category : 'defaults' }
LuiPageHeader >> organizationLogoComponentName [
	^ 'organizationLogo'
]

{ #category : 'components - querying' }
LuiPageHeader >> pageHeader [
	^ self
]

{ #category : 'updating' }
LuiPageHeader >> pageTitle: aString [
	self pageTitleComponent text: aString
]

{ #category : 'defaults' }
LuiPageHeader >> pageTitleComponent [
	^ self
		componentNamed: self pageTitleComponentName
		ifNil: [ self addComponent: (LuiPageTitle named: self pageTitleComponentName) ]
]

{ #category : 'defaults' }
LuiPageHeader >> pageTitleComponentName [
	^ 'pageTitle'
]

{ #category : 'rendering' }
LuiPageHeader >> renderComponentOn: html [
	html header
		addCommonAttributes: self;
		with: [ self renderDetailsOn: html ]
]

{ #category : 'defaults' }
LuiPageHeader >> signInButtonBar [
	^ self
		componentNamed: self signInButtonBarComponentName
		ifNil: [ self addComponent: (LuiButtonBar named: self signInButtonBarComponentName) ]
]

{ #category : 'defaults' }
LuiPageHeader >> signInButtonBarComponentName [
	^ 'signInButtonBar'
]
