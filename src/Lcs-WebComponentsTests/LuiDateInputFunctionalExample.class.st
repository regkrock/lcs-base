Class {
	#name : 'LuiDateInputFunctionalExample',
	#superclass : 'LuiApplicationRoot',
	#instVars : [
		'birthDate',
		'errorMessage',
		'model',
		'inputId',
		'errorId'
	],
	#category : 'Lcs-WebComponentsTests-Functional',
	#package : 'Lcs-WebComponentsTests',
	#tag : 'Functional'
}

{ #category : 'as yet unclassified' }
LuiDateInputFunctionalExample class >> initialize [
	self registerApplication: 'dateInputFunctionalExample'
]

{ #category : 'as yet unclassified' }
LuiDateInputFunctionalExample >> birthDateValue [
	^ birthDate ifNotNil: [ birthDate yyyymmdd ] ifNil: [ '' ]
]

{ #category : 'as yet unclassified' }
LuiDateInputFunctionalExample >> jsCheckValidityOf: inputId [ 
	Transcript cr show: '	Build check validity call on widget - ' , inputId asString; cr.
	^ JSStream on: 'document.getElementById(', inputId printString, ').checkValidity()'
]

{ #category : 'as yet unclassified' }
LuiDateInputFunctionalExample >> maxAllowedDate [
	^ Date today
]

{ #category : 'as yet unclassified' }
LuiDateInputFunctionalExample >> maxAllowedDateIsoString [
	^ self maxAllowedDate yyyymmdd
]

{ #category : 'as yet unclassified' }
LuiDateInputFunctionalExample >> minAllowedDate [
	| today |
	today := Date today.
	^ Date year: today year - 120 month: today monthIndex day: today dayOfMonth
]

{ #category : 'as yet unclassified' }
LuiDateInputFunctionalExample >> minAllowedDateIsoString [
	^ self minAllowedDate yyyymmdd
]

{ #category : 'as yet unclassified' }
LuiDateInputFunctionalExample >> preventSubmitAndShowError: errorId [
	Transcript cr show: '	Build client side error message'; cr.
	^ JSStream on: '
		event.preventDefault();
		alert("Build client side error message and display it");
		document.getElementById(', errorId printString, ').textContent =
			"Please enter a date between ', self minAllowedDateIsoString , ' and ', self maxAllowedDateIsoString , '.";'
]

{ #category : 'as yet unclassified' }
LuiDateInputFunctionalExample >> processBirthDateString: aString [
	| parsedDate |
	Transcript cr; show: '**** On Blur callback block - process birth date - ' , aString asString; cr.
	aString isEmptyOrNil ifTrue: [ ^ self ].
	parsedDate := [ Date readFrom: aString pattern: 'y-m-d' ] on: Error do: [ errorMessage := 'READ ERROR'. ^ self ].

	(parsedDate between: self minAllowedDate and: self maxAllowedDate)
		ifTrue: [
			Transcript cr; show: '	Server side - clear error message'; cr.
			birthDate := parsedDate.
			errorMessage := nil]
		ifFalse: [
			errorMessage := 'Birth date must be within the last 120 years.' .
			Transcript cr; show: '	Server side - ' , errorMessage; cr.]
]

{ #category : 'as yet unclassified' }
LuiDateInputFunctionalExample >> renderContentOn: html [
	inputId := html nextId.
	errorId := html nextId.
	html
		form: [ 
			Transcript cr; show: '** Render date label '; cr.
			html label
				for: inputId;
				with: 'Date of Birth: '.
			Transcript cr; show: '** Render date field ' , inputId asString; cr.
			html dateInput5
				id: inputId;
				min: self minAllowedDateIsoString;
				max: self maxAllowedDateIsoString;
				required;
				value: self birthDateValue;
				onChange: (self renderOnChangeOn: html);
				onInvalid: (self preventSubmitAndShowError: errorId).
			Transcript cr; show: '** Render error div '; cr.
			html div
				id: errorId;
				style: 'color: red; font-size: 0.9em;';
				with: (errorMessage ifNil: [ '' ]).
			html break; break; break.
			Transcript cr; show: '** Render save button '; cr.
			html submitButton
				callback: [ self submitForm ];
				with: 'Save' ]
]

{ #category : 'as yet unclassified' }
LuiDateInputFunctionalExample >> renderOnChangeOn: html [
	^ html jQuery ajax
		script: [ :s | 
			Transcript cr
				show: '	On Blur block - build client clear error message';
				cr.
			s << (s jQuery id: errorId) html: '' ];
		callback: [ :val | self processBirthDateString: val ]
			value: (html jQuery id: inputId) value;
		condition: (self jsCheckValidityOf: inputId)
]

{ #category : 'as yet unclassified' }
LuiDateInputFunctionalExample >> submitForm [
	Transcript cr; show: '----> Save button pushed. BirthDate=' , birthDate asString ; cr.
]
