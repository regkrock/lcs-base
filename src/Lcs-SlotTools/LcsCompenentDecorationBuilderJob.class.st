Class {
	#name : 'LcsCompenentDecorationBuilderJob',
	#superclass : 'LcsCodeBuilderJob',
	#instVars : [
		'classPrefix',
		'classRootName',
		'targetPackageName',
		'componentClassName',
		'decorationName',
		'componentDecorationsClassName',
		'tagDecorationSetSelector'
	],
	#category : 'Lcs-SlotTools-Job',
	#package : 'Lcs-SlotTools',
	#tag : 'Job'
}

{ #category : 'private' }
LcsCompenentDecorationBuilderJob >> _decorationName [
	^ self decorationName ifNil: [ self classRootName asValidSelector ]
]

{ #category : 'builder' }
LcsCompenentDecorationBuilderJob >> buildJobSteps [
	self addJobStep: self componentDecorationClassBuilder.
	self addJobStep: self componentDecorationGetterBuilder.
	self addJobStep: self componentDecorationSetterBuilder.
	self addJobStep: self decorationNameMethodBuilder.
	self hasTagDecorationSetterSelector ifTrue: [ 
		self addJobStep: self tagDecorationSetterSelectorBuilder ].
	self addJobStep: self decorationGetterInComponentDecorationsBuilder.
	self addJobStep: self decorationValueGetterInComponentDecorationsBuilder.
	self addJobStep: self decorationValueSetterInComponentDecorationsBuilder.
	self addJobStep: self hasDecorationMethodInComponentDecorationsBuilder.
	self hasComponentClassName ifTrue: [
		self addJobStep: self decorationGetterToComponentClassBuilder.
		self addJobStep: self decorationSetterToComponentClassBuilder.
		self addJobStep: self generateHasDecorationMethodInComponentClassBuilder]
]

{ #category : 'accessing' }
LcsCompenentDecorationBuilderJob >> classPrefix [
	^ classPrefix
]

{ #category : 'accessing' }
LcsCompenentDecorationBuilderJob >> classPrefix: anObject [
	classPrefix := anObject
]

{ #category : 'accessing' }
LcsCompenentDecorationBuilderJob >> classRootName [
	^ classRootName
]

{ #category : 'accessing' }
LcsCompenentDecorationBuilderJob >> classRootName: aRootName [ 
	classRootName := aRootName
]

{ #category : 'accessing' }
LcsCompenentDecorationBuilderJob >> componentClassName [
	^ componentClassName
]

{ #category : 'accessing' }
LcsCompenentDecorationBuilderJob >> componentClassName: anObject [
	componentClassName := anObject
]

{ #category : 'builder' }
LcsCompenentDecorationBuilderJob >> componentDecorationClassBuilder [
	^ LcsComponentDecorationClassBuilder new
		newTargetClassName: self targetClassName;
		targetPackageName: self targetPackageName;
		targetPackageTagName: self targetPackageTagName;
		yourself
]

{ #category : 'builder' }
LcsCompenentDecorationBuilderJob >> componentDecorationGetterBuilder [
	^ LcsComponentDecorationGetterBuilder new
		targetClassName: self targetClassName;
		selector: self decorationGetterSelector
]

{ #category : 'builder' }
LcsCompenentDecorationBuilderJob >> componentDecorationSetterBuilder [
	^ LcsComponentDecorationSetterBuilder new
		targetClassName: self targetClassName;
		selector: self decorationSetterSelector
]

{ #category : 'accessing' }
LcsCompenentDecorationBuilderJob >> componentDecorationsClassName [
	^ componentDecorationsClassName
]

{ #category : 'accessing' }
LcsCompenentDecorationBuilderJob >> componentDecorationsClassName: anObject [
	componentDecorationsClassName := anObject
]

{ #category : 'as yet unclassified' }
LcsCompenentDecorationBuilderJob >> createForRootName: aRootName [
	self classRootName: aRootName
]

{ #category : 'accessing' }
LcsCompenentDecorationBuilderJob >> decoartionName: anObject [
	decorationName := anObject
]

{ #category : 'builder' }
LcsCompenentDecorationBuilderJob >> decoartionNameMethodSourceCode [
	^ 'decorationName
	^ <1p>' expandMacrosWith: self _decorationName
]

{ #category : 'builder' }
LcsCompenentDecorationBuilderJob >> decorationGetterInComponentDecorationsBuilder [
	^ LcsDecorationGetterInComponentDecorationsBuilder new
		targetClassName: self componentDecorationsClassName;
		selector: (self _decorationName , 'Decoration') asSymbol;
		decorationClassName: self targetClassName;
		yourself
]

{ #category : 'builder' }
LcsCompenentDecorationBuilderJob >> decorationGetterSelector [
	^ self _decorationName asValidSelector asSymbol
]

{ #category : 'builder' }
LcsCompenentDecorationBuilderJob >> decorationGetterToComponentClassBuilder [
	^ LcsDecorationValueGetterInComponentBuilder new
		targetClassName: self componentClassName;
		selector: self decorationGetterSelector;
		categoryName: 'accessing - decoration';
		yourself
]

{ #category : 'accessing' }
LcsCompenentDecorationBuilderJob >> decorationName [
	^ decorationName
]

{ #category : 'builder' }
LcsCompenentDecorationBuilderJob >> decorationNameMethodBuilder [
	^ LcsGenericMethodBuilder new
		targetClassName: self targetClassName;
		selector: #decorationName;
		methodSource: self decorationNameMethodSourceCode;
		beClassMethod;
		yourself
]

{ #category : 'builder' }
LcsCompenentDecorationBuilderJob >> decorationNameMethodSourceCode [
	^ 'decorationName
	^ <1p>' expandMacrosWith: self _decorationName
]

{ #category : 'builder' }
LcsCompenentDecorationBuilderJob >> decorationSetterSelector [
	^ (self _decorationName asValidSelector , ':') asSymbol
]

{ #category : 'builder' }
LcsCompenentDecorationBuilderJob >> decorationSetterToComponentClassBuilder [
	^ LcsDecorationValueSetterInComponentBuilder new
		targetClassName: self componentClassName;
		selector: self decorationSetterSelector;
		categoryName: 'accessing - decoration';
		yourself
]

{ #category : 'builder' }
LcsCompenentDecorationBuilderJob >> decorationValueGetterInComponentDecorationsBuilder [
	^ LcDecorationValueGetterInComponentDecorationsBuilder new
		targetClassName: self componentDecorationsClassName;
		selector: self decorationGetterSelector;
		yourself
]

{ #category : 'builder' }
LcsCompenentDecorationBuilderJob >> decorationValueSetterInComponentDecorationsBuilder [
	^ LcsDecorationValueSetterInComponentDecorationsBuilder new
		targetClassName: self componentDecorationsClassName;
		decorationName: self _decorationName;
		selector: self decorationSetterSelector;
		yourself
]

{ #category : 'builder' }
LcsCompenentDecorationBuilderJob >> generateHasDecorationMethodInComponentClassBuilder [
	^ LcsGenerateHasDecorationMethodInComponentBuilder new
		targetClassName: self componentClassName;
		selector: self hasDecorationSelector;
		categoryName: 'testing';
		yourself
]

{ #category : 'testsing' }
LcsCompenentDecorationBuilderJob >> hasComponentClassName [
	^ self componentClassName notNil
		and: [ self componentClassName notEmpty ]
]

{ #category : 'builder' }
LcsCompenentDecorationBuilderJob >> hasDecorationMethodInComponentDecorationsBuilder [
	^ LcsHasDecorationMethodInComponentDecorationsBuilder new
		targetClassName: self componentDecorationsClassName;
		decorationClassName: self targetClassName;
		selector: self hasDecorationSelector;
		yourself
]

{ #category : 'builder' }
LcsCompenentDecorationBuilderJob >> hasDecorationSelector [
	^ ('has<1s>Decoration' expandMacrosWith: self classRootName) asSymbol
]

{ #category : 'testsing' }
LcsCompenentDecorationBuilderJob >> hasTagDecorationSetterSelector [
	^ self tagDecorationSetSelector notNil
		and: [ self tagDecorationSetSelector notEmpty ]
]

{ #category : 'configuration' }
LcsCompenentDecorationBuilderJob >> installNewClassesInPackageNamed: aString [ 
	self targetPackageName: aString
]

{ #category : 'configuration' }
LcsCompenentDecorationBuilderJob >> installNewClassesInPackageNamed: aString tag: aTagName [
	self targetPackageName: aString.
	self targetPackageTagName: aTagName
]

{ #category : 'accessing' }
LcsCompenentDecorationBuilderJob >> tagDecorationSetSelector [
	^ tagDecorationSetSelector
]

{ #category : 'accessing' }
LcsCompenentDecorationBuilderJob >> tagDecorationSetSelector: anObject [
	tagDecorationSetSelector := anObject
]

{ #category : 'builder' }
LcsCompenentDecorationBuilderJob >> tagDecorationSetterSelectorBuilder [
	^ LcsGenericMethodBuilder new
		targetClassName: self targetClassName;
		selector: #tagDecorationSetterSelector;
		methodSource: self tagDecorationSetterSelectorSourceCode;
		yourself
]

{ #category : 'builder' }
LcsCompenentDecorationBuilderJob >> tagDecorationSetterSelectorSourceCode [
	^ 'tagDecorationSetterSelector
	^ <1p>' expandMacrosWith: self tagDecorationSetSelector
]

{ #category : 'accessing' }
LcsCompenentDecorationBuilderJob >> targetClassName [
	^ self classPrefix , self classRootName , 'Decoration'
]

{ #category : 'accessing' }
LcsCompenentDecorationBuilderJob >> targetPackageName [
	^ targetPackageName
]

{ #category : 'accessing' }
LcsCompenentDecorationBuilderJob >> targetPackageName: aString [ 
	targetPackageName := aString
]
