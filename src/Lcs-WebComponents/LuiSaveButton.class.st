Class {
	#name : 'LuiSaveButton',
	#superclass : 'LuiSubmitButton',
	#category : 'Lcs-WebComponents-Widgets',
	#package : 'Lcs-WebComponents',
	#tag : 'Widgets'
}

{ #category : 'button action' }
LuiSaveButton >> applyButtonAction [
	self saveChanges
]

{ #category : 'initialize' }
LuiSaveButton >> initialize [
	super initialize.
	self componentName: 'saveButton'.
	self imageUrl: self currentSystem fileLibraryClass / #check24Svg.
	self spanComponent text: 'Save'.
	self serializeForm.
	self onClickScriptBlockAttribute actionBlock: [ self callback ]
]

{ #category : 'button action' }
LuiSaveButton >> saveChanges [
	Transcript show: 'Saving Changes'; cr.
	"^ LcsApplicationEnvironment currentSystem unitOfWork applyChanges"
]
