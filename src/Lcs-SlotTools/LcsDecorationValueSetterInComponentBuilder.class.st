Class {
	#name : 'LcsDecorationValueSetterInComponentBuilder',
	#superclass : 'LcsMethodBuilder',
	#instVars : [
		'attributeClassName'
	],
	#category : 'Lcs-SlotTools-Core',
	#package : 'Lcs-SlotTools',
	#tag : 'Core'
}

{ #category : 'command' }
LcsDecorationValueSetterInComponentBuilder >> _installCode [
	(self targetClass canUnderstand: self selector) ifTrue: [ ^ self ].
	(self isAlreadyImplementedInSuperclass: self selector) ifFalse: [
		super _installCode ]
]

{ #category : 'method code source' }
LcsDecorationValueSetterInComponentBuilder >> methodSource [
	"The following is an example of what should be generated
altText: anObject
	^ self componentDecorations altText: anObject "
	
	^ '<1s> anObject
	^ self componentDecorations <1s> anObject' expandMacrosWith: self selector
]
