Class {
	#name : 'LcsDecorationValueSetterInComponentDecorationsBuilder',
	#superclass : 'LcsMethodBuilder',
	#instVars : [
		'decorationName'
	],
	#category : 'Lcs-SlotTools-Core',
	#package : 'Lcs-SlotTools',
	#tag : 'Core'
}

{ #category : 'command' }
LcsDecorationValueSetterInComponentDecorationsBuilder >> _installCode [
	(self targetClass canUnderstand: self selector) ifTrue: [ ^ self ].
	(self isAlreadyImplementedInSuperclass: self selector) ifFalse: [
		super _installCode ]
]

{ #category : 'accessing' }
LcsDecorationValueSetterInComponentDecorationsBuilder >> decorationName [
	^ decorationName
]

{ #category : 'accessing' }
LcsDecorationValueSetterInComponentDecorationsBuilder >> decorationName: anObject [
	decorationName := anObject
]

{ #category : 'method code source' }
LcsDecorationValueSetterInComponentDecorationsBuilder >> methodSource [

	" This is an example of what shold be genearated
altText: anObject
	self altTextDecoration altText: anObject"
	
	^ '<1s> anObject
	self <2s>Decoration <1s> anObject' expandMacrosWith: self selector with: self decorationName asString
]
