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
		script: [ :s | s << (self clearAndHideErrorMessage: s) ];
		callback: [ :value | self handleCallbackValue: value ]
			value: (html jQuery id: self componentId) value;
		lcsOnSuccess: (self renderDependentComponentsOn: html);
		lcsCondition: self checkValidityFunction
]

{ #category : 'initialize' }
LuiDateInput >> initialize [
	super initialize.
	self codec: LuiDateCodec new.
	self componentDecorations 
		addMessageNamed: 'outsideOfRangeErrorMessage' text: 'Please enter a date between <1s> and <2s>.';
		addMessageNamed: 'lessThanMinimumErrorMessage' text: 'Please enter a date on or before <1s>.';
		addMessageNamed: 'greaterThanMaximumErrorMessage' text: 'Please enter a date on or after <1s>.'
]

{ #category : 'initialize' }
LuiDateInput >> initializeOnSlot: aSlotDefinition model: aModel componentName: aString [
	super
		initializeOnSlot: aSlotDefinition
		model: aModel
		componentName: aString.
	self
		step: aSlotDefinition stepValue;
		min: aSlotDefinition minimum;
		max: aSlotDefinition maximum
]

{ #category : 'rendering' }
LuiDateInput >> renderComponentOn: html [
	html dateInput5
		addCommonAttributes: self;
		lcsOnBlur: (self handleCallbackAndRenderDependents: html);
		lcsOnInvalid: self preventDefaultAndShowError;
		value: self displayValue
]
