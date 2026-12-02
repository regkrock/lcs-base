Class {
	#name : 'LcsBaseRules',
	#superclass : 'LcsRuleObject',
	#traits : 'LtOrderedCollection',
	#classTraits : 'LtOrderedCollection classTrait',
	#instVars : [
		'evaluationType'
	],
	#category : 'Lcs-SystemManagement-Slot',
	#package : 'Lcs-SystemManagement',
	#tag : 'Slot'
}

{ #category : 'instance creation' }
LcsBaseRules class >> newAndRules [
	^ self new 
		beAndEvaluationType;
		yourself
]

{ #category : 'instance creation' }
LcsBaseRules class >> newOrRules [
	^ self new
]

{ #category : 'comparing' }
LcsBaseRules >> = aValidations [
	(aValidations isKindOf: LcsBaseRules) ifFalse: [ ^ false ].
	^ self collection = aValidations collection
]

{ #category : 'conditions' }
LcsBaseRules >> addFirstRule: aRule [
	^ (self ruleWithDescription: aRule description)
		ifNil: [
			aRule parent: self.
			self addFirst: aRule ]
		ifNotNil: [ :rule | 
			rule ]
]

{ #category : 'conditions' }
LcsBaseRules >> addNullRule: aRule [
	| firstRule |
	aRule parent: self.
	self collection isEmpty ifTrue: [ ^ self collection addFirst: aRule ].
	firstRule := self collection first.
	firstRule isNilRule ifTrue: [ ^ self collection add: aRule after: firstRule ].
	^ self collection addFirst: aRule
]

{ #category : 'conditions' }
LcsBaseRules >> addRule: aRule [
	^ (self ruleWithDescription: aRule description)
		ifNil: [
			aRule parent: self.
			self add: aRule ]
		ifNotNil: [ :rule | 
			rule ]
]

{ #category : 'conditions' }
LcsBaseRules >> addRuleBlock: aBlock description: aString [
	^ self addRule: (
		self ruleClass new
			description: aString;
			conditionBlock: aBlock;
			yourself)
]

{ #category : 'conditions' }
LcsBaseRules >> addRuleBlock: aBlock description: aString errorMessage: aStringOrBlock [
	^ self addRule: (
		self ruleClass new
			description: aString;
			conditionBlock: aBlock;
			errorMessage: aStringOrBlock;
			yourself)
]

{ #category : 'as yet unclassified' }
LcsBaseRules >> addRulesTo: stream [
	self collection
		do: [ :eachRule | 
			stream
				addKeyword: #addRule
				complexArgument: [ eachRule asCreationStringOn: stream ] ]
		separatedBy: [ stream nextPutAll: ';' ]
]

{ #category : 'validations' }
LcsBaseRules >> andValidate: aValue context: aDomainObject oldValue: anOldValue [
	self collection do: [ :eachRule | 
		(eachRule
			validate: aValue
			context: aDomainObject
			oldValue: anOldValue)
				ifFalse: [ LcsSlotValidationError
						signalInvalidValue: aValue
						rule: eachRule
						inSlot: self parent
						oldValue: anOldValue
						context: aDomainObject.
						^ false ] ].
	^ true
]

{ #category : 'as yet unclassified' }
LcsBaseRules >> asCreationString [
	| stream |
	stream := LcsMethodStream new.
	self asCreationStringOn: stream.
	^ stream contents
]

{ #category : 'as yet unclassified' }
LcsBaseRules >> asCreationStringOn: stream [ 
	| referenceInstance |
	referenceInstance := self class new.
	stream addClassCreatonLine: self class.
	"self isAndEvaluationType ifTrue: [
		stream addUnaryMessage: #beAndEvaluationType ]."
	referenceInstance description = self description ifFalse: [
		stream addKeyword: #description argument: self description printString ].
	self collection isNotEmpty ifTrue: [
		self addRulesTo: stream ].
	(stream endsWithNew) ifFalse: [ 
		stream endsWithSemiColon ifFalse: [
			stream nextPutAll: ';'].
		stream addYourself ].
	stream outdent
]

{ #category : 'validations' }
LcsBaseRules >> audit: aValue context: aDomainObject [
	self isOrRules ifTrue: [
		self collection do: [ :eachRule | 
			(eachRule audit: aValue context: aDomainObject) 
				ifTrue: [ ^ true ] ] ]
		ifFalse: [
			self collection do: [ :eachRule | 
				(eachRule audit: aValue context: aDomainObject)
					ifFalse: [ ^ false ] ] ].
	^ true
]

{ #category : 'configuration' }
LcsBaseRules >> beAndEvaluationType [
	self evaluationType: 'and'
]

{ #category : 'configuration' }
LcsBaseRules >> beOrEvaluationType [
	self evaluationType: 'or'
]

{ #category : 'accessing' }
LcsBaseRules >> evaluationType [
	^ evaluationType
]

{ #category : 'accessing' }
LcsBaseRules >> evaluationType: anObject [
	evaluationType := anObject
]

{ #category : 'printing' }
LcsBaseRules >> gtDisplayOn: stream [
	self printNameOn: stream.
	stream
		nextPut: $<;
		nextPutAll: (self isOrRules ifTrue: 'OR' ifFalse: ['AND']);
		nextPut: $>;
		space;
		nextPut: $[.
	self gtPrintCollectionSizeOn: stream.
	stream
		nextPut: $];
		space.
	self collectionSize <= self gtCollectionSizeThreshold
		ifTrue: [ self printElementsOn: stream ]
]

{ #category : 'gt views' }
LcsBaseRules >> gtItemsFor: aView [
	<gtView>
	self collection isNil ifTrue: [ ^ aView empty ].
	^ aView tree
		title: 'Items' translated;
		priority: 0.5;
		expandAll;
		items: [ Array with: self ];
		children: [ :each | (each isKindOf: LcsBaseRules) ifTrue: [ each collection ] ifFalse: [#()] ];
		"view: #gtItemsFor:;"
		actionUpdateButton
]

{ #category : 'testing' }
LcsBaseRules >> hasElements [
	^ self isNotEmpty
]

{ #category : 'testing' }
LcsBaseRules >> hasNoElements [
	^ self isEmpty
]

{ #category : 'testing' }
LcsBaseRules >> hasRuleWithDescription: aString [
	^ (self ruleWithDescription: aString) notNil
]

{ #category : 'comparing' }
LcsBaseRules >> hash [
	^ self collection inject: self identityHash into: [ :each :hash | hash bitXor: each hash ]
]

{ #category : 'initialize' }
LcsBaseRules >> initialize [
	super initialize.
	self collection: OrderedCollection new
]

{ #category : 'initialize' }
LcsBaseRules >> initializeOn: anObject [ 
	self parent: anObject
]

{ #category : 'validations' }
LcsBaseRules >> isAndRules [
	^ false
]

{ #category : 'testing' }
LcsBaseRules >> isOrEvaluationType [
	^ self evaluationType = 'or'
]

{ #category : 'validations' }
LcsBaseRules >> isOrRules [
	^ false
]

{ #category : 'validations' }
LcsBaseRules >> orValidate: aValue context: aDomainObject oldValue: anOldValue [
	self collection isEmpty ifTrue: [ ^ true ].
	self collection do: [ :eachRule | 
		(eachRule
			validate: aValue
			context: aDomainObject
			oldValue: anOldValue) ifTrue: [  ^ true ] ].
	^ false

]

{ #category : 'conditions' }
LcsBaseRules >> removeRule: aRule [
	^ self remove: aRule ifAbsent: []
]

{ #category : 'conditions' }
LcsBaseRules >> removeRuleWithDescription: aDescription [
	| rule |
	rule := self detect: [ :each | each description = aDescription ] ifNone: [ nil ].
	^ rule ifNotNil: [ self removeRule: rule ]
]

{ #category : 'conditions' }
LcsBaseRules >> ruleClass [
	^ self subclassResponsibility
]

{ #category : 'testing' }
LcsBaseRules >> ruleWithDescription: aString [
	^ self detect: [ :each | each description = aString ] ifNone: [ ]
]

{ #category : 'slot model' }
LcsBaseRules >> slotDefinition [
	^ self parent
]

{ #category : 'gt views' }
LcsBaseRules >> slotPropertiesViewItems [
	^ self collection collect: [ :each | LcsSlotPropertyViewItem newLabel: '' item: each ]
]

{ #category : 'validations' }
LcsBaseRules >> validate: aValue [
	^ self validate: aValue context: nil
]

{ #category : 'validations' }
LcsBaseRules >> validate: aValue context: aDomainObject [
	^ self validate: aValue context: aDomainObject oldValue: nil
]

{ #category : 'validations' }
LcsBaseRules >> validate: aValue context: aDomainObject oldValue: anOldValue [
	^ self isOrRules
		ifTrue: [ 
			self
				orValidate: aValue
				context: aDomainObject
				oldValue: anOldValue ]
		ifFalse: [ 
			self
				andValidate: aValue
				context: aDomainObject
				oldValue: anOldValue ]
]

{ #category : 'validations' }
LcsBaseRules >> validate: aValue withValidator: aValidator [
	self collection do: [ :eachValidation | 
		eachValidation validate: aValue context: nil oldValue: nil ]
]

{ #category : 'magritte' }
LcsBaseRules >> validationRulesDescriptionClasses [
	self subclassResponsibility
]

{ #category : 'magritte' }
LcsBaseRules >> validationsRulesDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		  accessor: #collection;
		  label: 'Validation Rules';
		  default: #(  );
		  classes: self validationRulesDescriptionClasses;
		  priority: 25;
		  beModifiable;
		  blocItemStencil: [ :anItemViewModel :anItemIndex | 
			  anItemViewModel asElement
				  fitContent;
				  border:
					  (BlBorder
						   paint: BrGlamorousColors disabledButtonBorderColor
						   width: 1);
				  margin: (BlInsets
						   top: 0
						   right: 5
						   bottom: 5
						   left: 0);
				  padding: (BlInsets all: 5);
				  background: Color white ];
		  newItemStencil: [ LcsValidationRule new
		  						parent: self;
		  						yourself ]
]
