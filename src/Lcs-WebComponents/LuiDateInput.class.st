Class {
	#name : 'LuiDateInput',
	#superclass : 'LuiClosedRangeInputComponent',
	#instVars : [
		'date'
	],
	#category : 'Lcs-WebComponents-Widgets',
	#package : 'Lcs-WebComponents',
	#tag : 'Widgets'
}

{ #category : 'rendering' }
LuiDateInput >> checkValidityFunction [
	^ JSStream on: 'document.getElementById(' , self componentId , ').checkValidity()'
]

{ #category : 'rendering' }
LuiDateInput >> clearAndHideErrorMessage: aJSScript [
	^ (aJSScript jQuery id: self errorMessageId)
		html: '';
		removeClass: LuiCssClassesMap / #showErrorMessage;
		addClass: LuiCssClassesMap / #hideErrorMessage
]

{ #category : 'converting' }
LuiDateInput >> contentsAsString [
	^ self codec encode: self valueAccessor contents
]

{ #category : 'gt views' }
LuiDateInput >> gtViewBaseTagName [
	^ super gtViewBaseTagName , ' type=''date'''
]

{ #category : 'rendering' }
LuiDateInput >> handleCallbackAndRenderDependents: html [
	^ html jQuery ajax
		script: [ :s | s << self clearAndHideErrorMessage: s ];
		callback: [ :value | self handleCallbackValue: value ]
			value: (html jQuery id: self componentId) value;
		lcsOnSuccess: (self renderDependentComponentsOn: html);
		lcsCondition: self checkValidityFunction
]

{ #category : 'initialize' }
LuiDateInput >> initialize [
	super initialize.
	self codec: LuiDateCodec new.
]

{ #category : 'initialize' }
LuiDateInput >> initializeOnSlot: aSlotDefinition model: aModel componentName: aString [
	super
		initializeOnSlot: aSlotDefinition
		model: aModel
		componentName: aString.
	self
		step: aSlotDefinition stepValue;
		min: (aSlotDefinition minimum ifNotNil: [ :minDate | minDate yyyymmdd ]);
		max: (aSlotDefinition maximum ifNotNil: [ :maxDate | maxDate yyyymmdd ])
]

{ #category : 'rendering' }
LuiDateInput >> preventSubmitAndShowError [
	self errorMessageIdSelector ifNil: [ ^ nil ].
	^ JSStream
		on: (
'event.preventDefault();$("<1s>").text("<2s>").removeClass("<3s>").addClass("<4s>");'
			expandMacrosWith: self errorMessageIdSelector
			with: self rangeErrorMessage
			with: LuiCssClassesMap /#hideErrorMessage
			with: LuiCssClassesMap /#showErrorMessage)
]

{ #category : 'rendering' }
LuiDateInput >> rangeErrorMessage [
	^ 'Please enter a date between <1s> and <2s>.'
		expandMacrosWith: self slotDefinition minimum yyyymmdd
		with: self slotDefinition maximum yyyymmdd
]

{ #category : 'rendering' }
LuiDateInput >> renderComponentOn: html [
	html dateInput5
		addCommonAttributes: self;
		lcsOnBlur: (self handleCallbackAndRenderDependents: html);
		lcsOnInvalid: self preventSubmitAndShowError;
		value: self displayValue
]

{ #category : 'rendering' }
LuiDateInput >> slotDefinition [
	^ self valueAccessor slotDefinition
]
