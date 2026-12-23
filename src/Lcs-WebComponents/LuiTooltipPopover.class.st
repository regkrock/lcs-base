Class {
	#name : 'LuiTooltipPopover',
	#superclass : 'LuiDiv',
	#category : 'Lcs-WebComponents-Core',
	#package : 'Lcs-WebComponents',
	#tag : 'Core'
}

{ #category : 'defaults' }
LuiTooltipPopover >> defaultCssClasses [
	^ OrderedCollection with: LuiCssClassesMap / #tooltip
]

{ #category : 'initialize' }
LuiTooltipPopover >> initialize [
	super initialize.
	self
		componentName: 'popover';
		role: 'tooltip';
		popover: 'auto';
		text: '...needs to be defined...'
]
