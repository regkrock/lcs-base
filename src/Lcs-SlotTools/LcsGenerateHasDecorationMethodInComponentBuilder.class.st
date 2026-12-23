Class {
	#name : 'LcsGenerateHasDecorationMethodInComponentBuilder',
	#superclass : 'LcsMethodBuilder',
	#instVars : [
		'attributeClassName'
	],
	#category : 'Lcs-SlotTools-Core',
	#package : 'Lcs-SlotTools',
	#tag : 'Core'
}

{ #category : 'command' }
LcsGenerateHasDecorationMethodInComponentBuilder >> _installCode [
	(self targetClass canUnderstand: self selector) ifTrue: [ ^ self ].
	(self isAlreadyImplementedInSuperclass: self selector) ifFalse: [
		super _installCode ]
]

{ #category : 'method code source' }
LcsGenerateHasDecorationMethodInComponentBuilder >> methodSource [
	"The following is an example of what should be generated
altText: anObject
	^ self componentDecorations altText: anObject "
	
	^ '<1s>
	^ self componentDecorations <1s>' expandMacrosWith: self selector
]
