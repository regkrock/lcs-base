Class {
	#name : 'LuiStringInputWithSlotFunctionalExample',
	#superclass : 'LuiApplicationRoot',
	#instVars : [
		'birthDate',
		'errorMessage',
		'model'
	],
	#category : 'Lcs-WebComponentsTests-Functional',
	#package : 'Lcs-WebComponentsTests',
	#tag : 'Functional'
}

{ #category : 'as yet unclassified' }
LuiStringInputWithSlotFunctionalExample class >> initialize [
	self registerApplication: 'stringInputWithSlotFunctionalExample'
]

{ #category : 'as yet unclassified' }
LuiStringInputWithSlotFunctionalExample >> applyButtonAction [
	Transcript cr; show: '----> Save button pushed. BirthDate=' , birthDate asString ; cr.
]

{ #category : 'as yet unclassified' }
LuiStringInputWithSlotFunctionalExample >> buildComponents [
	self model ifNil: [ model := LcsUserRegistrationProcess new ].
	self addComponent: ((LuiForm named: 'mainForm')
								styleString: 'width: 500px;';
								yourself).
	self mainForm
		addComponent: ((LuiLabelWithInputComponent onSlotNamed: 'familyName' model: self model)
				beVerticalDisplay;
				yourself).
	self mainForm
		addComponent: (LuiSaveButton new
				callback: [ self model saveChanges ];
				yourself).
	(self mainForm componentNamed: 'familyNameLabelAndInput/familyName') attributes 
		minLength: 3;
		maxLength: 10.
]

{ #category : 'as yet unclassified' }
LuiStringInputWithSlotFunctionalExample >> initialize [
	LcsApplicationEnvironment ensureCurrentSystemIsDemoSystem.
	super initialize.
	self model: LcsUserRegistrationProcess new.
	self buildComponents
]

{ #category : 'accessing' }
LuiStringInputWithSlotFunctionalExample >> model [
	^ model
]

{ #category : 'accessing' }
LuiStringInputWithSlotFunctionalExample >> model: anObject [
	model := anObject
]

{ #category : 'as yet unclassified' }
LuiStringInputWithSlotFunctionalExample >> submitForm [
	Transcript cr; show: '----> Save button pushed. BirthDate=' , birthDate asString ; cr.
]

{ #category : 'updating' }
LuiStringInputWithSlotFunctionalExample >> updateFilesInRoot: anHtmlRoot [
	| fileClass |
	fileClass := LcsPrototypeFileLibrary.
	super updateFilesInRoot: anHtmlRoot.
	anHtmlRoot stylesheet url: fileClass / #resetCss.
	LcsBaseFileLibrary addAllFilesIn: (FileSystem disk / 'Users/regkrock/SEAS/files').
	anHtmlRoot stylesheet url: fileClass / #mainCss.
	"anHtmlRoot stylesheet url: fileClass / #navigationMenuCss.
	anHtmlRoot stylesheet url: fileClass / #socialMediaCss."
	anHtmlRoot link beShortcutIcon url: fileClass / #faviconPng
]
