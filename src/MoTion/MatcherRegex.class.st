"
I match a regular expression against a String or Symbol, or against each String or Symbol of a collection.

The regex is searched anywhere in the value (use ^ and $ to match the whole value). Each occurrence produces its own context, with the matched text bound to #matchedWithRegEx.

Create me with String>>#asRegexMatcher:
```
ClassA % {
   #property <=> 'get\s+.*' asRegexMatcher.
}
```
"
Class {
	#name : 'MatcherRegex',
	#superclass : 'MatcherLiteral',
	#category : 'MoTion-matcher',
	#package : 'MoTion',
	#tag : 'matcher'
}

{ #category : 'instance creation' }
MatcherRegex class >> of: aString [
	^ self new value: aString
]

{ #category : 'matching' }
MatcherRegex >> match: aNewValue withContext: aContext [
	"Search the regex in aNewValue (a String or Symbol), or in every String or Symbol of aNewValue if it is a collection. Each occurrence gives a copy of aContext marked as a match, with the matched text bound to #matchedWithRegEx. Without any occurrence, aContext is returned marked as not matching."

	| candidates regex contexts |
	aNewValue isString
		ifTrue: [ candidates := { aNewValue } ]
		ifFalse: [
			aNewValue isCollection ifFalse: [
				aContext isMatch: false.
				^ { aContext } ].
			candidates := aNewValue select: [ :each | each isString ] ].
	regex := value asRegex.
	contexts := OrderedCollection new.
	aContext isMatch: true.
	candidates do: [ :each |
		(regex matchesIn: each asString) do: [ :eachMatch |
			| newContext |
			newContext := aContext copy.
			newContext bindings at: #matchedWithRegEx put: eachMatch.
			contexts add: newContext ] ].
	contexts ifEmpty: [
		aContext isMatch: false.
		^ { aContext } ].
	^ contexts
]
