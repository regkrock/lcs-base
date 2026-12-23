Class {
	#name : 'LcsDecorationValueGetterInComponentBuilder',
	#superclass : 'LcsMethodBuilder',
	#instVars : [
		'attributeClassName'
	],
	#category : 'Lcs-SlotTools-Core',
	#package : 'Lcs-SlotTools',
	#tag : 'Core'
}

{ #category : 'command' }
LcsDecorationValueGetterInComponentBuilder >> _installCode [
	(self targetClass canUnderstand: self selector) ifTrue: [ ^ self ].
	(self isAlreadyImplementedInSuperclass: self selector) ifFalse: [
		super _installCode ]
]

{ #category : 'method code source' }
LcsDecorationValueGetterInComponentBuilder >> methodSource [
	"The following is an example of what should be generated
altText
	^ self componentDecorations altText"
	
	^ '<1s>
	^ self componentDecorations <1s>' expandMacrosWith: self selector
]
