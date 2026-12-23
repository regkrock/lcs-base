Class {
	#name : 'LcsHasDecorationMethodInComponentDecorationsBuilder',
	#superclass : 'LcsMethodBuilder',
	#instVars : [
		'decorationClassName'
	],
	#category : 'Lcs-SlotTools-Core',
	#package : 'Lcs-SlotTools',
	#tag : 'Core'
}

{ #category : 'command' }
LcsHasDecorationMethodInComponentDecorationsBuilder >> _installCode [
	(self targetClass canUnderstand: self selector) ifTrue: [ ^ self ].
	(self isAlreadyImplementedInSuperclass: self selector) ifFalse: [
		super _installCode ]
]

{ #category : 'accessing' }
LcsHasDecorationMethodInComponentDecorationsBuilder >> decorationClassName [
	^ decorationClassName
]

{ #category : 'accessing' }
LcsHasDecorationMethodInComponentDecorationsBuilder >> decorationClassName: anObject [
	decorationClassName := anObject
]

{ #category : 'method code source' }
LcsHasDecorationMethodInComponentDecorationsBuilder >> methodSource [
	^ '<1s>
	^ self hasDecorationNamed: <2s> decorationName'
		expandMacrosWith: self selector
		with: self decorationClassName
]
