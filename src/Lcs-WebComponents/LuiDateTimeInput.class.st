Class {
	#name : 'LuiDateTimeInput',
	#superclass : 'LuiClosedRangeInputComponent',
	#instVars : [
		'date'
	],
	#category : 'Lcs-WebComponents-Widgets',
	#package : 'Lcs-WebComponents',
	#tag : 'Widgets'
}

{ #category : 'converting' }
LuiDateTimeInput >> contentsAsString [
	^ self codec encode:  self valueAccessor contents
]

{ #category : 'gt views' }
LuiDateTimeInput >> gtViewBaseTagName [
	^ super gtViewBaseTagName , ' type=''datetime'''
]

{ #category : 'initialize' }
LuiDateTimeInput >> initialize [
	super initialize.
	self codec: LuiDateAndTimeCodec new.
]

{ #category : 'initialize' }
LuiDateTimeInput >> initializeOnSlot: aSlotDefinition model: aModel componentName: aString [
	super
		initializeOnSlot: aSlotDefinition
		model: aModel
		componentName: aString.
	aSlotDefinition isVirtualSlot ifTrue: [ ^ self ].
	self
		step: aSlotDefinition stepValue;
		min: (aSlotDefinition minimum ifNotNil: [ :minDateAndTime | minDateAndTime asString ]);
		max: (aSlotDefinition maximum ifNotNil: [ :maxDateAmdTime | maxDateAmdTime asString ])
]

{ #category : 'rendering' }
LuiDateTimeInput >> renderComponentOn: html [
	html dateTimeInput
		addCommonAttributes: self;
		onChange: (self handleCallbackAndRenderDependents: html);
		value: self contentsAsString
]
