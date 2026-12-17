Class {
	#name : 'LuiLabelWithInputComponentExamples',
	#superclass : 'LuiSeasideComponentExamples',
	#category : 'Lcs-WebComponentsTests-Examples',
	#package : 'Lcs-WebComponentsTests',
	#tag : 'Examples'
}

{ #category : 'private' }
LuiLabelWithInputComponentExamples >> expectedMainSkillsAsRadioButtonsGroupHtml [
	^ '<div data-name="mainSkillRadioLabelAndInput" data-StClass="LuiLabelWithInputComponent" class="labelAndInputRow"><label id="61110836" data-name="mainSkillRadioLabel" data-StClass="LuiLabel" for="236842500" class="inputFieldLabel">Main Skill</label><div id="236842500" data-name="mainSkillRadio" data-StClass="LuiRadioButtonsGroup" required class="radioButtons"><input id="189978514" data-name="mainSkillRadio_1" data-StClass="LuiRadioButton" name="mainSkillRadio" onchange="$.ajax({&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;1&quot;,&quot;2=&quot;+encodeURIComponent($(&quot;#189978514&quot;).val())].join(&quot;&amp;&quot;),&quot;success&quot;:function(){$(&quot;#nil&quot;).load(&quot;/&quot;,&quot;3&quot;)}})" value="1" type="radio"/><label id="103306633" data-name="mainSkillRadio_1_label" data-StClass="LuiLabel" for="189978514">Skill 1</label><input id="191643039" data-name="mainSkillRadio_2" data-StClass="LuiRadioButton" name="mainSkillRadio" onchange="$.ajax({&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;4&quot;,&quot;5=&quot;+encodeURIComponent($(&quot;#191643039&quot;).val())].join(&quot;&amp;&quot;),&quot;success&quot;:function(){$(&quot;#nil&quot;).load(&quot;/&quot;,&quot;6&quot;)}})" value="2" type="radio"/><label id="75548398" data-name="mainSkillRadio_2_label" data-StClass="LuiLabel" for="191643039">Skill 2</label><input id="193307564" data-name="mainSkillRadio_3" data-StClass="LuiRadioButton" name="mainSkillRadio" onchange="$.ajax({&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;7&quot;,&quot;8=&quot;+encodeURIComponent($(&quot;#193307564&quot;).val())].join(&quot;&amp;&quot;),&quot;success&quot;:function(){$(&quot;#nil&quot;).load(&quot;/&quot;,&quot;9&quot;)}})" value="3" type="radio"/><label id="47790163" data-name="mainSkillRadio_3_label" data-StClass="LuiLabel" for="193307564">Skill 3</label><input id="194972089" data-name="mainSkillRadio_4" data-StClass="LuiRadioButton" name="mainSkillRadio" onchange="$.ajax({&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;10&quot;,&quot;11=&quot;+encodeURIComponent($(&quot;#194972089&quot;).val())].join(&quot;&amp;&quot;),&quot;success&quot;:function(){$(&quot;#nil&quot;).load(&quot;/&quot;,&quot;12&quot;)}})" checked value="unknown" type="radio"/><label id="20031928" data-name="mainSkillRadio_4_label" data-StClass="LuiLabel" for="194972089">unknown</label></div><div id="115210448" data-name="errorMessage" data-StClass="LuiInputErrorMessage" class="inputErrorMessage hideErrorMessage"></div></div>'
]

{ #category : 'private' }
LuiLabelWithInputComponentExamples >> expectedMainSkillsAsRadioGroupHtml [
	^'<div data-name="mainSkillRadioLabelAndInput" data-StClass="LuiLabelWithInputComponent" class="labelAndInputRow"><label id="61110836" data-name="mainSkillRadioLabel" data-StClass="LuiLabel" for="236842500" class="inputFieldLabel">Main Skill</label><div id="236842500" data-name="mainSkillRadio" data-StClass="LuiRadioButtons" required class="radioButtons"><input name="1" id="236842500_1" value="1" type="radio"/><label id="236842500_1_Label" for="236842500_1">Skill 1</label><input name="1" id="236842500_2" value="2" type="radio"/><label id="236842500_2_Label" for="236842500_2">Skill 2</label><input name="1" id="236842500_3" value="3" type="radio"/><label id="236842500_3_Label" for="236842500_3">Skill 3</label><input name="1" id="236842500_4" checked value="4" type="radio"/><label id="236842500_4_Label" for="236842500_4">unknown</label></div><div id="115210448" data-name="errorMessage" data-StClass="LuiInputErrorMessage" class="inputErrorMessage hideErrorMessage"></div></div>'
]

{ #category : 'examples' }
LuiLabelWithInputComponentExamples >> expectedPasswordGroupHtml [
	^ '<div data-name="passwordLabelAndInput" data-StClass="LuiLabelWithInputComponent" class="labelAndInputRow"><label id="72440380" data-name="passwordLabel" data-StClass="LuiLabel" for="106104935" class="inputFieldLabel">Password</label><div id="71550249" data-name="passwordInputWrapper" data-StClass="LuiPasswordInputWrapper" class="passwordWrapper"><input id="106104935" data-name="password" data-StClass="LuiPasswordInput" placeholder="Password" required pattern="(?=.*\d)(?=.*[A-Z])(?=.*[^A-Za-z0-9]).{8,}" minlength="8" class="inputField" onchange="if(document.getElementById(106104935).checkValidity()){$.ajax({&quot;dataType&quot;:&quot;script&quot;,&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;1&quot;,&quot;2=&quot;+encodeURIComponent($(&quot;#106104935&quot;).val())].join(&quot;&amp;&quot;)})}" oninvalid="event.preventDefault();$(&quot;#214277520&quot;).text(&quot;In error - needs to be implemented in more detail&quot;).removeClass(&quot;hideErrorMessage&quot;).addClass(&quot;showErrorMessage&quot;);" value="" type="password"/><button id="81523731" data-name="eyeButton" data-StClass="LuiVisibilityButton" type="button" class="togglePassword" aria-label="Show password" onclick="$(this).toggleClass(&quot;isVisible&quot;);$(&quot;#106104935&quot;).attr(&quot;type&quot;,document.getElementById(106104935).type === &quot;password&quot; ? &quot;text&quot; : &quot;password&quot;)"><img alt="" id="129077043" data-name="visibilityIcon" data-StClass="LuiImage" class="visibilityOn" src="/files/LcsPrototypeFileLibrary/visibility.svg"/><img alt="" id="138201722" data-name="visibilityOffIcon" data-StClass="LuiImage" class="visibilityOff" src="/files/LcsPrototypeFileLibrary/visibilityoff.svg"/></button></div><div id="214277520" data-name="errorMessage" data-StClass="LuiInputErrorMessage" class="inputErrorMessage hideErrorMessage"></div></div>'
]

{ #category : 'examples' }
LuiLabelWithInputComponentExamples >> hasRedHairBooleanAsCheckboxWithEmptyLabelComponent [
	<gtExample>
	<after: #clearUnitOfWork>
	| component person inputComponent labelComponent|
	self ensureCurrentSystemIsPrototypeSystem.

	person := LxxPerson new.
	
	component := 
		LuiLabelWithInputComponent 
			onSlotNamed: 'hasRedHair'
			model: person
			widgetClass: LuiCheckboxAndLabel.

	self assert: component componentName
			equals: 'hasRedHairLabelAndInput'.
	self assert: component labelComponentName 
			equals: 'hasRedHairLabel'.
	self assert: component inputComponentName
			equals: 'hasRedHair'.

	self assert: component hasLabelComponent.
	labelComponent := component labelComponent.
	self assert: labelComponent notNil.

	self assert: component hasInputComponent.
	inputComponent := component inputComponent.
	self assert: inputComponent notNil.
	self assert: inputComponent inputComponent notNil.
	self assert: inputComponent labelComponent notNil.
	
	self assertRendered: component equals: self hasRedHairBooleanExpectedHtml.
	^ component
]

{ #category : 'private' }
LuiLabelWithInputComponentExamples >> hasRedHairBooleanExpectedHtml [
	^'<div data-name="hasRedHairLabelAndInput" data-StClass="LuiLabelWithInputComponent" class="labelAndInputRow"><label id="23086076" data-name="hasRedHairLabel" data-StClass="LuiLabel" for="95789676"></label><div id="95789676" data-name="hasRedHair" data-StClass="LuiCheckboxAndLabel" class="radioButtonAndLabel"><input id="47342114" data-name="hasRedHair" data-StClass="LuiCheckbox" class="inputField" onchange="if(document.getElementById(47342114).checkValidity()){$.ajax({&quot;dataType&quot;:&quot;script&quot;,&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;1&quot;,&quot;2=&quot;+encodeURIComponent($(&quot;#47342114&quot;).val())].join(&quot;&amp;&quot;),&quot;success&quot;:function(){$(&quot;#95789676&quot;).load(&quot;/&quot;,&quot;3&quot;)}})}" type="checkbox"/><label id="155752730" data-name="hasRedHairLabel" data-StClass="LuiLabel" for="47342114">Has Red Hair</label></div></div>'
]

{ #category : 'examples' }
LuiLabelWithInputComponentExamples >> htmlForLastNameInputComponent [
	<gtExample>
	| expectedHtml|
	expectedHtml := '<input id="17819216" data-name="lastName" data-StClass="LuiTextInput" placeholder="Last Name" class="inputField" autocomplete="lastName" onchange="if(document.getElementById(17819216).checkValidity()){$.ajax({&quot;dataType&quot;:&quot;script&quot;,&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;1&quot;,&quot;2=&quot;+encodeURIComponent($(&quot;#17819216&quot;).val())].join(&quot;&amp;&quot;),&quot;success&quot;:function(){$(&quot;#nil&quot;).load(&quot;/&quot;,&quot;3&quot;)}})}" oninvalid="event.preventDefault();$(&quot;#67142554&quot;).text(&quot;In error - needs to be implemented in more detail&quot;).removeClass(&quot;hideErrorMessage&quot;).addClass(&quot;showErrorMessage&quot;);" value="Smith" type="text"/>'.
	^ self assertRendered: self lastNameLabelWithInputComponent inputComponent equals: expectedHtml
]

{ #category : 'examples' }
LuiLabelWithInputComponentExamples >> htmlForLastNameLabel [
	<gtExample>
	| labelAndInputComponent |
	labelAndInputComponent := self lastNameLabelWithInputComponent.
	^ self
		assertRendered: labelAndInputComponent labelComponent
		equals: '<label id="1052112" data-name="lastNameLabel" data-StClass="LuiLabel" for="', labelAndInputComponent inputComponent componentId ,'" class="inputFieldLabel">Last Name</label>'
]

{ #category : 'examples' }
LuiLabelWithInputComponentExamples >> htmlForLastNameWithInLabelAndInputComponent [
	<gtExample>
	| expectedHtml|
	expectedHtml := '<div data-name="lastNameLabelAndInput" data-StClass="LuiLabelWithInputComponent" class="labelAndInputRow"><label id="1052112" data-name="lastNameLabel" data-StClass="LuiLabel" for="17819216" class="inputFieldLabel">Last Name</label><input id="17819216" data-name="lastName" data-StClass="LuiTextInput" placeholder="Last Name" class="inputField" autocomplete="lastName" onchange="if(document.getElementById(17819216).checkValidity()){$.ajax({&quot;dataType&quot;:&quot;script&quot;,&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;1&quot;,&quot;2=&quot;+encodeURIComponent($(&quot;#17819216&quot;).val())].join(&quot;&amp;&quot;),&quot;success&quot;:function(){$(&quot;#nil&quot;).load(&quot;/&quot;,&quot;3&quot;)}})}" oninvalid="event.preventDefault();$(&quot;#67142554&quot;).text(&quot;In error - needs to be implemented in more detail&quot;).removeClass(&quot;hideErrorMessage&quot;).addClass(&quot;showErrorMessage&quot;);" value="Smith" type="text"/><div id="67142554" data-name="errorMessage" data-StClass="LuiInputErrorMessage" class="inputErrorMessage hideErrorMessage"></div></div>'.
	^ self assertRendered: self lastNameLabelWithInputComponent equals: expectedHtml
]

{ #category : 'examples' }
LuiLabelWithInputComponentExamples >> lastNameLabelWithInputComponent [
	<gtExample>
	<after: #clearUnitOfWork>
	| component person inputComponent labelComponent|
	self ensureCurrentSystemIsPrototypeSystem.
	person := LxxPerson new.
	person dateOfBirth: (Date newDay: 1 month: 1 year: 2000).
	person lastName: 'Smith'.
	component := (LuiLabelWithInputComponent onSlot: LxxPerson lastNameSlotDefinition model: person)
					autocomplete: 'lastName';
					yourself.
	self assert: person lastName equals: 'Smith'.
	self assert: component componentName equals: 'lastNameLabelAndInput'.

	inputComponent := component inputComponent.
	self assert: inputComponent notNil.
	labelComponent := component labelComponent.
	self assert: labelComponent notNil.

	self assert: inputComponent componentName equals: 'lastName'.
	self assert: inputComponent valueAccessor slotName equals: 'lastName'.
	self assert: inputComponent displayValue equals: 'Smith'.
	self assert: inputComponent model equals: person.
	self assert: labelComponent componentName equals: 'lastNameLabel'.
	self assert: labelComponent text equals: 'Last Name'.
	self assert: labelComponent model equals: person.
	self assert: labelComponent for equals: inputComponent componentId.
	self assertRendered: component equals: self lastNameLabelWithInputComponentHtml.
	^ component
]

{ #category : 'examples' }
LuiLabelWithInputComponentExamples >> lastNameLabelWithInputComponentHtml [
	^ '<div data-name="lastNameLabelAndInput" data-StClass="LuiLabelWithInputComponent" class="labelAndInputRow"><label id="1052112" data-name="lastNameLabel" data-StClass="LuiLabel" for="17819216" class="inputFieldLabel">Last Name</label><input id="17819216" data-name="lastName" data-StClass="LuiTextInput" placeholder="Last Name" class="inputField" autocomplete="lastName" onchange="if(document.getElementById(17819216).checkValidity()){$.ajax({&quot;dataType&quot;:&quot;script&quot;,&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;1&quot;,&quot;2=&quot;+encodeURIComponent($(&quot;#17819216&quot;).val())].join(&quot;&amp;&quot;),&quot;success&quot;:function(){$(&quot;#nil&quot;).load(&quot;/&quot;,&quot;3&quot;)}})}" oninvalid="event.preventDefault();$(&quot;#67142554&quot;).text(&quot;In error - needs to be implemented in more detail&quot;).removeClass(&quot;hideErrorMessage&quot;).addClass(&quot;showErrorMessage&quot;);" value="Smith" type="text"/><div id="67142554" data-name="errorMessage" data-StClass="LuiInputErrorMessage" class="inputErrorMessage hideErrorMessage"></div></div>'
]

{ #category : 'examples' }
LuiLabelWithInputComponentExamples >> mainSkillsAsRadioButtonsGroupWithInputComponent [
	<gtExample>
	<after: #clearUnitOfWork>
	| component person inputComponent labelComponent|
	self ensureCurrentSystemIsPrototypeSystem.

	person := LxxPerson new.
	
	component := LuiLabelWithInputComponent 
			onSlot: (person slotDefinitionNamed: 'mainSkill') 
			model: person
			widgetClass: LuiRadioButtonsGroup
			inputComponentName: 'mainSkillRadio'.
	self assert: component componentName equals: 'mainSkillRadioLabelAndInput'.

	inputComponent := component inputComponent.
	self assert: inputComponent notNil.
	labelComponent := component labelComponent.
	self assert: labelComponent notNil.
	self assertRendered: component equals: self expectedMainSkillsAsRadioButtonsGroupHtml.
	^ component
]

{ #category : 'examples' }
LuiLabelWithInputComponentExamples >> mainSkillsAsRadioGroupWithInputComponent [
	<gtExample>
	<after: #clearUnitOfWork>
	| component person inputComponent labelComponent|
	self ensureCurrentSystemIsPrototypeSystem.

	person := LxxPerson new.
	
	component := LuiLabelWithInputComponent 
			onSlot: (person slotDefinitionNamed: 'mainSkill') 
			model: person
			widgetClass: LuiRadioButtons
			inputComponentName: 'mainSkillRadio'.
	self assert: component componentName equals: 'mainSkillRadioLabelAndInput'.

	inputComponent := component inputComponent.
	self assert: inputComponent notNil.
	labelComponent := component labelComponent.
	self assert: labelComponent notNil.
	self assertRendered: component equals: self expectedMainSkillsAsRadioGroupHtml.
	^ component
]

{ #category : 'examples' }
LuiLabelWithInputComponentExamples >> passwordLabelWithInputComponent [
	<gtExample>
	<after: #clearUnitOfWork>
	| passwordLabelWithInputComponent model passwordInputComponent labelComponent errorMessageComponent|
	self ensureCurrentSystemIsPrototypeSystem.
	model := LcsSignInProcess new.
	passwordLabelWithInputComponent := LuiLabelWithInputComponent onSlot: LcsSignInProcess passwordSlotDefinition model: model.
	self assert: passwordLabelWithInputComponent componentName equals: 'passwordLabelAndInput'.

	labelComponent := passwordLabelWithInputComponent labelComponent.
	self assert: labelComponent notNil.
	self assert: labelComponent componentName equals: 'passwordLabel'.
	self assert: labelComponent text equals: 'Password'.
	self assert: labelComponent model equals: model.

	passwordInputComponent := passwordLabelWithInputComponent inputComponent.
	self assert: passwordInputComponent notNil.
	self assert: labelComponent for equals: passwordInputComponent componentId.
	self assert: passwordInputComponent componentName equals: 'password'.
	self assert: passwordInputComponent valueAccessor slotName equals: 'password'.
	self assert: passwordInputComponent displayValue equals: ''.
	self assert: passwordInputComponent model equals: model.

	errorMessageComponent := passwordLabelWithInputComponent errorMessageComponent.
	self assert: errorMessageComponent componentName equals: 'errorMessage'.
	self assert: errorMessageComponent text isNil.

	self assertRendered: passwordLabelWithInputComponent equals: self expectedPasswordGroupHtml.

	^ passwordLabelWithInputComponent
]

{ #category : 'examples' }
LuiLabelWithInputComponentExamples >> properlyFormedComponent [
	<gtExample>
	| component |
	component := LuiLabelWithInputComponent named: 'xxxx'.
	self assert: component hasNoComponents description: 'Label and Input are only created with the onSlot: method'.
	^ component
]
