Class {
	#name : 'LcDecorationValueGetterInComponentDecorationsBuilder',
	#superclass : 'LcsMethodBuilder',
	#instVars : [
		'attributeName'
	],
	#category : 'Lcs-SlotTools-Core',
	#package : 'Lcs-SlotTools',
	#tag : 'Core'
}

{ #category : 'command' }
LcDecorationValueGetterInComponentDecorationsBuilder >> _installCode [
	(self targetClass canUnderstand: self selector) ifTrue: [ ^ self ].
	(self isAlreadyImplementedInSuperclass: self selector) ifFalse: [
		super _installCode ]
]

{ #category : 'method code source' }
LcDecorationValueGetterInComponentDecorationsBuilder >> methodSource [

	" This is an example of what shold be genearated
altText
	self hasAltTextDecoration ifFalse: [ ^ nil ].
	^ self altTextDecoration attributeValue"
	
	^ '<1s>
	self has<2s>Decoration ifFalse: [ ^ nil ].
	^ self <1s>Decoration decorationValue' expandMacrosWith: self selector with: self selector capitalized
	

]
