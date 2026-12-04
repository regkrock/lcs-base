Class {
	#name : 'LcsBaseClassBuilder',
	#superclass : 'LcsCodeBuilderStep',
	#instVars : [
		'installedClass',
		'rootName',
		'newClassName',
		'targetSuperclassName',
		'targetPackageTagName'
	],
	#category : 'Lcs-SlotTools-Core',
	#package : 'Lcs-SlotTools',
	#tag : 'Core'
}

{ #category : 'instance creation' }
LcsBaseClassBuilder class >> newOn: aString [ 
	^ self new
		initializeOn: aString;
		yourself
]

{ #category : 'accessing' }
LcsBaseClassBuilder class >> targetSuperclassName [
	^ nil
]

{ #category : 'build' }
LcsBaseClassBuilder >> _installCode [
	super _installCode.
	self installClass .
	self beCodeInstalled 
]

{ #category : 'command' }
LcsBaseClassBuilder >> _verifyCodeInstallation [
	super _verifyCodeInstallation.
	(self installedClass isNil and: [ self newClassAlreadyExists ]) ifTrue: [ ^ self ].
	self assert: self installedClass notNil description: 'Class has been created'.
	self assert: self installedClass name equals: self newClassName.
	self assert: self installedClass package name equals: self targetPackageName
]

{ #category : 'gt views' }
LcsBaseClassBuilder >> addClassesToUmlModel: aUmlModel [
	aUmlModel addClassNamed: self targetSuperclassName.
	(aUmlModel addClassNamed: self newClassName)
		modelSuperclassName: self targetSuperclassName
]

{ #category : 'printing' }
LcsBaseClassBuilder >> addRefactoringTextDetailsTo: aStream [
	aStream nextPutAll: (
		self newClassAlreadyExists 
			ifTrue: [self newClassName , ' Class already exists']
			ifFalse: [self classCreationString]).
	self jobSteps hasJobSteps ifTrue: [ aStream cr; cr ].
	self jobSteps addRefactoringTextDetailsTo: aStream
]

{ #category : 'gt views' }
LcsBaseClassBuilder >> addSuperclassTo: classesModel [
	self targetSuperclass
		ifNil: [ self targetSuperclassName ifNotNil: [ 
				classesModel proposedClassModelFor: self targetSuperclassName ] ]
		ifNotNil: [ :class | classesModel addClassModelForExisting: class ]
]

{ #category : 'asserting' }
LcsBaseClassBuilder >> assertInstalled [
	self shouldnt: [ self newClassName asClass ] raise: NotFound
]

{ #category : 'asserting' }
LcsBaseClassBuilder >> assertNotInstalled [
	self should: [ self newClassName asClass ] raise: NotFound
]

{ #category : 'method code source' }
LcsBaseClassBuilder >> classCreationString [

	self assert: self targetSuperclassName isString.
	self assert: self newClassName isString.
	self assert: self targetPackageName isString.
	
	^ '<1s> subclass: #<2s>
		instanceVariableNames: ''''
		classVariableNames: ''''
		poolDictionaries: ''''
		package: ''<3s>'' '
			expandMacrosWith: self targetSuperclassName
			with: self newClassName
			with: self targetPackageName
]

{ #category : 'uninstall' }
LcsBaseClassBuilder >> clearTargetClass: aClass [
	self installedClass == aClass
		ifTrue: [ self installedClass: nil ]
]

{ #category : 'refactorings' }
LcsBaseClassBuilder >> completedRefactorings [
	^ self parent completedRefactorings
]

{ #category : 'asserting' }
LcsBaseClassBuilder >> executeShould: aBlock inScopeOf: anExceptionalEvent [
	^ [ aBlock value.
		false ] on: anExceptionalEvent do: [ :ex | ex return: true ]
]

{ #category : 'gt views' }
LcsBaseClassBuilder >> gtClassViewOn: aView [
	<gtView>
	self installedClass isNil ifTrue: [ 
		^ aView list
			title: self newClassName;
			priority: 200;
			items: [ {'Not yet created'} ];
			actionUpdateButton;
			yourself ].
	^ aView explicit
		title: 'Installed(' , self installedClass name , ')';
		priority: 200;
		stencil: [ (GtCoderElement forObject: self installedClass) disablePlayPage beNormalLevel ];
		actionUpdateButton;
		yourself
]

{ #category : 'gt views' }
LcsBaseClassBuilder >> gtRefactoringChangeOn: aView [
	<gtView>
	^ aView text
		title: 'Refactoring';
		priority: 1;
		text: [ self refactoringText asRopedText ]
	
]

{ #category : 'initialize' }
LcsBaseClassBuilder >> initialize [
	super initialize.
	self initializeTargetSuperclassName
]

{ #category : 'initialize' }
LcsBaseClassBuilder >> initializeOn: aBuilder [ 
	self parent: aBuilder
]

{ #category : 'initialize' }
LcsBaseClassBuilder >> initializeTargetSuperclassName [
	self targetSuperclassName: self class targetSuperclassName
]

{ #category : 'build' }
LcsBaseClassBuilder >> installClass [
	self newClassAlreadyExists ifTrue: [ self installedClass: (self newClassName asClass).
		^ self ].
	self addRefactoring: (RBAddClassChange definitionString: self classCreationString) execute.
	self installedClass: self refactorings last changeClass.
	(self targetPackageTagName isString and: [ self targetPackageTagName notEmpty ])
		ifTrue: [ self installClass class  packageTag: self targetPackageTagName ].
]

{ #category : 'accessing' }
LcsBaseClassBuilder >> installedClass [
	^ installedClass
]

{ #category : 'accessing' }
LcsBaseClassBuilder >> installedClass: aClass [ 
	installedClass := aClass
]

{ #category : 'accessing' }
LcsBaseClassBuilder >> newClassAlreadyExists [
	^ [ self newClassName asClass. true ] 
		on: NotFound 
		do: [ :s | s return: false ]
]

{ #category : 'accessing' }
LcsBaseClassBuilder >> newClassName [
	^ newClassName
]

{ #category : 'accessing' }
LcsBaseClassBuilder >> newClassName: aString [ 
	newClassName := aString
]

{ #category : 'accessing' }
LcsBaseClassBuilder >> newTargetClassName: aString [
	self newClassName: aString
]

{ #category : 'printing' }
LcsBaseClassBuilder >> printJobStreamDetailsOn: aStream [
	aStream
		nextPutAll: 'Create class: ';
		nextPutAll: self newClassName asString;
		nextPutAll: ' as subclass of ';
		nextPutAll: self targetSuperclassName displayString
]

{ #category : 'building' }
LcsBaseClassBuilder >> removeReferencesFromSubsequentSteps [
	self parent isNil ifTrue: [ ^ self ].
	self parent inStepsAfter: self removeTargetClass: self installedClass
]

{ #category : 'accessing' }
LcsBaseClassBuilder >> rootName [
	^ rootName
]

{ #category : 'accessing' }
LcsBaseClassBuilder >> rootName: aString [ 
	rootName := aString
]

{ #category : 'asserting' }
LcsBaseClassBuilder >> should: aBlock raise: anExceptionalEvent [
	^ self assert: (self executeShould: aBlock inScopeOf: anExceptionalEvent)
]

{ #category : 'asserting' }
LcsBaseClassBuilder >> shouldnt: aBlock raise: anExceptionalEvent [
	self assert: (self executeShould: aBlock inScopeOf: anExceptionalEvent) not
]

{ #category : 'accessing' }
LcsBaseClassBuilder >> targetPackageTagName [
	^ targetPackageTagName
]

{ #category : 'accessing' }
LcsBaseClassBuilder >> targetPackageTagName: anObject [
	targetPackageTagName := anObject
]

{ #category : 'accessing' }
LcsBaseClassBuilder >> targetSuperclass [
	^ [ self targetSuperclassName asString asClass ] on: NotFound do: [ :s | s return: nil ]
]

{ #category : 'accessing' }
LcsBaseClassBuilder >> targetSuperclassName [
	^ targetSuperclassName
]

{ #category : 'accessing' }
LcsBaseClassBuilder >> targetSuperclassName: aString [
	targetSuperclassName := aString
]

{ #category : 'running' }
LcsBaseClassBuilder >> tearDown [
	self uninstall
]

{ #category : 'command' }
LcsBaseClassBuilder >> uninstall [
	super uninstall.
	self installedClass ifNil: [ ^ self ].
	self newClassAlreadyExists ifFalse: [ ^ self ].
	self currentSystem ifNotNil: [
		self currentSystem removeClassFromSlotModel: self installedClass.
		self removeReferencesFromSubsequentSteps.
		self currentUnitOfWork removeAddOf: self installedClass].
	self reverseRefactorings.
	self installedClass: nil
]

{ #category : 'command' }
LcsBaseClassBuilder >> updateSlotModel [
	super updateSlotModel.
	self installedClass initializeSlotModel.
]

{ #category : 'command' }
LcsBaseClassBuilder >> verifySlotModelUpdatesMadeByBuilder [
	super verifySlotModelUpdatesMadeByBuilder.
	self assert: self installedClass slotModel  notNil.
	self currentSystem isNil ifTrue: [ ^ self ].
	self assert: (self currentSystem systemSlotModel hasSlotModelForClass: self installedClass)
]

{ #category : 'command' }
LcsBaseClassBuilder >> verifyUninstall [
	super verifyUninstall.
	self assert: self installedClass isNil
]

{ #category : 'gt views' }
LcsBaseClassBuilder >> viewCodeButton [
	self installedClass isNil ifTrue: [ ^ BrButton new ].
	^ self viewClassButtonFor: self installedClass 
]
