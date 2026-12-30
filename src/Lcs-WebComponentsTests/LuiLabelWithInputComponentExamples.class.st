Class {
	#name : 'LuiLabelWithInputComponentExamples',
	#superclass : 'LuiSeasideComponentExamples',
	#instVars : [
		'slotDefinition'
	],
	#category : 'Lcs-WebComponentsTests-Examples',
	#package : 'Lcs-WebComponentsTests',
	#tag : 'Examples'
}

{ #category : 'tear down' }
LuiLabelWithInputComponentExamples >> clearUnitOfWork [
	super clearUnitOfWork.
	slotDefinition notNil ifTrue: [
		slotDefinition removeProperty: 'tooltip' ]
]

{ #category : 'private' }
LuiLabelWithInputComponentExamples >> expectedMainSkillsAsRadioButtonsGroupHtml [
	^ '<div data-name="mainSkillRadioLabelAndInput" data-StClass="LuiLabelWithInputComponent" class="labelAndInputRow"><label id="61110836" data-name="mainSkillRadioLabel" data-StClass="LuiLabel" for="148477983" class="inputFieldLabel">Main Skill</label><div id="241949185" data-name="mainSkillRadioInputWrapper" data-StClass="LuiFormInputWrapper" class="fieldInputWrapper"><div id="148477983" data-name="mainSkillRadio" data-StClass="LuiRadioButtonsGroup" required class="radioButtons"><input id="211882161" data-name="mainSkillRadio_1" data-StClass="LuiRadioButton" name="mainSkillRadio" onchange="$.ajax({&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;1&quot;,&quot;2=&quot;+encodeURIComponent($(&quot;#211882161&quot;).val())].join(&quot;&amp;&quot;),&quot;success&quot;:function(){$(&quot;#241949185&quot;).load(&quot;/&quot;,&quot;3&quot;)}})" value="1" type="radio"/><label id="170844912" data-name="mainSkillRadio_1_label" data-StClass="LuiLabel" for="211882161">Skill 1</label><input id="213546686" data-name="mainSkillRadio_2" data-StClass="LuiRadioButton" name="mainSkillRadio" onchange="$.ajax({&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;4&quot;,&quot;5=&quot;+encodeURIComponent($(&quot;#213546686&quot;).val())].join(&quot;&amp;&quot;),&quot;success&quot;:function(){$(&quot;#241949185&quot;).load(&quot;/&quot;,&quot;6&quot;)}})" value="2" type="radio"/><label id="143086677" data-name="mainSkillRadio_2_label" data-StClass="LuiLabel" for="213546686">Skill 2</label><input id="215211211" data-name="mainSkillRadio_3" data-StClass="LuiRadioButton" name="mainSkillRadio" onchange="$.ajax({&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;7&quot;,&quot;8=&quot;+encodeURIComponent($(&quot;#215211211&quot;).val())].join(&quot;&amp;&quot;),&quot;success&quot;:function(){$(&quot;#241949185&quot;).load(&quot;/&quot;,&quot;9&quot;)}})" value="3" type="radio"/><label id="115328442" data-name="mainSkillRadio_3_label" data-StClass="LuiLabel" for="215211211">Skill 3</label><input id="216875736" data-name="mainSkillRadio_4" data-StClass="LuiRadioButton" name="mainSkillRadio" onchange="$.ajax({&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;10&quot;,&quot;11=&quot;+encodeURIComponent($(&quot;#216875736&quot;).val())].join(&quot;&amp;&quot;),&quot;success&quot;:function(){$(&quot;#241949185&quot;).load(&quot;/&quot;,&quot;12&quot;)}})" checked value="unknown" type="radio"/><label id="87570207" data-name="mainSkillRadio_4_label" data-StClass="LuiLabel" for="216875736">unknown</label></div></div><div id="115210448" data-name="errorMessage" data-StClass="LuiInputErrorMessage" class="inputErrorMessage hideErrorMessage"></div></div>'
]

{ #category : 'private' }
LuiLabelWithInputComponentExamples >> expectedMainSkillsAsRadioGroupHtml [
	^'<div data-name="mainSkillRadioLabelAndInput" data-StClass="LuiLabelWithInputComponent" class="labelAndInputRow"><label id="61110836" data-name="mainSkillRadioLabel" data-StClass="LuiLabel" for="148477983" class="inputFieldLabel">Main Skill</label><div id="241949185" data-name="mainSkillRadioInputWrapper" data-StClass="LuiFormInputWrapper" class="fieldInputWrapper"><div id="148477983" data-name="mainSkillRadio" data-StClass="LuiRadioButtons" required class="radioButtons"><input name="1" id="148477983_1" value="1" type="radio"/><label id="148477983_1_Label" for="148477983_1">Skill 1</label><input name="1" id="148477983_2" value="2" type="radio"/><label id="148477983_2_Label" for="148477983_2">Skill 2</label><input name="1" id="148477983_3" value="3" type="radio"/><label id="148477983_3_Label" for="148477983_3">Skill 3</label><input name="1" id="148477983_4" checked value="4" type="radio"/><label id="148477983_4_Label" for="148477983_4">unknown</label></div></div><div id="115210448" data-name="errorMessage" data-StClass="LuiInputErrorMessage" class="inputErrorMessage hideErrorMessage"></div></div>'
]

{ #category : 'private' }
LuiLabelWithInputComponentExamples >> expectedPasswordGroupHtml [
	^ '<div data-name="passwordLabelAndInput" data-StClass="LuiLabelWithInputComponent" class="labelAndInputRow"><label id="72440380" data-name="passwordLabel" data-StClass="LuiLabel" for="197102574" class="inputFieldLabel">Password</label><div id="71550249" data-name="passwordInputWrapper" data-StClass="LuiFormInputWrapper" class="fieldInputWrapper"><div id="128357292" data-name="passwordWrapper" data-StClass="LuiPasswordInputWrapper" class="passwordWrapper"><input id="197102574" data-name="password" data-StClass="LuiPasswordInput" placeholder="Password" required pattern="(?=.*\d)(?=.*[A-Z])(?=.*[^A-Za-z0-9]).{8,}" class="inputField" oninvalid="event.preventDefault();$(&quot;214277520&quot;).text(&quot;In error - needs to be implemented in more detail&quot;).removeClass(&quot;hideErrorMessage&quot;).addClass(&quot;showErrorMessage&quot;);" minlength="8" onchange="if(document.getElementById(&quot;197102574&quot;).checkValidity()){$.ajax({&quot;dataType&quot;:&quot;script&quot;,&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;1&quot;,&quot;2=&quot;+encodeURIComponent($(&quot;#197102574&quot;).val())].join(&quot;&amp;&quot;)})}" value="" type="password"/><button id="267742190" data-name="eyeButton" data-StClass="LuiVisibilityButton" type="button" class="togglePassword" aria-label="Show password" onclick="$(this).toggleClass(&quot;isVisible&quot;);$(&quot;#197102574&quot;).attr(&quot;type&quot;,document.getElementById(197102574).type === &quot;password&quot; ? &quot;text&quot; : &quot;password&quot;)"><img alt="" id="210440314" data-name="visibilityIcon" data-StClass="LuiImage" class="visibilityOn" src="/files/LcsPrototypeFileLibrary/visibility.svg"/><img alt="" id="2150093" data-name="visibilityOffIcon" data-StClass="LuiImage" class="visibilityOff" src="/files/LcsPrototypeFileLibrary/visibilityoff.svg"/></button></div></div><div id="214277520" data-name="errorMessage" data-StClass="LuiInputErrorMessage" class="inputErrorMessage hideErrorMessage"></div></div>'
]

{ #category : 'private' }
LuiLabelWithInputComponentExamples >> expectedPasswordGroupWithTooltipHtml [
	^ '<div id="253130298" data-name="passwordLabelAndInput" data-StClass="LuiLabelWithInputComponent" class="labelAndInputRow"><label id="9642132" data-name="passwordLabel" data-StClass="LuiLabel" for="235716166" class="inputFieldLabel">Password</label><div id="17030625" data-name="passwordInputWrapper" data-StClass="LuiFormInputWrapper" class="fieldInputWrapper"><div id="130005604" data-name="passwordWrapper" data-StClass="LuiPasswordInputWrapper" class="passwordWrapper"><input id="235716166" data-name="password" data-StClass="LuiPasswordInput" placeholder="Password" required pattern="(?=.*\d)(?=.*[A-Z])(?=.*[^A-Za-z0-9]).{8,}" class="inputField" oninvalid="event.preventDefault();$(&quot;76644168&quot;).text(&quot;In error - needs to be implemented in more detail&quot;).removeClass(&quot;hideErrorMessage&quot;).addClass(&quot;showErrorMessage&quot;);" minlength="8" onchange="if(document.getElementById(&quot;235716166&quot;).checkValidity()){$.ajax({&quot;dataType&quot;:&quot;script&quot;,&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;1&quot;,&quot;2=&quot;+encodeURIComponent($(&quot;#235716166&quot;).val())].join(&quot;&amp;&quot;)})}" value="" type="password"/><button id="176687718" data-name="eyeButton" data-StClass="LuiVisibilityButton" type="button" class="togglePassword" aria-label="Show password" onclick="$(this).toggleClass(&quot;isVisible&quot;);$(&quot;#235716166&quot;).attr(&quot;type&quot;,document.getElementById(235716166).type === &quot;password&quot; ? &quot;text&quot; : &quot;password&quot;)"><img alt="" id="253638866" data-name="visibilityIcon" data-StClass="LuiImage" class="visibilityOn" src="/files/LcsPrototypeFileLibrary/visibility.svg"/><img alt="" id="141736453" data-name="visibilityOffIcon" data-StClass="LuiImage" class="visibilityOff" src="/files/LcsPrototypeFileLibrary/visibilityoff.svg"/></button></div><button id="96633631" data-name="tooltipButton" data-StClass="LuiTooltipButton" aria-label="More information" class="informationButton" style="anchor-name: --96633631Anchor" type="button" popovertarget="246604843">i</button><div id="246604843" data-name="popover" data-StClass="LuiTooltipPopover" popover="auto" style="position-anchor: --96633631Anchor" class="tooltip" role="tooltip">asdfasdfsdfas</div></div><div id="76644168" data-name="errorMessage" data-StClass="LuiInputErrorMessage" class="inputErrorMessage hideErrorMessage"></div></div>'
]

{ #category : 'private' }
LuiLabelWithInputComponentExamples >> expectedUserIdGroupWithPopoverHtml [
^ '<div data-name="userIdLabelAndInput" data-StClass="LuiLabelWithInputComponent" class="labelAndInputRow"><label id="74767630" data-name="userIdLabel" data-StClass="LuiLabel" for="64765410" class="inputFieldLabel">User Id</label><div id="53810179" data-name="userIdInputWrapper" data-StClass="LuiFormInputWrapper" class="fieldInputWrapper"><input id="64765410" data-name="userId" data-StClass="LuiTextInput" required placeholder="User Id" class="inputField" minlength="3" onchange="if(document.getElementById(64765410).checkValidity()){$.ajax({&quot;dataType&quot;:&quot;script&quot;,&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;1&quot;,&quot;2=&quot;+encodeURIComponent($(&quot;#64765410&quot;).val())].join(&quot;&amp;&quot;),&quot;success&quot;:function(){$(&quot;#53810179&quot;).load(&quot;/&quot;,&quot;3&quot;)}})}" oninvalid="event.preventDefault();$(&quot;#407441&quot;).text(&quot;In error - needs to be implemented in more detail&quot;).removeClass(&quot;hideErrorMessage&quot;).addClass(&quot;showErrorMessage&quot;);" value="" type="text"/><button id="204351473" data-name="tooltipButton" data-StClass="LuiTooltipButton" aria-label="More information" class="informationButton" style="anchor-name: --204351473Anchor" type="button" popovertarget="54320781">i</button><div id="54320781" data-name="popover" data-StClass="LuiTooltipPopover" popover="auto" style="position-anchor: --204351473Anchor" class="tooltip" role="tooltip">Create a user id. It must be at least 3 characters long and it must be unique to the system.</div></div><div id="407441" data-name="errorMessage" data-StClass="LuiInputErrorMessage" class="inputErrorMessage hideErrorMessage"></div></div>'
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
	^'<div data-name="hasRedHairLabelAndInput" data-StClass="LuiLabelWithInputComponent" class="labelAndInputRow"><label id="23086076" data-name="hasRedHairLabel" data-StClass="LuiLabel" for="194345987"></label><div id="173260265" data-name="hasRedHairInputWrapper" data-StClass="LuiFormInputWrapper" class="fieldInputWrapper"><div id="194345987" data-name="hasRedHair" data-StClass="LuiCheckboxAndLabel" class="radioButtonAndLabel"><input id="238504293" data-name="hasRedHair" data-StClass="LuiCheckbox" class="inputField" onchange="if(document.getElementById(238504293).checkValidity()){$.ajax({&quot;dataType&quot;:&quot;script&quot;,&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;1&quot;,&quot;2=&quot;+encodeURIComponent($(&quot;#238504293&quot;).val())].join(&quot;&amp;&quot;),&quot;success&quot;:function(){$(&quot;#194345987&quot;).load(&quot;/&quot;,&quot;3&quot;)}})}" type="checkbox"/><label id="165885041" data-name="hasRedHairLabel" data-StClass="LuiLabel" for="238504293">Has Red Hair</label></div></div></div>'
]

{ #category : 'private' }
LuiLabelWithInputComponentExamples >> htmlForLastNameInputComponent [
	<gtExample>
	| expectedHtml|
	expectedHtml := '<input id="266954037" data-name="lastName" data-StClass="LuiTextInput" placeholder="Last Name" class="inputField" autocomplete="lastName" onchange="if(document.getElementById(266954037).checkValidity()){$.ajax({&quot;dataType&quot;:&quot;script&quot;,&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;1&quot;,&quot;2=&quot;+encodeURIComponent($(&quot;#266954037&quot;).val())].join(&quot;&amp;&quot;),&quot;success&quot;:function(){$(&quot;#111473293&quot;).load(&quot;/&quot;,&quot;3&quot;)}})}" oninvalid="event.preventDefault();$(&quot;#67142554&quot;).text(&quot;In error - needs to be implemented in more detail&quot;).removeClass(&quot;hideErrorMessage&quot;).addClass(&quot;showErrorMessage&quot;);" value="Smith" type="text"/>'.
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
	expectedHtml := '<div data-name="lastNameLabelAndInput" data-StClass="LuiLabelWithInputComponent" class="labelAndInputRow"><label id="1052112" data-name="lastNameLabel" data-StClass="LuiLabel" for="266954037" class="inputFieldLabel">Last Name</label><div id="111473293" data-name="lastNameInputWrapper" data-StClass="LuiFormInputWrapper" class="fieldInputWrapper"><input id="266954037" data-name="lastName" data-StClass="LuiTextInput" placeholder="Last Name" class="inputField" autocomplete="lastName" onchange="if(document.getElementById(266954037).checkValidity()){$.ajax({&quot;dataType&quot;:&quot;script&quot;,&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;1&quot;,&quot;2=&quot;+encodeURIComponent($(&quot;#266954037&quot;).val())].join(&quot;&amp;&quot;),&quot;success&quot;:function(){$(&quot;#111473293&quot;).load(&quot;/&quot;,&quot;3&quot;)}})}" oninvalid="event.preventDefault();$(&quot;#67142554&quot;).text(&quot;In error - needs to be implemented in more detail&quot;).removeClass(&quot;hideErrorMessage&quot;).addClass(&quot;showErrorMessage&quot;);" value="Smith" type="text"/></div><div id="67142554" data-name="errorMessage" data-StClass="LuiInputErrorMessage" class="inputErrorMessage hideErrorMessage"></div></div>'.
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

{ #category : 'private' }
LuiLabelWithInputComponentExamples >> lastNameLabelWithInputComponentHtml [
	^ '<div data-name="lastNameLabelAndInput" data-StClass="LuiLabelWithInputComponent" class="labelAndInputRow"><label id="1052112" data-name="lastNameLabel" data-StClass="LuiLabel" for="266954037" class="inputFieldLabel">Last Name</label><div id="111473293" data-name="lastNameInputWrapper" data-StClass="LuiFormInputWrapper" class="fieldInputWrapper"><input id="266954037" data-name="lastName" data-StClass="LuiTextInput" placeholder="Last Name" class="inputField" autocomplete="lastName" onchange="if(document.getElementById(266954037).checkValidity()){$.ajax({&quot;dataType&quot;:&quot;script&quot;,&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;1&quot;,&quot;2=&quot;+encodeURIComponent($(&quot;#266954037&quot;).val())].join(&quot;&amp;&quot;),&quot;success&quot;:function(){$(&quot;#111473293&quot;).load(&quot;/&quot;,&quot;3&quot;)}})}" oninvalid="event.preventDefault();$(&quot;#67142554&quot;).text(&quot;In error - needs to be implemented in more detail&quot;).removeClass(&quot;hideErrorMessage&quot;).addClass(&quot;showErrorMessage&quot;);" value="Smith" type="text"/></div><div id="67142554" data-name="errorMessage" data-StClass="LuiInputErrorMessage" class="inputErrorMessage hideErrorMessage"></div></div>'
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
LuiLabelWithInputComponentExamples >> mainSkillsAsSelectWithInputComponent [
	<gtExample>
	<after: #clearUnitOfWork>
	| component person inputComponent labelComponent|
	self ensureCurrentSystemIsPrototypeSystem.

	person := LxxPerson new.
	"LuiSelectExamples>>#selectForMainSkill"
	component := LuiLabelWithInputComponent 
			onSlot: (person slotDefinitionNamed: 'mainSkill') 
			model: person
			widgetClass: LuiSelect
			inputComponentName: 'mainSkillSelect'.
	self assert: component componentName equals: 'mainSkillSelectLabelAndInput'.

	inputComponent := component inputComponent.
	self assert: inputComponent notNil.
	labelComponent := component labelComponent.
	self assert: labelComponent notNil.
	"self assertRendered: component equals: self expectedMainSkillsAsRadioButtonsGroupHtml."
	^ component
]

{ #category : 'examples' }
LuiLabelWithInputComponentExamples >> passwordLabelWithInputAndTooltipComponent [
	<gtExample>
	<after: #clearUnitOfWork>
	| passwordLabelWithInputComponent model passwordInputComponent labelComponent errorMessageComponent passwordInputWrapperComponent |
	self ensureCurrentSystemIsPrototypeSystem.
	model := LcsSignInProcess new.
	slotDefinition := model slotDefinitionNamed: 'password'.
	self assert: slotDefinition hasTooltip not.
	slotDefinition tooltip: 'asdfasdfsdfas'.
	self assert: slotDefinition hasTooltip.
	passwordLabelWithInputComponent := LuiLabelWithInputComponent onSlot: slotDefinition model: model.
	self wrapComponent: passwordLabelWithInputComponent.
	self assert: passwordLabelWithInputComponent components size equals: 3.
	self assert: passwordLabelWithInputComponent componentName equals: 'passwordLabelAndInput'.

	labelComponent := passwordLabelWithInputComponent labelComponent.
	self assert: labelComponent notNil.
	self assert: labelComponent componentName equals: 'passwordLabel'.
	self assert: labelComponent text equals: 'Password'.
	self assert: labelComponent model equals: model.

	passwordInputWrapperComponent := (passwordLabelWithInputComponent orderedComponents at: 2).
	self assert: passwordInputWrapperComponent notNil.
	self assert: passwordInputWrapperComponent componentName equals: 'passwordInputWrapper'.
	self assert: passwordInputWrapperComponent inputComponentName equals: 'password'.
	self assert: passwordInputWrapperComponent inputComponent componentName equals: 'password'. 
	self assert: passwordInputWrapperComponent popoverComponent notNil.
	self assert: passwordInputWrapperComponent tooltipButton notNil.
	self assert: passwordInputWrapperComponent tooltipButton popovertarget equals: passwordInputWrapperComponent popoverComponent componentId.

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

	self assertRendered: passwordLabelWithInputComponent equals: self expectedPasswordGroupWithTooltipHtml.

	^ passwordLabelWithInputComponent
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

{ #category : 'examples' }
LuiLabelWithInputComponentExamples >> userIdLabelWithInputComponent [
	<gtExample>
	<after: #clearUnitOfWork>
	| userIdLabelWithInputComponent model userIdInputComponent labelComponent errorMessageComponent userIdSlotDefinition|
	self ensureCurrentSystemIsPrototypeSystem.
	model := LcsUserRegistrationProcess new.
	userIdSlotDefinition := model slotDefinitionNamed: 'userId'.
	self assert: userIdSlotDefinition hasTooltip.
	userIdLabelWithInputComponent := LuiLabelWithInputComponent onSlot: userIdSlotDefinition model: model.

	self assert: userIdLabelWithInputComponent componentName equals: 'userIdLabelAndInput'.

	labelComponent :=  userIdLabelWithInputComponent labelComponent.
	self assert: labelComponent notNil.
	self assert: labelComponent componentName equals: 'userIdLabel'.
	self assert: labelComponent text equals: 'User Id'.
	self assert: labelComponent model equals: model.

	userIdInputComponent := userIdLabelWithInputComponent inputComponent.
	self assert: userIdInputComponent notNil.
	self assert: labelComponent for equals: userIdInputComponent componentId.
	self assert: userIdInputComponent componentName equals: 'userId'.
	self assert: userIdInputComponent valueAccessor slotName equals: 'userId'.
	self assert: userIdInputComponent displayValue equals: ''.
	self assert: userIdInputComponent model equals: model.

	errorMessageComponent := userIdLabelWithInputComponent errorMessageComponent.
	self assert: errorMessageComponent componentName equals: 'errorMessage'.
	self assert: errorMessageComponent text isNil.

	self assertRendered: userIdLabelWithInputComponent equals: self expectedUserIdGroupWithPopoverHtml.

	^ userIdLabelWithInputComponent
]
