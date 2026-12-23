Class {
	#name : 'LcsComponentDecorationSetterBuilder',
	#superclass : 'LcsMethodBuilder',
	#category : 'Lcs-SlotTools-Core',
	#package : 'Lcs-SlotTools',
	#tag : 'Core'
}

{ #category : 'command' }
LcsComponentDecorationSetterBuilder >> _installCode [
	(self targetClass canUnderstand: self selector) ifTrue: [ ^ self ].
	(self isAlreadyImplementedInSuperclass: self selector) ifFalse: [
		super _installCode ]
]

{ #category : 'command' }
LcsComponentDecorationSetterBuilder >> methodSource [
	^ '<1s> anObject
	^ self valueBlock: [ anObject ]' expandMacrosWith: self selector
]
