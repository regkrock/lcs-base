Class {
	#name : 'LcsDecorationGetterInComponentDecorationsBuilder',
	#superclass : 'LcsMethodBuilder',
	#instVars : [
		'decorationClassName'
	],
	#category : 'Lcs-SlotTools-Core',
	#package : 'Lcs-SlotTools',
	#tag : 'Core'
}

{ #category : 'command' }
LcsDecorationGetterInComponentDecorationsBuilder >> _installCode [
	(self targetClass canUnderstand: self selector) ifTrue: [ ^ self ].
	(self isAlreadyImplementedInSuperclass: self selector) ifFalse: [
		super _installCode ]
]

{ #category : 'accessing' }
LcsDecorationGetterInComponentDecorationsBuilder >> decorationClassName [
	^ decorationClassName
]

{ #category : 'accessing' }
LcsDecorationGetterInComponentDecorationsBuilder >> decorationClassName: anObject [
	decorationClassName := anObject
]

{ #category : 'method code source' }
LcsDecorationGetterInComponentDecorationsBuilder >> methodSource [
	"The following is an example of what should be generated
altTextAttribute
	^ self lazyInitializedDecoration: LuiAltTextDecoration"

	^ '<1s>
	^ self lazyInitializedDecoration: <2s>' expandMacrosWith: self selector with: self decorationClassName
]
