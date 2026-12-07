Class {
	#name : 'LcsLoginProcessExamples',
	#superclass : 'LcsExamples',
	#category : 'Lcs-BaseTests-Examples',
	#package : 'Lcs-BaseTests',
	#tag : 'Examples'
}

{ #category : 'examples' }
LcsLoginProcessExamples >> signInSuperuser [
	<gtExample>
	| process |
	self ensureCurrentSystemIsPrototypeSystem.
	(self currentSystem currentUser isGuestUser)
		ifFalse: [ self currentSystem currentUser: self currentSystem guestuser ].
	process := LcsSignInProcess new.
	self assert: process userId isEmpty.
	self assert: process password isEmpty.
	process userId: 'superuser'.
	process password: 'R0binhood$'.
	process signInUser.
	self assert: self currentSystem currentUser isSuperUser
]
