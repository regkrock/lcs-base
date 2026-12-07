Class {
	#name : 'LuiVisibilityButton',
	#superclass : 'LuiButton',
	#category : 'Lcs-WebComponents-Widgets',
	#package : 'Lcs-WebComponents',
	#tag : 'Widgets'
}

{ #category : 'defaults' }
LuiVisibilityButton >> defaultCssClasses [
	^ OrderedCollection with: LuiCssClassesMap / #togglePassword
]

{ #category : 'initialize' }
LuiVisibilityButton >> initialize [
	super initialize.
	self componentName: 'eyeButton'.
	self ariaLabel: 'Show password'.
	"self onClickScriptBlockAttribute onClickTogglePasswordVisibity: [ self parentComponent inputComponent ]."
	self addComponent: (
		(LuiImage named: 'visibilityIcon')
			cssClass: LuiCssClassesMap / #visibilityOn;
			url: (LcsApplicationEnvironment currentSystem fileLibraryClass / #visibilitySvg);
			yourself).
	self addComponent: (
		(LuiImage named: 'visibilityOffIcon')
			cssClass: LuiCssClassesMap / #visibilityOff;
			url: (LcsApplicationEnvironment currentSystem fileLibraryClass / #visibilityoffSvg);
			yourself)
]

{ #category : 'components - querying' }
LuiVisibilityButton >> inputFieldId [
	^ self parentComponent inputComponent componentId
]

{ #category : 'rendering' }
LuiVisibilityButton >> renderComponentOn: html [
	html button
		addCommonAttributes: self;
		onClick: (html jQuery this
					toggleClass: LuiCssClassesMap / #isVisible;
					yourself) ,
					((html jQuery id: self inputFieldId)
						attributeAt: 'type' 
						put: (JSStream on: 'document.getElementById(' , self inputFieldId , ').type === "password" ? "text" : "password"'));
		with: [ self renderDetailsOn: html ]
]
