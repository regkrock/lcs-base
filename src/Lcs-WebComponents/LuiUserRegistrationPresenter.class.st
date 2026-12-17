Class {
	#name : 'LuiUserRegistrationPresenter',
	#superclass : 'LuiPresenter',
	#category : 'Lcs-WebComponents-Core',
	#package : 'Lcs-WebComponents',
	#tag : 'Core'
}

{ #category : 'building' }
LuiUserRegistrationPresenter >> buildComponents [
	self cssClass: LuiCssClassesMap / #signInForm.
	self 
		addComponent: ((LuiDiv named: 'registerMessage')
			cssClass: LuiCssClassesMap / #signinText;
			text: 'Registering with SEAS Monmouth';
			yourself);
		addComponent: ((LuiLabelWithInputComponent onSlotNamed: 'userId' model: self model)
				beVerticalDisplay;
				autocomplete: 'userId';
				yourself);
		addComponent: ((LuiLabelWithInputComponent onSlotNamed: 'password' model: self model)
				beVerticalDisplay;
				beNewPasswordAutocomplete;
				yourself);
		addComponent: ((LuiLabelWithInputComponent onSlotNamed: 'confirmPassword' model: self model)
				beVerticalDisplay;
				beNewPasswordAutocomplete;
				yourself);
		addComponent: ((LuiLabelWithInputComponent onSlotNamed: 'firstName' model: self model)
				beVerticalDisplay;
				yourself);
		addComponent: ((LuiLabelWithInputComponent onSlotNamed: 'familyName' model: self model)
				beVerticalDisplay;
				yourself);
		addComponent: ((LuiLabelWithInputComponent onSlotNamed: 'dateOfBirth' model: self model)
				beVerticalDisplay;
				yourself);		
		addComponent: ((LuiLabelWithInputComponent onSlotNamed: 'email' model: self model)
				beVerticalDisplay;
				yourself);
		addComponent: ((LuiLabelWithInputComponent onSlotNamed: 'phoneNumber' model: self model)
				beVerticalDisplay;
				yourself);
		addComponent: (LuiErrorMessage named: 'registrationError');
		addComponent: ((LuiSignInButton new)
				label: 'Register';
				serializeForm;
				onClick: [
						[ self registerUser] 
							on: LcsSigninError 
							do: [ :s |
								(self componentNamed: 'registrationError') showError: s.
							]. 
							] 
					updateComponents: { 
						[ self rootComponent mainForm currentSwitchableComponent ].
						[ self rootComponent navigationBar ] };
				yourself).
	^ self
]

{ #category : 'building' }
LuiUserRegistrationPresenter >> registerUser [
	[ self model registerUser ifTrue: [ self rootComponent switchToHomePresenter ] ]
		on: LcsError
		do: [ :s | s return: nil ].
]
