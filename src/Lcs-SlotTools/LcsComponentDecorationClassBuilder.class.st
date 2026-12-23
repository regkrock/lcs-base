Class {
	#name : 'LcsComponentDecorationClassBuilder',
	#superclass : 'LcsBaseClassBuilder',
	#category : 'Lcs-SlotTools-Decorations',
	#package : 'Lcs-SlotTools',
	#tag : 'Decorations'
}

{ #category : 'accessing' }
LcsComponentDecorationClassBuilder class >> defaultTargetSuperclassName [
	^ #LuiComponentDecoration
]

{ #category : 'initialize' }
LcsComponentDecorationClassBuilder >> initialize [
	super initialize.
	self targetSuperclassName: self class defaultTargetSuperclassName
]
