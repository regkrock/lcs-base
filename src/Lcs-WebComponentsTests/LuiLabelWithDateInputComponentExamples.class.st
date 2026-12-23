Class {
	#name : 'LuiLabelWithDateInputComponentExamples',
	#superclass : 'LuiSeasideComponentExamples',
	#category : 'Lcs-WebComponentsTests-Examples',
	#package : 'Lcs-WebComponentsTests',
	#tag : 'Examples'
}

{ #category : 'examples' }
LuiLabelWithDateInputComponentExamples >> dateOfBirthComponent [
	<gtExample>
	<after: #clearUnitOfWork>
	| component person date labelComponent inputComponent |
	self ensureCurrentSystemIsPrototypeSystem.
	date := Date newDay: 1 month: 1 year: 2000.
	person := LxxPerson new.
	person dateOfBirth: date.
	self assert: (person slotDefinitionNamed: 'dateOfBirth') required.
	component := LuiLabelWithInputComponent onSlotNamed: 'dateOfBirth' model: person.
	self assert: component componentName equals: 'dateOfBirthLabelAndInput'.
	self assert: component inputComponent isRequired.

	labelComponent := component labelComponent.
	self assert: labelComponent text equals: 'Date of Birth'.
	self assert: (labelComponent isKindOf: LuiLabel).

	inputComponent := component inputComponent.
	self assert: inputComponent valueAccessor slotName equals: 'dateOfBirth'.
	self assert: inputComponent displayValue equals: date yyyymmdd.
	self assert: (inputComponent isKindOf: LuiDateInput).
	self assert: labelComponent for equals: inputComponent componentId.

	^ component
]

{ #category : 'examples' }
LuiLabelWithDateInputComponentExamples >> dateOfBirthOutOfRange [
	<gtExample>
	<after: #clearUnitOfWork>
	| component inputComponent |
	component := self dateOfBirthComponent.

	inputComponent := component inputComponent.
	inputComponent handleCallbackValue: (Date today subtractDays: (200 * 365)) yyyymmdd.

	^ component
]

{ #category : 'examples' }
LuiLabelWithDateInputComponentExamples >> expectedHtml: maxDate minDate: minDate [
	^ '%<div data-name="dateOfBirthLabelAndInput" data-StClass="LuiLabelWithInputComponent" class="labelAndInputRow">%<label id="202059686" data-name="dateOfBirthLabel" data-StClass="LuiLabel" for="18420954" class="inputFieldLabel">Date of Birth%</label>%<div id="3719675" data-name="dateOfBirthInputWrapper" data-StClass="LuiFormInputWrapper" class="fieldInputWrapper">%<input id="18420954" data-name="dateOfBirth" data-StClass="LuiDateInput" required class="inputField" max="<1s>" min="<2s>" onchange="if(document.getElementById(18420954).checkValidity()){$.ajax({&quot;dataType&quot;:&quot;script&quot;,&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;1&quot;,&quot;2=&quot;+encodeURIComponent($(&quot;#18420954&quot;).val())].join(&quot;&amp;&quot;),&quot;success&quot;:function(){$(&quot;#3719675&quot;).load(&quot;/&quot;,&quot;3&quot;)}})}" oninvalid="event.preventDefault();$(&quot;#2124921&quot;).text(&quot;Please enter a date between <2s> and <1s>.&quot;).removeClass(&quot;hideErrorMessage&quot;).addClass(&quot;showErrorMessage&quot;);" value="2000-01-01" type="date"/>%</div>%<div id="2124921" data-name="errorMessage" data-StClass="LuiInputErrorMessage" class="inputErrorMessage hideErrorMessage">%</div>%</div>'
		expandMacrosWith: maxDate yyyymmdd
		with: minDate yyyymmdd
]

{ #category : 'examples' }
LuiLabelWithDateInputComponentExamples >> newLabelWithInputComponent [
	<gtExample>
	| component |
	component := LuiLabelWithInputComponent named: 'xxxx'.
	self assert: component hasNoComponents.
	^ component
]

{ #category : 'examples' }
LuiLabelWithDateInputComponentExamples >> renderedDateOfBirthComponent [
	<gtExample>
	| expectedHtml minDate maxDate component |
	component := self dateOfBirthComponent.
	maxDate := Date today.
	minDate := Date
			newDay: maxDate dayOfMonth
			month: maxDate monthIndex
			year: maxDate year - 120.
	expectedHtml := self expectedHtml: maxDate minDate: minDate.
	self assertRendered: component equals: expectedHtml.
	^ component
]
