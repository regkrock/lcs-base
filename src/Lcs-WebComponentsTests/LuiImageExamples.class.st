Class {
	#name : 'LuiImageExamples',
	#superclass : 'LuiSeasideComponentExamples',
	#category : 'Lcs-WebComponentsTests-Examples',
	#package : 'Lcs-WebComponentsTests',
	#tag : 'Examples'
}

{ #category : 'examples' }
LuiImageExamples >> newComponent [
	<gtExample>
	| component |
	component := (LuiImage named: 'exampleImage').	
	self assert: component componentName = 'exampleImage'.
	self assert: component hasNoComponents.
	self assert: component title isNil.
	self assert: component altText isNil.
	self assert: component url isNil.
	self assertRendered: component equals: '<img alt="" data-name="exampleImage" data-StClass="LuiImage"/>'.
	^ component
]

{ #category : 'examples' }
LuiImageExamples >> seasImageComponent [
	<gtExample>
	| component |
	component := (LuiImage named: 'exampleImage')
					cssClass: LuiCssClassesMap / #'logo';
					title: 'Seaside';
					altText: 'the Seaside logo';
					url: 'http://www.seaside.st/logo.jpeg'.	
	self assert: component title equals: 'Seaside'.
	self assert: component altText equals: 'the Seaside logo'.
	self assert: component url equals: 'http://www.seaside.st/logo.jpeg'.
	self assert: component cssClassesString equals: 'logo'.
	self assertRendered: component equals: '<img alt="the Seaside logo" data-name="exampleImage" data-StClass="LuiImage" title="Seaside" class="logo" src="http://www.seaside.st/logo.jpeg"/>'.
	^ component
]

{ #category : 'examples' }
LuiImageExamples >> seasImageComponentWithAriaLabel [
	<gtExample>
	| component |
	component := (LuiImage named: 'exampleImage')
					cssClass: LuiCssClassesMap / #logo;
					title: 'Seaside';
					url: 'http://www.seaside.st/logo.jpeg';
					ariaLabel: 'Show Password';
					yourself.	
	self assert: component title equals: 'Seaside'.
	self assert: component altText isNil.
	self assert: component url equals: 'http://www.seaside.st/logo.jpeg'.
	self assert: component cssClassesString equals: 'logo'.
	self assert: (component attributes attributeNamed: 'altText') isNil.
	self assert: component ariaLabel equals: 'Show Password'.
	self assertRendered: component equals: '<img alt="" data-name="exampleImage" data-StClass="LuiImage" aria-label="Show Password" title="Seaside" class="logo" src="http://www.seaside.st/logo.jpeg"/>'.
	^ component
]

{ #category : 'examples' }
LuiImageExamples >> seasImageComponentWithoutAltText [
	<gtExample>
	| component |
	component := (LuiImage named: 'exampleImage')
					cssClass: LuiCssClassesMap / #logo;
					title: 'Seaside';
					url: 'http://www.seaside.st/logo.jpeg';
					yourself.	
	self assert: component title equals: 'Seaside'.
	self assert: component altText isNil.
	self assert: component url equals: 'http://www.seaside.st/logo.jpeg'.
	self assert: component cssClassesString equals: 'logo'.
	self assert: (component attributes attributeNamed: 'altText') isNil.
	self assertRendered: component equals: '<img alt="" data-name="exampleImage" data-StClass="LuiImage" title="Seaside" class="logo" src="http://www.seaside.st/logo.jpeg"/>'.
	^ component
]

{ #category : 'examples' }
LuiImageExamples >> seasideImageComponent [
	<gtExample>
	| component |
	component := (LuiImage named: 'logo')
					cssClass: LuiCssClassesMap / #logo;
					title: 'Seas Monmouth';
					altText: 'The Seas Monmouth logo';
					url: self currentSystem fileLibraryClass / #favicon.	
	self assert: component title equals: 'Seas Monmouth'.
	self assert: component altText equals: 'The Seas Monmouth logo'.
	self assert: component url printString equals: ('/files/<1s>/favicon' expandMacrosWith: self currentSystem fileLibraryClass name).
	self assert: component cssClassesString equals: 'logo'.
	self assertRendered: component equals: ('%<img alt="The Seas Monmouth logo" data-name="logo" data-StClass="LuiImage" title="Seas Monmouth" class="logo" src="/files/<1s>/favicon"/>'  expandMacrosWith: self currentSystem fileLibraryClass name).
	^ component
]
