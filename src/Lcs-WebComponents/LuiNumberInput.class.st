Class {
	#name : 'LuiNumberInput',
	#superclass : 'LuiClosedRangeInputComponent',
	#category : 'Lcs-WebComponents-Widgets',
	#package : 'Lcs-WebComponents',
	#tag : 'Widgets'
}

{ #category : 'gt views' }
LuiNumberInput >> gtViewBaseTagName [
	^ super gtViewBaseTagName , ' type=''number'''
]

{ #category : 'initialize' }
LuiNumberInput >> initialize [
	super initialize.
	self codec: LuiNumberCodec new.
	self onInvalid: (LuiJSCheckValidityFunction newOn: self).
	self onChange: (LuiJSPasswordOnChangeFunction newOn: self).
	self outsideOfRangeErrorMessage: 'The entered value is not in the range of <1s> to <2s>'.
	self lessThanMinimumErrorMessage: 'The entered value is less than <1s>'.
	self greaterThanMaximumErrorMessage: 'The entered value is greater than <1s>'
]

{ #category : 'initialize' }
LuiNumberInput >> initializeOnSlot: aSlotDefinition model: aModel componentName: aString [
	super initializeOnSlot: aSlotDefinition model: aModel componentName: aString.
	self attributes isDisabled ifFalse: [
		self 
			step: aSlotDefinition stepValue;
			min: aSlotDefinition minimum;
			max: aSlotDefinition maximum]
]

{ #category : 'rendering' }
LuiNumberInput >> renderComponentOn: html [
	html numberInput
		addCommonAttributes: self;
		value: self displayValue
]
