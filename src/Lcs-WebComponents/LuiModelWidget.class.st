Class {
	#name : 'LuiModelWidget',
	#superclass : 'LuiComponent',
	#instVars : [
		'valueAccessor'
	],
	#category : 'Lcs-WebComponents-Widgets',
	#package : 'Lcs-WebComponents',
	#tag : 'Widgets'
}

{ #category : 'testing' }
LuiModelWidget class >> isAbstract [ 
	^ self == LuiModelWidget
]

{ #category : 'instance creation' }
LuiModelWidget class >> named: aComponentName model: aModel [
	^ self new
		initializeNamed: aComponentName model: aModel;
		yourself
]

{ #category : 'instance creation' }
LuiModelWidget class >> named: aComponentName selector: aGetter model: aModel [
	^ self new
		initializeNamed: aComponentName selector: aGetter model: aModel;
		yourself
]

{ #category : 'instance creation' }
LuiModelWidget class >> onSlot: aSlotDefinition [
	^ self onSlot: aSlotDefinition model: nil
]

{ #category : 'instance creation' }
LuiModelWidget class >> onSlot: aSlotDefinition model: aModel [
	^ self
		onSlot: aSlotDefinition
		model: aModel
		componentName: aSlotDefinition slotName
]

{ #category : 'instance creation' }
LuiModelWidget class >> onSlot: aSlotDefinition model: aModel componentName: aString [
	^ self new
		initializeOnSlot: aSlotDefinition model: aModel componentName: aString;
		yourself
]

{ #category : 'instance creation' }
LuiModelWidget class >> onSlotNamed: aSlotName model: aModel [
	^ self onSlot: (aModel slotDefinitionNamed: aSlotName) model: aModel
]

{ #category : 'instance creation' }
LuiModelWidget class >> onSlotNamed: aSlotName model: aModel componentName: aString [
	^ self
		onSlot: (aModel slotDefinitionNamed: aSlotName)
		model: aModel
		componentName: aString
]

{ #category : 'instance creation' }
LuiModelWidget >> _initializeOnSlot: aSlotDefinition model: aModel componentName: aString [
	self
		valueAccessor: (LuiSlotAccessor
				newOn: self
				slotDefinition: aSlotDefinition
				model: aModel).
	self componentName: aString.
	aSlotDefinition isVirtualSlot ifTrue: [ self beDisabled ]
]

{ #category : 'component   decorations' }
LuiModelWidget >> addDependentComponent: aLuiComponent [
	self componentDecorations addDependentComponent: aLuiComponent
]

{ #category : 'rendering' }
LuiModelWidget >> addRenderingOfComponent: aComponent to: aScript [ 
	aScript << (aScript jQuery id: aComponent parentComponentId) load html: [ :ajaxHtml | aComponent parentComponent renderDetailsOn: ajaxHtml ]
]

{ #category : 'commands' }
LuiModelWidget >> beDisabled [
	self attributes beDisabled
]

{ #category : 'instance creation' }
LuiModelWidget >> beEnabled [
	self attributes beEnabled
]

{ #category : 'initialize' }
LuiModelWidget >> beNotRerendered [
	self removeDependentComponent: self
]

{ #category : 'commands' }
LuiModelWidget >> beOptional [
	self attributes beOptional
]

{ #category : 'commands' }
LuiModelWidget >> beReadOnly [
	self attributes beReadOnly
]

{ #category : 'commands' }
LuiModelWidget >> beRequired [
	self attributes beRequired
]

{ #category : 'initialize' }
LuiModelWidget >> beRerendered [
	self addDependentComponent: self
]

{ #category : 'attributes - accessing' }
LuiModelWidget >> callback [
	^ self attributes callback
]

{ #category : 'attributes - accessing' }
LuiModelWidget >> callback: aBlock [
	self attributes callback: aBlock 
]

{ #category : 'rendering' }
LuiModelWidget >> checkValidityFunction [
	^ JSStream on: 'document.getElementById(' , (self componentId ifNil: [ 'nil' ]) , ').checkValidity()'
]

{ #category : 'rendering' }
LuiModelWidget >> clearAndHideErrorMessage: aJSScript [
	^ (aJSScript jQuery id: self errorMessageId)
		value: '';
		removeClass: LuiCssClassesMap / #showErrorMessage;
		addClass: LuiCssClassesMap / #hideErrorMessage
]

{ #category : 'initialize' }
LuiModelWidget >> componentAttributesClass [
	^ LuiModelWidgetAttributes
]

{ #category : 'instance creation' }
LuiModelWidget >> componentNameBaseOn: aSlotDefinition [
	^ aSlotDefinition slotName
]

{ #category : 'component   decorations' }
LuiModelWidget >> dependentComponents [
	^ self componentDecorations dependentComponents
]

{ #category : 'rendering' }
LuiModelWidget >> displayValue [
	self valueAccessor ifNil: [ ^ 'nil' ].
	^ self valueAccessor displayValue
]

{ #category : 'rendering' }
LuiModelWidget >> errorMessageComponent [
	^ (self parentComponent respondsTo: #errorMessageComponent)
		ifTrue: [ self parentComponent errorMessageComponent ]
		ifFalse: [ nil ]
]

{ #category : 'rendering' }
LuiModelWidget >> errorMessageId [
	^ (self errorMessageComponent ifNil: [ ^ 'missingErrorMessageId' ]) componentId
]

{ #category : 'rendering' }
LuiModelWidget >> errorMessageIdSelector [
	^ (self errorMessageComponent ifNil: [ ^ nil ]) componentIdSelector
]

{ #category : 'rendering' }
LuiModelWidget >> handleCallbackAndRenderDependents: html [
	^ html jQuery ajax
		script: [ :s | s << (self clearAndHideErrorMessage: s) ];
		callback: [ :value | self handleCallbackValue: value ]
			value: (html jQuery id: self componentId) value;
		onSuccess: (self renderDependentComponentsOn: html);
		condition: self checkValidityFunction
]

{ #category : 'callbacks' }
LuiModelWidget >> handleCallbackValue: aString [ 
	self valueAccessor codec decode: aString
]

{ #category : 'testing' }
LuiModelWidget >> hasDependentComponents [
	^ self componentDecorations hasDependentComponents
]

{ #category : 'callbacks' }
LuiModelWidget >> hideError [
	self parentComponentCanHandleError ifFalse: [ ^ self ].
	self parentComponent hideError
]

{ #category : 'initialize' }
LuiModelWidget >> initializeNamed: aName [
	super initializeNamed: aName.
	self valueAccessor: (LuiSmalltalkObjectAccessor newOn: self )
]

{ #category : 'initialize' }
LuiModelWidget >> initializeNamed: aName  model: aModel [
	self initializeNamed: aName.
	self valueAccessor: (LuiSmalltalkObjectAccessor newOn: self  model: aModel)
]

{ #category : 'initialize' }
LuiModelWidget >> initializeNamed: aName selector: aGetter model: aModel [
	super initializeNamed: aName.
	self valueAccessor: (
		LuiSmalltalkObjectAccessor
			newOn: self
			selector: aGetter
			model: aModel)
]

{ #category : 'instance creation' }
LuiModelWidget >> initializeOnSlot: aSlotDefinition model: aModel componentName: aString [
	self
		_initializeOnSlot: aSlotDefinition
		model: aModel
		componentName: aString.
	aSlotDefinition configureWidgetComponent: self model: aModel.
	self required: aSlotDefinition isRequired.
	aSlotDefinition hasTooltip ifTrue: [
		self tooltip: aSlotDefinition tooltip ]
]

{ #category : 'attributes - accessing' }
LuiModelWidget >> isRequired [
	^ self attributes isRequired
]

{ #category : 'model' }
LuiModelWidget >> model [
	self valueAccessor model ifNotNil: [ : model | ^ model ].
	^ self presenter ifNotNil: [ :presenter | presenter model ]
]

{ #category : 'model' }
LuiModelWidget >> model: aModel [
	self valueAccessor model: aModel.
]

{ #category : 'accessing - attribute' }
LuiModelWidget >> onChange [
	^ self attributes onChange
]

{ #category : 'accessing - attribute' }
LuiModelWidget >> onChange: anObject [
	^ self attributes onChange: anObject
]

{ #category : 'accessing - attribute' }
LuiModelWidget >> onInvalid [
	^ self attributes onInvalid
]

{ #category : 'accessing - attribute' }
LuiModelWidget >> onInvalid: anObject [
	^ self attributes onInvalid: anObject
]

{ #category : 'testing' }
LuiModelWidget >> parentComponentCanHandleError [
	self parentComponent ifNil: [ ^ false ].
	^ (self parentComponent isKindOf: LuiLabelWithInputComponent)

]

{ #category : 'visiting' }
LuiModelWidget >> populateFromNumberSlot: aNumberSlot [
]

{ #category : 'model' }
LuiModelWidget >> presenter [
	^ self myParentPresenterComponent
]

{ #category : 'attributes - accessing' }
LuiModelWidget >> readOnly [
	^ self attributes readOnly
]

{ #category : 'attributes - accessing' }
LuiModelWidget >> readOnly: aBoolean [
	self attributes readOnly: aBoolean 
]

{ #category : 'component   decorations' }
LuiModelWidget >> removeDependentComponent: aLuiComponent [
	^ self componentDecorations removeDependentComponent: aLuiComponent
]

{ #category : 'rendering' }
LuiModelWidget >> renderDependentComponentsOn: html [
	self hasDependentComponents ifFalse: [ ^ nil ].
	^ html jQuery script: [  :script | 
		self dependentComponents do: [ :eachComponent | 
			self addRenderingOfComponent: eachComponent to: script ] ]
]

{ #category : 'attributes - accessing' }
LuiModelWidget >> required [
	^ self attributes required
]

{ #category : 'attributes - accessing' }
LuiModelWidget >> required: aBoolean [
	self attributes required: (aBoolean == true)
]

{ #category : 'callbacks' }
LuiModelWidget >> showError: aStringOrSignal [
	self parentComponentCanHandleError ifFalse: [ ^ self ].
	self parentComponent showError: aStringOrSignal
]

{ #category : 'slot definition' }
LuiModelWidget >> slotDefinition [
	^ self valueAccessor slotDefinition
]

{ #category : 'accessing' }
LuiModelWidget >> valueAccessor [
	^ valueAccessor
]

{ #category : 'accessing' }
LuiModelWidget >> valueAccessor: anObject [
	valueAccessor := anObject
]
