Class {
	#name : 'LuiLabelWithInputComponent',
	#superclass : 'LuiModelWidget',
	#instVars : [
		'slotName',
		'labelComponentName',
		'inputComponentName',
		'componentNamePrefix',
		'modelWidgetComponentClass'
	],
	#category : 'Lcs-WebComponents-Widgets',
	#package : 'Lcs-WebComponents',
	#tag : 'Widgets'
}

{ #category : 'instance creation' }
LuiLabelWithInputComponent class >> onSlot: aSlotDefinition [
	^ self onSlot: aSlotDefinition model: nil
]

{ #category : 'instance creation' }
LuiLabelWithInputComponent class >> onSlot: aSlotDefinition model: aModel [
	^ super new
		initializeOnSlot: aSlotDefinition model: aModel;
		yourself
]

{ #category : 'instance creation' }
LuiLabelWithInputComponent class >> onSlot: aSlotDefinition model: aModel widgetClass: aWidgetClass [
	^ super new
		initializeOnSlot: aSlotDefinition
			model: aModel
			widgetClass: aWidgetClass;
		yourself
]

{ #category : 'instance creation' }
LuiLabelWithInputComponent class >> onSlot: aSlotDefinition model: aModel widgetClass: aWidgetClass inputComponentName: aString [
	^ super new
		initializeOnSlot: aSlotDefinition
			model: aModel
			widgetClass: aWidgetClass
			inputComponentName: aString;
		yourself
]

{ #category : 'instance creation' }
LuiLabelWithInputComponent class >> onSlotNamed: aName model: aModel [
	^ super new
		initializeOnSlotName: aName model: aModel;
		yourself
]

{ #category : 'instance creation' }
LuiLabelWithInputComponent class >> onSlotNamed: aName model: aModel widgetClass: aWidgetClass [
	^ super new
		initializeOnSlotName: aName
			model: aModel
			widgetClass: aWidgetClass;
		yourself
]

{ #category : 'instance creation' }
LuiLabelWithInputComponent class >> onSlotNamed: aName model: aModel widgetClass: aWidgetClass inputComponentName: aString [
	^ super new
		initializeOnSlotName: aName
			model: aModel
			widgetClass: aWidgetClass
			inputComponentName: aString;
		yourself
]

{ #category : 'components - adding' }
LuiLabelWithInputComponent >> addEmptyLabel [
	self addComponent: (LuiLabel named: self labelComponentName)
]

{ #category : 'components - adding' }
LuiLabelWithInputComponent >> addEmptyLabelAndCompoundInputComponents [
	self addEmptyLabel.
	self addComponent: self newInputComponent
]

{ #category : 'components - adding' }
LuiLabelWithInputComponent >> addLabelAndInputComponents [
	self addComponent: self newLabelComponent.
	self addComponent: self newInputComponent.
	self addComponent: self newErrorMessageComponent
]

{ #category : 'attributes - commands' }
LuiLabelWithInputComponent >> autocomplete: aString [
	self inputComponent autocomplete:  aString
]

{ #category : 'attributes - commands' }
LuiLabelWithInputComponent >> beCurrentPasswordAutocomplete [
	self inputComponent beCurrentPasswordAutocomplete
]

{ #category : 'attributes - commands' }
LuiLabelWithInputComponent >> beNewPasswordAutocomplete [
	self inputComponent beNewPasswordAutocomplete

]

{ #category : 'css classes' }
LuiLabelWithInputComponent >> beVerticalDisplay [
	self addCssClass: LuiCssClassesMap / #verticalInputGroup.
	self labelComponent beVerticalDisplay.
	self inputComponent beVerticalDisplay 
]

{ #category : 'private' }
LuiLabelWithInputComponent >> componentNameInputName [
	^ self componentName , 'Input'
]

{ #category : 'private' }
LuiLabelWithInputComponent >> componentNameLabelName [
	^ self componentName , 'Label'
]

{ #category : 'accessing' }
LuiLabelWithInputComponent >> componentNamePrefix [
	^ componentNamePrefix
]

{ #category : 'accessing' }
LuiLabelWithInputComponent >> componentNamePrefix: anObject [
	componentNamePrefix := anObject
]

{ #category : 'components - updating' }
LuiLabelWithInputComponent >> connectComponentsById [
	self labelComponent for: self inputComponent componentId.
	super connectComponentsById
]

{ #category : 'defualtos' }
LuiLabelWithInputComponent >> defaultCssClasses [
	^ OrderedCollection with: LuiCssClassesMap / #labelAndInputRow
]

{ #category : 'components' }
LuiLabelWithInputComponent >> errorMessageComponent [
	^ self componentNamed: self errorMessageComponentName
]

{ #category : 'components' }
LuiLabelWithInputComponent >> errorMessageComponentName [
	^ 'errorMessage'
]

{ #category : 'testing' }
LuiLabelWithInputComponent >> hasInputComponent [
	^ (self firstComponentNamed: self inputComponentName) notNil
]

{ #category : 'testing' }
LuiLabelWithInputComponent >> hasLabelComponent [
	^ (self componentNamed: self labelComponentName) notNil
]

{ #category : 'components - updating' }
LuiLabelWithInputComponent >> hideError [
	self errorMessageComponent hideError
]

{ #category : 'initialize' }
LuiLabelWithInputComponent >> initializeOnSlot: aSlotDefinition model: aModel [
	self
		initializeOnSlot: aSlotDefinition
		model: aModel
		widgetClass: (aSlotDefinition defaultInputComponentClassFor: aModel)
]

{ #category : 'initialize' }
LuiLabelWithInputComponent >> initializeOnSlot: aSlotDefinition model: aModel componentName: aString [
	self
		_initializeOnSlot: aSlotDefinition
		model: aModel
		componentName: aString.
]

{ #category : 'initialize' }
LuiLabelWithInputComponent >> initializeOnSlot: aSlotDefinition model: aModel widgetClass: aWidgetClass [
	self
		initializeOnSlot: aSlotDefinition
		model: aModel
		widgetClass: aWidgetClass
		inputComponentName: aSlotDefinition slotName
]

{ #category : 'initialize' }
LuiLabelWithInputComponent >> initializeOnSlot: aSlotDefinition model: aModel widgetClass: aWidgetClass inputComponentName: aString [
	self slotName: aSlotDefinition slotName.
	self inputComponentName: aString.
	self componentName: self inputComponentName , 'LabelAndInput'.
	self labelComponentName: self inputComponentName , 'Label'.
	self modelWidgetComponentClass: aWidgetClass.
	aSlotDefinition hasTooltip ifTrue: [ self tooltip: aSlotDefinition tooltip ].

	self _initializeOnSlot: aSlotDefinition model: aModel componentName: self componentName.

	({LuiCheckboxAndLabel. LuiCheckboxAndLabel} includes: self modelWidgetComponentClass)
		ifTrue: [ self addEmptyLabelAndCompoundInputComponents ]
		ifFalse: [ self addLabelAndInputComponents ].
	self connectComponentsById.
]

{ #category : 'initialize' }
LuiLabelWithInputComponent >> initializeOnSlotName: aSlotName model: aModel [
	self
		initializeOnSlot: (aModel slotDefinitionNamed: aSlotName)
		model: aModel
]

{ #category : 'initialize' }
LuiLabelWithInputComponent >> initializeOnSlotName: aSlotName model: aModel widgetClass: aWidgetClass [ 
	self
		initializeOnSlot: (aModel slotDefinitionNamed: aSlotName)
		model: aModel
		widgetClass: aWidgetClass
		inputComponentName: aSlotName
]

{ #category : 'initializae' }
LuiLabelWithInputComponent >> initializeOnSlotName: aSlotName model: aModel widgetClass: aWidgetClass inputComponentName: aString [
	self
		initializeOnSlot: (aModel slotDefinitionNamed: aSlotName)
		model: aModel
		widgetClass: aWidgetClass
		inputComponentName: aString
]

{ #category : 'components' }
LuiLabelWithInputComponent >> inputComponent [
	^ self firstComponentNamed: self inputComponentName
				
]

{ #category : 'accessing' }
LuiLabelWithInputComponent >> inputComponentName [
	^ inputComponentName
]

{ #category : 'accessing' }
LuiLabelWithInputComponent >> inputComponentName: anObject [
	inputComponentName := anObject
]

{ #category : 'components' }
LuiLabelWithInputComponent >> labelComponent [
	^ self componentNamed: self labelComponentName
]

{ #category : 'accessing' }
LuiLabelWithInputComponent >> labelComponentName [
	^ labelComponentName
]

{ #category : 'accessing' }
LuiLabelWithInputComponent >> labelComponentName: anObject [
	labelComponentName := anObject
]

{ #category : 'accessing' }
LuiLabelWithInputComponent >> modelWidgetComponentClass [
	^ modelWidgetComponentClass
]

{ #category : 'accessing' }
LuiLabelWithInputComponent >> modelWidgetComponentClass: anObject [
	modelWidgetComponentClass := anObject
]

{ #category : 'components' }
LuiLabelWithInputComponent >> newErrorMessageComponent [
	^ LuiInputErrorMessage named: self errorMessageComponentName
]

{ #category : 'components' }
LuiLabelWithInputComponent >> newInputComponent [
	| wrapper |
	wrapper := LuiFormInputWrapper
				onSlot: self slotDefinition
				model: self model
				componentName: self inputComponentName.
	wrapper addComponent: (
		self modelWidgetComponentClass
			onSlot: self slotDefinition
			model: self model
			componentName: self inputComponentName).
	self hasTooltipDecoration ifTrue: [
		wrapper 
			addComponent: LuiTooltipButton new;
			addComponent: (
				LuiTooltipPopover new
					text: self tooltip;
					yourself) ].
	^ wrapper
]

{ #category : 'components' }
LuiLabelWithInputComponent >> newLabelComponent [
	^ (LuiLabel
		onSlot: self slotDefinition
		model: self model
		componentName: self labelComponentName)
		addCssClass: LuiCssClassesMap / #inputFieldLabel;
		yourself
]

{ #category : 'components - updating' }
LuiLabelWithInputComponent >> showError: aSignal [
	self errorMessageComponent showError: aSignal
]

{ #category : 'accessing' }
LuiLabelWithInputComponent >> slotDefinition [
	^ self valueAccessor slotDefinition
]

{ #category : 'accessing' }
LuiLabelWithInputComponent >> slotName [
	^ slotName
]

{ #category : 'accessing' }
LuiLabelWithInputComponent >> slotName: anObject [
	slotName := anObject
]

{ #category : 'private' }
LuiLabelWithInputComponent >> slotNameLabel [
	^ self slotName , 'Label'
]
