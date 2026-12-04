Class {
	#name : 'LuiPrototypeStandardPageLayoutTemplate',
	#superclass : 'LuiStandardPageLayoutTemplate',
	#category : 'Lcs-WebComponents-Core',
	#package : 'Lcs-WebComponents',
	#tag : 'Core'
}

{ #category : 'components - definition' }
LuiPrototypeStandardPageLayoutTemplate >> brandComponentDefinition [
	^ super brandComponentDefinition
		brandName: '';
		yourself
]

{ #category : 'as yet unclassified' }
LuiPrototypeStandardPageLayoutTemplate >> homeMenuItemComponentDefinition [
	| item |
	^ (item := LuiMenuItem named: 'homeMenuItem')
		cssClass: LuiCssClassesMap / #navItem;
		bePushButtonType;
		buttonLabel: 'Home';
		buttonOnClickExecute: [ item rootComponent switchToHomePresenter ]
			update: [ item rootComponent currentSwitchableComponent ]
			update: [ item rootComponent navigationBar ];
		title: 'Home Menu Item';
		yourself
]

{ #category : 'as yet unclassified' }
LuiPrototypeStandardPageLayoutTemplate >> navigationMenuDefinition [
	^ super navigationMenuDefinition
		addComponent: self homeMenuItemComponentDefinition;
		addComponent: self signInMenuItemComponentDefinition;
		"addComponent: self contactSubenuComponentDefinition;
		addComponent: self aboutContactItemDefinition;
		addComponent: self socialMediaBarComponentDefinition;"
		yourself
]

{ #category : 'as yet unclassified' }
LuiPrototypeStandardPageLayoutTemplate >> signInMenuItemComponentDefinition [
	| item |
	^ (item := LuiMenuItem named: 'signInMenuItem')
		bePushButtonType;
		buttonLabel: 'Sign In';
		buttonOnClickExecute: [
				item currentUser isGuestUser 
					ifTrue: [ item rootComponent switchMainComponentTo: self signInPresenterDefinition ]
					ifFalse: [ item rootComponent signOutCurrentUser] ]
			update: [ item rootComponent currentSwitchableComponent ]
			update: [ item rootComponent navigationBar ];
		title: 'Sign In Menu Item';
		yourself
]

{ #category : 'components - definition' }
LuiPrototypeStandardPageLayoutTemplate >> signInPresenterDefinition [
	^ (LuiDiv named: 'signInPresenter')
		cssClass: LuiCssClassesMap / #signInWrapper;
		addComponent: (LuiSignInPresenter named: 'signInPresenterDetails' model: LcsSignInProcess new);
		yourself
	"^ LuiSignInPresenter named: 'signInPresenter' model: LcsSignInProcess new"
]
