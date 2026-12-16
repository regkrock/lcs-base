Class {
	#name : 'LuiDateInputWithSlotFunctionalExample',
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
LuiDateInputWithSlotFunctionalExample class >> initialize [
	self registerApplication: 'dateInputWithSlotFunctionalExample'
]

{ #category : 'as yet unclassified' }
LuiDateInputWithSlotFunctionalExample >> applyButtonAction [
	Transcript cr; show: '----> Save button pushed. BirthDate=' , birthDate asString ; cr.
]

{ #category : 'as yet unclassified' }
LuiDateInputWithSlotFunctionalExample >> buildComponents [
	self model ifNil: [ model := LcsUserRegistrationProcess new ].
	self addComponent: ((LuiForm named: 'mainForm')
								styleString: 'width: 500px;';
								yourself).
	self mainForm
		addComponent: ((LuiLabelWithInputComponent onSlotNamed: 'dateOfBirth' model: self model)
				beVerticalDisplay;
				yourself).
	self mainForm
		addComponent: (LuiSaveButton new
				callback: [ self model saveChanges ];
				yourself)
]

{ #category : 'as yet unclassified' }
LuiDateInputWithSlotFunctionalExample >> initialize [
	LcsApplicationEnvironment ensureCurrentSystemIsDemoSystem.
	super initialize.
	self model: LcsUserRegistrationProcess new.
	self buildComponents
]

{ #category : 'as yet unclassified' }
LuiDateInputWithSlotFunctionalExample >> jsCheckValidityOf: inputId [ 
	"Transcript cr show: 'Build check validity call on widget - ' , inputId asString; cr."
	^ JSStream on: 'document.getElementById(', inputId printString, ').checkValidity()'
]

{ #category : 'as yet unclassified' }
LuiDateInputWithSlotFunctionalExample >> maxAllowedDate [
	^ Date today
]

{ #category : 'as yet unclassified' }
LuiDateInputWithSlotFunctionalExample >> maxAllowedDateIsoString [
	^ self maxAllowedDate yyyymmdd
]

{ #category : 'as yet unclassified' }
LuiDateInputWithSlotFunctionalExample >> minAllowedDate [
	| today |
	today := Date today.
	^ Date year: today year - 120 month: today monthIndex day: today dayOfMonth
]

{ #category : 'as yet unclassified' }
LuiDateInputWithSlotFunctionalExample >> minAllowedDateIsoString [
	^ self minAllowedDate yyyymmdd
]

{ #category : 'accessing' }
LuiDateInputWithSlotFunctionalExample >> model [
	^ model
]

{ #category : 'accessing' }
LuiDateInputWithSlotFunctionalExample >> model: anObject [
	model := anObject
]

{ #category : 'as yet unclassified' }
LuiDateInputWithSlotFunctionalExample >> preventSubmitAndShowError: errorId [
	Transcript cr show: '	Build client side error message'; cr.
	^ JSStream on: '
		event.preventDefault();
		alert("Build client side error message and display it");
		document.getElementById(', errorId printString, ').textContent =
			"Please enter a date between ', self minAllowedDateIsoString , ' and ', self maxAllowedDateIsoString , '.";'
]

{ #category : 'as yet unclassified' }
LuiDateInputWithSlotFunctionalExample >> submitForm [
	Transcript cr; show: '----> Save button pushed. BirthDate=' , birthDate asString ; cr.
]

{ #category : 'updating' }
LuiDateInputWithSlotFunctionalExample >> updateFilesInRoot: anHtmlRoot [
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
