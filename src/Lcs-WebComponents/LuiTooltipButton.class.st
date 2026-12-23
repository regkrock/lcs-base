Class {
	#name : 'LuiTooltipButton',
	#superclass : 'LuiButton',
	#category : 'Lcs-WebComponents-Core',
	#package : 'Lcs-WebComponents',
	#tag : 'Core'
}

{ #category : 'defaults' }
LuiTooltipButton >> defaultCssClasses [
	^ OrderedCollection with: LuiCssClassesMap / #informationButton
]

{ #category : 'initialize' }
LuiTooltipButton >> initialize [
	super initialize.
	self
		componentName: 'tooltipButton';
		ariaLabel: 'More information';
		text: 'i'
]
