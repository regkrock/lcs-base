Class {
	#name : 'LcsComponentDecorationsSubclassAndInstallationBuilder',
	#superclass : 'LcsCodeBuilderJob',
	#instVars : [
		'classPrefix',
		'classRootName',
		'targetPackageName',
		'targetComponentClassName',
		'targetSuperclassName'
	],
	#category : 'Lcs-SlotTools-Job',
	#package : 'Lcs-SlotTools',
	#tag : 'Job'
}

{ #category : 'builder' }
LcsComponentDecorationsSubclassAndInstallationBuilder >> buildJobSteps [
	self addJobStep: self componentDecorationsSubclassBuilder.
	self addJobStep: self componentClassDefaultDecorationsClassMethodBuilder.
]

{ #category : 'accessing' }
LcsComponentDecorationsSubclassAndInstallationBuilder >> classPrefix [
	^ classPrefix
]

{ #category : 'accessing' }
LcsComponentDecorationsSubclassAndInstallationBuilder >> classPrefix: anObject [
	classPrefix := anObject
]

{ #category : 'accessing' }
LcsComponentDecorationsSubclassAndInstallationBuilder >> classRootName [
	^ classRootName
]

{ #category : 'accessing' }
LcsComponentDecorationsSubclassAndInstallationBuilder >> classRootName: anObject [
	classRootName := anObject
]

{ #category : 'builder' }
LcsComponentDecorationsSubclassAndInstallationBuilder >> componentClassDefaultDecorationsClassMethodBuilder [
	^ LcsGenericMethodBuilder new
		targetClassName: self targetComponentClassName;
		categoryName: 'defaults';
		selector: 'componentDecorationsClass';
		methodSource: ('componentDecorationsClass
	^ <1s>' expandMacrosWith: self targetClassName);
		yourself
]

{ #category : 'builder' }
LcsComponentDecorationsSubclassAndInstallationBuilder >> componentDecorationsSubclassBuilder [
	^ LcsGenericClassBuilder new
		newTargetClassName: self targetClassName;
		targetPackageName: self targetPackageName;
		targetPackageTagName: self targetPackageTagName;
		targetSuperclassName: self targetSuperclassName; 
		yourself
]

{ #category : 'as yet unclassified' }
LcsComponentDecorationsSubclassAndInstallationBuilder >> installNewClassesInPackageNamed: aString tag: aTagName [
	self targetPackageName: aString.
	self targetPackageTagName: aTagName
]

{ #category : 'builder' }
LcsComponentDecorationsSubclassAndInstallationBuilder >> targetClassName [
	^ self classPrefix , self classRootName , 'Decorations'
]

{ #category : 'accessing' }
LcsComponentDecorationsSubclassAndInstallationBuilder >> targetComponentClassName [
	^ targetComponentClassName
]

{ #category : 'accessing' }
LcsComponentDecorationsSubclassAndInstallationBuilder >> targetComponentClassName: anObject [
	targetComponentClassName := anObject
]

{ #category : 'accessing' }
LcsComponentDecorationsSubclassAndInstallationBuilder >> targetPackageName [
	^ targetPackageName
]

{ #category : 'accessing' }
LcsComponentDecorationsSubclassAndInstallationBuilder >> targetPackageName: anObject [
	targetPackageName := anObject
]

{ #category : 'builder' }
LcsComponentDecorationsSubclassAndInstallationBuilder >> targetSuperclassName [
	^ targetSuperclassName ifNil: [ LuiComponentDecorations name ]
]
