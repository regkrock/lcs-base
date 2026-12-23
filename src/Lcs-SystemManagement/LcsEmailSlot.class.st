Class {
	#name : 'LcsEmailSlot',
	#superclass : 'LcsStringSlot',
	#category : 'Lcs-SystemManagement-Slot',
	#package : 'Lcs-SystemManagement',
	#tag : 'Slot'
}

{ #category : 'initialize' }
LcsEmailSlot >> emailRegexPattern [
	"This pattern is from https://regex-snippets.com/email. Raw string is in next comment.
	"
	"^(?!\.)(?!.*\.\.)(?!.*\.@)[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@(?!-)[a-zA-Z0-9-]+(?<!-)(?:\.[a-zA-Z0-9-]+(?<!-))*\.[a-zA-Z]{2,}$"
	"| stream |
	stream := WriteStream on: String new.
	^ stream 
		nextPutAll: '(?!\.)(?!.*\.\.)(?!.*\.@)[a-zA-Z0-9.!#$%&';
		nextPut: $';
		nextPutAll: '*+/=?^_`{|}~-]+@(?!-)[a-zA-Z0-9-]+(?<!-)(?:\.[a-zA-Z0-9-]+(?<!-))*\.[a-zA-Z]{2,}';
		contents"
	^ '[a-zA-Z0-9]{1,}@[a-zA-Z0-9]{1,}\.[a-zA-Z0-9]{1,}'
]

{ #category : 'initialize' }
LcsEmailSlot >> initialize [
	super initialize.
	self 
		slotName: 'email';
		required: true;
		addValidationRuleBlock: [ :value :parentDomainObject :oldValue | value isEmpty or: [value matchesRegex: self pattern ]]
			description: 'Invalid email'
			errorMessage: 'Malformed email address';
		pattern: self emailRegexPattern;
		beAllowInitialNull

]
