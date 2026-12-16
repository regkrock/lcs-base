Class {
	#name : 'LuiCheckboxExamples',
	#superclass : 'LuiSeasideComponentExamples',
	#category : 'Lcs-WebComponentsTests-Examples',
	#package : 'Lcs-WebComponentsTests',
	#tag : 'Examples'
}

{ #category : 'examples' }
LuiCheckboxExamples >> checkboxOnBooleanSlot [
	<gtExample>
	<after: #clearUnitOfWork>
	| component expectedHtml person |
	LcsApplicationEnvironment ensureCurrentSystemIsPrototypeSystem.
	person := LxxPersonExamples new johnFreeman.
	expectedHtml := ''.
	component := LuiCheckbox onSlotNamed: 'hasRedHair' model: person.
	^ component

]

{ #category : 'examples' }
LuiCheckboxExamples >> checkboxOnBooleanSlotWhereBooleanIsTrue [
	<gtExample>
	<after: #clearUnitOfWork>
	| component expectedHtml person |
	LcsApplicationEnvironment ensureCurrentSystemIsPrototypeSystem.
	person := LxxPersonExamples new johnFreeman.
	person hasRedHair: true.
	self assert: person hasRedHair.
	expectedHtml := ''.
	component := LuiCheckbox onSlotNamed: 'hasRedHair' model: person.
	^ component

]

{ #category : 'examples' }
LuiCheckboxExamples >> checkedCheckboxWithNoValue [
	<gtExample>
	| component expectedHtml |
	expectedHtml := '<input id="183886232" data-name="xxxx" data-StClass="LuiCheckbox" class="inputField" name="1" onchange="if(document.getElementById(183886232).checkValidity()){$.ajax({&quot;dataType&quot;:&quot;script&quot;,&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;2&quot;,&quot;3=&quot;+encodeURIComponent($(&quot;#183886232&quot;).val())].join(&quot;&amp;&quot;),&quot;success&quot;:function(){$(&quot;#nil&quot;).load(&quot;/&quot;,&quot;4&quot;)}})}" checked type="checkbox"/><input name="5" type="hidden"/>'.
	component := LuiCheckbox named: 'xxxx' model: true.
	self wrapComponent: component.
	self assertRendered: component equals: expectedHtml.
	^ component
]

{ #category : 'examples' }
LuiCheckboxExamples >> checkedCheckboxWithValue [
	<gtExample>
	| component expectedHtml |
	expectedHtml := '<input id="183886232" data-name="xxxx" data-StClass="LuiCheckbox" class="inputField" name="1" onchange="if(document.getElementById(183886232).checkValidity()){$.ajax({&quot;dataType&quot;:&quot;script&quot;,&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;2&quot;,&quot;3=&quot;+encodeURIComponent($(&quot;#183886232&quot;).val())].join(&quot;&amp;&quot;),&quot;success&quot;:function(){$(&quot;#nil&quot;).load(&quot;/&quot;,&quot;4&quot;)}})}" checked type="checkbox"/><input name="5" type="hidden"/>'.
	component := LuiCheckbox named: 'xxxx' model: true.
	self wrapComponent: component.
	component model: true.
	self assertRendered: component equals: expectedHtml.
	^ component
]

{ #category : 'examples' }
LuiCheckboxExamples >> newComponent [
	<gtExample>
	| component |
	component := LuiCheckbox named: 'xxxx'.
	self assert: component hasNoComponents.
	self assert: component componentName equals: 'xxxx'.
	"self assert: component cssClassesString equals: 'inputField'."
	self assert: component valueAccessor class name equals: LuiSmalltalkObjectAccessor name.
	self assert: component valueAccessor parent equals: component.
	self assert: component valueAccessor model equals: nil.
	self assert: component valueAccessor contents equals: nil.
	self assert: component displayValue equals: 'off'.
	self assert: (component componentDecorations dependentComponents includes: component).
	self assert: component text isNil.
	^ component
]

{ #category : 'examples' }
LuiCheckboxExamples >> newComponentHtml [
	<gtExample>
	| component expectedHtml |
	component := self newComponent.
	self wrapComponent: component.
	expectedHtml := '<input id="183886232" data-name="xxxx" data-StClass="LuiCheckbox" class="inputField" name="1" onchange="if(document.getElementById(183886232).checkValidity()){$.ajax({&quot;dataType&quot;:&quot;script&quot;,&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;2&quot;,&quot;3=&quot;+encodeURIComponent($(&quot;#183886232&quot;).val())].join(&quot;&amp;&quot;),&quot;success&quot;:function(){$(&quot;#nil&quot;).load(&quot;/&quot;,&quot;4&quot;)}})}" type="checkbox"/><input name="5" type="hidden"/>'.
	self assertRendered: component equals: expectedHtml.
	^ component

]

{ #category : 'examples' }
LuiCheckboxExamples >> newResponsiveNavigationMenuCheckboxComponent [
	<gtExample>
	| component |
	component := LuiResponsiveNavigationMenuCheckbox named: 'xxxx'.
	self assert: component hasNoComponents.
	self assert: component componentName equals: 'xxxx'.
	self assert: component valueAccessor class name equals: LuiSmalltalkObjectAccessor name.
	self assert: component valueAccessor parent equals: component.
	self assert: component valueAccessor model equals: nil.
	self assert: component valueAccessor contents equals: nil.
	self assert: component displayValue equals: 'off'.
	self assert: (component componentDecorations dependentComponents includes: component).
	self assert: component text equals: ''.
	^ component
]

{ #category : 'examples' }
LuiCheckboxExamples >> uncheckedCheckboxWithNoValue [
	<gtExample>
	| component expectedHtml |
	expectedHtml := '<input data-name="xxxx" data-StClass="LuiCheckbox" name="xxxx" type="checkbox"/>'.
	component := self newComponent.
	component model: false.
	self assert: component model equals: false.
	^ component

]

{ #category : 'examples' }
LuiCheckboxExamples >> uncheckedCheckboxWithValue [
	<gtExample>
	| component expectedHtml |
	expectedHtml := '<input id="183886232" data-name="xxxx" data-StClass="LuiCheckbox" class="inputField" name="1" onchange="if(document.getElementById(183886232).checkValidity()){$.ajax({&quot;dataType&quot;:&quot;script&quot;,&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;2&quot;,&quot;3=&quot;+encodeURIComponent($(&quot;#183886232&quot;).val())].join(&quot;&amp;&quot;),&quot;success&quot;:function(){$(&quot;#nil&quot;).load(&quot;/&quot;,&quot;4&quot;)}})}" type="checkbox"/><input name="5" type="hidden"/>'.
	component := self newComponent.
	self wrapComponent: component.
	component model: false.
	self assert: component model equals: false.
	component text: 'Label'.
	self assertRendered: component equals: expectedHtml.
	^ component

]

{ #category : 'examples' }
LuiCheckboxExamples >> uncheckedResponsiveNavigationMenuCheckbox [
	<gtExample>
	| component expectedHtml |
	expectedHtml := '<input id="183886232" data-name="xxxx" data-StClass="LuiResponsiveNavigationMenuCheckbox" class="menu-toggle" name="1" type="checkbox"/><input name="2" type="hidden"/>'.
	component := self newResponsiveNavigationMenuCheckboxComponent.
	component model: false.
	self assert: component model equals: false.
	self wrapComponent: component.
	self assertRendered: component equals: expectedHtml.
	^ component

]
