"
This class is for the input of mutli-line text. It is displayed on the UI using the ""<"" textarea "">""  tag.

The ""<""textarea "">"" defines a multi-line text input control.

Th<""textarea "">"" element is often used in a form, to collect user inputs like comments or reviews.

A text area can hold an unlimited number of characters, and the text renders in a fixed-width font (usually Courier).

The size of a text area is specified by the cols and rows attributes (or with CSS).

The name attribute is needed to reference the form data after the form is submitted (if you omit the name attribute, no data from the text area will be submitted).

The id attribute is needed to associate the text area with a label. 

Tip: Always add the ""<"" label "">"" tag for best accessibility practices!
"
Class {
	#name : 'LuiTextArea',
	#superclass : 'LuiAbstractTextAreaComponent',
	#category : 'Lcs-WebComponents-Widgets',
	#package : 'Lcs-WebComponents',
	#tag : 'Widgets'
}

{ #category : 'defaults' }
LuiTextArea >> defaultCssClasses [
	^OrderedCollection new
]

{ #category : 'gt views' }
LuiTextArea >> gtViewTagName [
	^ '<textArea>'
]

{ #category : 'accessing - attribute' }
LuiTextArea >> maxLength [
	^ self attributes maxLength
]

{ #category : 'accessing - attribute' }
LuiTextArea >> maxLength: anObject [
	^ self attributes maxLength: anObject
]

{ #category : 'accessing - attribute' }
LuiTextArea >> minLength [
	^ self attributes minLength
]

{ #category : 'accessing - attribute' }
LuiTextArea >> minLength: anObject [
	^ self attributes minLength: anObject
]

{ #category : 'rendering' }
LuiTextArea >> renderComponentOn: html [
	html textArea
		addCommonAttributes: self;
		onChange: (self handleCallbackAndRenderDependents: html);
		value: self displayValue
]
