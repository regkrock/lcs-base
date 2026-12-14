Class {
	#name : 'LcsInvalidSlotTypeError',
	#superclass : 'LcsSlotDefinitionError',
	#instVars : [
		'object',
		'slotDefinition',
		'target',
		'rule'
	],
	#category : 'Lcs-SystemManagement-Error',
	#package : 'Lcs-SystemManagement',
	#tag : 'Error'
}

{ #category : 'instance  creation' }
LcsInvalidSlotTypeError class >> signalInvalidType: anObject forSlot: aSlotDefinition for: aDomainObject [
	^ self new
		signalInvalidType: anObject
		forSlot: aSlotDefinition
		for: aDomainObject
]

{ #category : 'instance creation' }
LcsInvalidSlotTypeError class >> signalInvalidType: aValue rule: aRule inSlot: aSlotDefinition context: aDomainObject [
	^ self new
		signalInvalidType: aValue
		rule: aRule 
		inSlot: aSlotDefinition 
		context: aDomainObject
]

{ #category : 'instance  creation' }
LcsInvalidSlotTypeError class >> signalNoRulesToValidateType: anObject forSlot: aSlotDefinition for: aDomainObject [
	^ self new
		signalNoRulesToValidateInvalidType: anObject
		forSlot: aSlotDefinition
		for: aDomainObject
]

{ #category : 'signal' }
LcsInvalidSlotTypeError >> auditErrorMessage [
	^ '<1p> slot: <2p> contains unexpected value: "<3p>"'
		expandMacrosWith: self target
		with: self slotName
		with: self object
]

{ #category : 'accessing' }
LcsInvalidSlotTypeError >> context [
	^ self target
]

{ #category : 'accessing' }
LcsInvalidSlotTypeError >> context: anObject [
	^ self target: anObject
]

{ #category : 'signal' }
LcsInvalidSlotTypeError >> domainClassName [
	^ self slotDefinition
		ifNil: [ '<missing domain class>' ]
		ifNotNil: [ self slotDefinition domainClassName ]
]

{ #category : 'gt view' }
LcsInvalidSlotTypeError >> gtNewValueViewFor: aView [
	<gtView>
	<gtExceptionView>
	^ aView forward
		title: 'New Value';
		priority: 20;
		object: [ self object ];
		view: #gtRawFor:;
		actionButtonIcon: BrGlamorousVectorIcons inspect 
			tooltip: 'Inspect ' , self object printString
			action: [ :aButton :aTab | 
				aButton phlow spawnObject: self object ];
		actionButtonIcon: BrGlamorousVectorIcons browse 
			tooltip: 'Browse ' , self object class name
			action: [ :aButton :aTab | 
				aButton phlow spawnObject: self object class ]
		"view: #gtViewsFor:"
]

{ #category : 'gt view' }
LcsInvalidSlotTypeError >> gtSlotDefinitionMethods: aView [
	<gtView>
	<gtExceptionView>
	^ aView explicit
		title: 'Slot Definition Method' translated;
		priority: 16;
		stencil: [  GtPharoMethodsCoder forItems: self slotDefinitionMethods ];
		actionButtonIcon: BrGlamorousVectorIcons repair 
			tooltip: 'Install ' , self slotName , ' Slot Definition'
			action: [ :aButton :aTab | self reinstallSlotDefinition ]

]

{ #category : 'gt view' }
LcsInvalidSlotTypeError >> gtSlotPropertiesView: aView [
	<gtView>
	<gtExceptionView>
	^aView forward
		title: 'Slot Properties';
		priority: 2;
		object: [ self slotDefinition ];
		view: #gtSlotPropertiesViewFor:
]

{ #category : 'gt view' }
LcsInvalidSlotTypeError >> gtSlotPropertiesViewFor: aView [
	<gtView>
	<gtExceptionView>
	^ aView forward
		title: 'Slot Attributes';
		priority: 15;
		object: [ self slotDefinition ];
		view: #gtSlotPropertiesViewFor:;
		actionButtonIcon: BrGlamorousVectorIcons inspect 
			tooltip: 'Inspect ' , self slotDefinition printString
			action: [ :aButton :aTab | 
				aButton phlow spawnObject: self slotDefinition ];
		actionButtonIcon: BrGlamorousVectorIcons browse 
			tooltip: 'Browse ' , self slotDefinition class name
			action: [ :aButton :aTab | 
				aButton phlow spawnObject: self slotDefinition class ]

]

{ #category : 'gt view' }
LcsInvalidSlotTypeError >> gtSlotTypesViewFor: aView [
	<gtView>
	<gtExceptionView>
	^ aView forward
		title: 'Valid Slot Types';
		priority: 15.5;
		object: [ slotDefinition ];
		view: #gtSlotTypesViewFor:;
		actionButtonIcon: BrGlamorousVectorIcons inspect 
			tooltip: 'Inspect ' , self slotDefinition printString
			action: [ :aButton :aTab | 
				aButton phlow spawnObject: self slotDefinition ];
		actionButtonIcon: BrGlamorousVectorIcons browse 
			tooltip: 'Browse ' , self slotDefinition class name
			action: [ :aButton :aTab | 
				aButton phlow spawnObject: self slotDefinition class ];
		actionUpdateButton
]

{ #category : 'gt view' }
LcsInvalidSlotTypeError >> gtTargetViewsFor: aView [
	<gtView>
	<gtExceptionView>
	^ aView forward
		title: 'Target';
		priority: 20;
		object: [ self target ];
		view: #gtRawFor:;
		actionButtonIcon: BrGlamorousVectorIcons inspect 
			tooltip: 'Inspect ' , self target printString
			action: [ :aButton :aTab | 
				aButton phlow spawnObject: self target ];
		actionButtonIcon: BrGlamorousVectorIcons browse 
			tooltip: 'Browse ' , self target class name
			action: [ :aButton :aTab | 
				aButton phlow spawnObject: self target class ]
		"view: #gtViewsFor:"
]

{ #category : 'gt view' }
LcsInvalidSlotTypeError >> gtUpdateSlotModelFor: anAction [
	<gtAction>
	^ anAction button
		priority: 11;
		tooltip: 'Update Slot Model';
		icon: BrGlamorousVectorIcons play;
		action: [ :aButton | self reinstallSlotDefinition ]
]

{ #category : 'signal' }
LcsInvalidSlotTypeError >> invalidSlotTypeMessage [
	^ 'Attempt to update <1s>  slot("<2s>") in "<3s>" with: <4s>' expandMacrosWithArguments:
		{ self slotName. 
		self slotClassName.
		self domainClassName.
		self object printString }
]

{ #category : 'signal' }
LcsInvalidSlotTypeError >> missingSlotTypeRulesMessage [
	^ 'Attempt to update <1s>  slot("<2s>") in "<3s>" with: <4s> - No Slot Type Rules defined' expandMacrosWithArguments:
		{ self slotName printString.
		self slotClassName.
		self domainClassName.
		self object printString }
]

{ #category : 'accessing' }
LcsInvalidSlotTypeError >> object [
	^ object
]

{ #category : 'accessing' }
LcsInvalidSlotTypeError >> object: anObject [ 
	object := anObject
]

{ #category : 'gt view' }
LcsInvalidSlotTypeError >> reinstallSlotDefinition [
	^ self target class installAccessorSlotDefinition: self slotDefinitionSelector
]

{ #category : 'accessing' }
LcsInvalidSlotTypeError >> rule [
	^ rule
]

{ #category : 'accessing' }
LcsInvalidSlotTypeError >> rule: anObject [
	rule := anObject
]

{ #category : 'signal' }
LcsInvalidSlotTypeError >> signalInvalidType: anObject forSlot: aSlotDefinition for: aDomainObject [
	self object: anObject.
	self slotDefinition: aSlotDefinition.
	self target: aDomainObject.
	self messageText: self invalidSlotTypeMessage.
	self signal: self messageText
]

{ #category : 'instance  creation' }
LcsInvalidSlotTypeError >> signalInvalidType: aValue rule: aRule inSlot: aSlotDefinition context: aDomainObject [ 
	self object: aValue.
	self rule: aRule.
	self slotDefinition: aSlotDefinition.
	self target: aDomainObject.
	self messageText: self invalidSlotTypeMessage.
	self signal: self messageText
]

{ #category : 'signal' }
LcsInvalidSlotTypeError >> signalNoRulesToValidateInvalidType: anObject forSlot: aSlotDefinition for: aDomainObject [
	self object: anObject.
	self slotDefinition: aSlotDefinition.
	self target: aDomainObject.
	self messageText: self missingSlotTypeRulesMessage.
	self signal: self messageText
]

{ #category : 'signal' }
LcsInvalidSlotTypeError >> slotClassName [
	^ self slotDefinition
		ifNil: [ '<missing Slot Definition Class Name>' ]
		ifNotNil: [ self slotDefinition slotClassName ]
]

{ #category : 'accessing' }
LcsInvalidSlotTypeError >> slotDefinition [
	^ slotDefinition
]

{ #category : 'accessing' }
LcsInvalidSlotTypeError >> slotDefinition: aSlotDefinition [ 
	slotDefinition := aSlotDefinition.
	aSlotDefinition notNil ifTrue: [
		self slotName: aSlotDefinition slotName ]
]

{ #category : 'gt view' }
LcsInvalidSlotTypeError >> slotDefinitionMethods [
	| method |
	self target isNil ifTrue: [ ^#() ].
	method := self target class class lookupSelector: self slotDefinitionSelector.
	method ifNil: [ ^ self error: '#' , self slotDefinitionSelector , ' method not found' ].
	^ Array with: method
]

{ #category : 'gt view' }
LcsInvalidSlotTypeError >> slotDefinitionSelector [
	^ (self slotName , 'SlotDefinition')  asSymbol
]

{ #category : 'signal' }
LcsInvalidSlotTypeError >> slotName [
	^ self slotDefinition
		ifNil: [ '<missing slot name>' ]
		ifNotNil: [ self slotDefinition slotName ifNil: [ '<missing slot name>' ] ]
]

{ #category : 'accessing' }
LcsInvalidSlotTypeError >> target [
	^ target
]

{ #category : 'signal' }
LcsInvalidSlotTypeError >> target: aDomainObject [ 
	target := aDomainObject
]
