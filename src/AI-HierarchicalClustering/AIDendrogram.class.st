"
Copyright (c), 2004-2007 Adrian Kuhn. This class is part of Hapax. Hapax is distributed under BSD License, see package comment.
"
Class {
	#name : 'AIDendrogram',
	#superclass : 'Collection',
	#instVars : [
		'parent',
		'depth'
	],
	#category : 'AI-HierarchicalClustering-Dendrogram',
	#package : 'AI-HierarchicalClustering',
	#tag : 'Dendrogram'
}

{ #category : 'examples' }
AIDendrogram class >> exampleAvgLinkageFromNumbers [
	<example>
	
	self exampleFromNumbersWithLinkage: #averageLinkage 

]

{ #category : 'examples' }
AIDendrogram class >> exampleAvgLinkageFromPoints [
	<example>
	
	self exampleFromPointsWithLinkage: #averageLinkage 

]

{ #category : 'examples' }
AIDendrogram class >> exampleCentroidLinkageFromPoints [
	<example>
	
	self exampleFromPointsWithLinkage: #centroid 

]

{ #category : 'examples' }
AIDendrogram class >> exampleCompleteLinkageFromPoints [
	<example>
	
	self exampleFromPointsWithLinkage: #completeLinkage

]

{ #category : 'examples' }
AIDendrogram class >> exampleFromNumbersWithLinkage: aSelector [
	<example>
	
	| clusty |

	clusty := AIClusterEngine with: self sampleNumbers.
	clusty perform: #hierarchicalClusteringUsing: with: aSelector.
	clusty plotDendrogram

]

{ #category : 'examples' }
AIDendrogram class >> exampleFromPointsWithLinkage: aSelector [
	<example>
	
	| clusty |

	clusty := AIClusterEngine with: self samplePoints.
	clusty perform: #hierarchicalClusteringUsing: with: aSelector.
	clusty plotDendrogram

]

{ #category : 'examples' }
AIDendrogram class >> exampleMeanLinkageFromPoints [
	<example>
	
	self exampleFromPointsWithLinkage: #meanLinkage 

]

{ #category : 'examples' }
AIDendrogram class >> exampleSingleLinkageFromPoints [
	<example>
	
	self exampleFromPointsWithLinkage: #singleLinkage.

]

{ #category : 'examples' }
AIDendrogram class >> exampleWardsFromPoints [
	<example>
	
	self exampleFromPointsWithLinkage: #wardsMethod 

]

{ #category : 'examples' }
AIDendrogram class >> sampleNumbers [
	" Answer a <Collection> of sample Numbers for examples "

	^ #(1 2 3 5 11 12 15 21 22 23 25 31 32 35 41 42 43 45 47).

]

{ #category : 'examples' }
AIDendrogram class >> samplePoints [
	" Answer a <Collection> of sample points for examples "

	^ { 
		0.670 		@ -2.428 .
		-0.970 	@ -0.916 . 
		1.203 		@ -0.039 .
		-1.989 	@  0.361 .
		-2.237  	@ -0.096 . 
		0.812 		@ -2.422 
		}.
]

{ #category : 'instance creation' }
AIDendrogram class >> with: anElement [
	
	^AIDendrogramLeaf with: anElement
]

{ #category : 'adding' }
AIDendrogram >> add: newObject [
	
	self shouldNotImplement
]

{ #category : 'break into clusters' }
AIDendrogram >> breakAtThreshold: aNumber [
	
	| candidates |
	candidates := (self nodes select: [:each | each threshold < aNumber])
		, self leaves.
	^candidates reject: [:each | candidates includes: each parent]
]

{ #category : 'break into clusters' }
AIDendrogram >> breakInto: numberOfClusters [
	
	| all candidates |
	"all := self nodes reverseSort: #threshold."
	all := self nodes sort: [:a :b | b threshold <= a threshold].
	candidates := IdentitySet with: all first.
	all
		do:
			[:each | 
			candidates remove: each.
			candidates add: each left.
			candidates add: each right.
			candidates size >= numberOfClusters ifTrue: [^candidates asArray]]
]

{ #category : 'accessing' }
AIDendrogram >> depthFactor [

	^ 20
]

{ #category : 'seriation' }
AIDendrogram >> dist: dendrogram [
	
	| sum |
	sum := AIAccumulator sum.
	self elements
		cross: dendrogram elements
		do: [:a :b | sum add: (a dist: b)].
	^sum average
]

{ #category : 'enumerating' }
AIDendrogram >> do: aBlock [
	
	self elementsDo: aBlock
]

{ #category : 'accessing' }
AIDendrogram >> elements [
	
	| stream |
	stream := Array new writeStream.
	self elementsDo: [:each | stream nextPut: each].
	^stream contents
]

{ #category : 'enumerating' }
AIDendrogram >> elementsDo: aBlock [
	
	^self subclassResponsibility
]

{ #category : 'accessing' }
AIDendrogram >> heightFactor [

	^ 3
]

{ #category : 'accessing' }
AIDendrogram >> index [
	
	^self isRoot
		ifTrue: [1]
		ifFalse:
			[self isLeft
				ifTrue: [self parent index]
				ifFalse: [self parent index + self parent left size]]
]

{ #category : 'testing' }
AIDendrogram >> isLeaf [

	^ false
]

{ #category : 'testing' }
AIDendrogram >> isLeft [
	
	^self parent left == self
]

{ #category : 'testing' }
AIDendrogram >> isNode [

	^ false
]

{ #category : 'testing' }
AIDendrogram >> isRight [
	
	^self parent right == self
]

{ #category : 'testing' }
AIDendrogram >> isRoot [
	^ parent isNil
]

{ #category : 'accessing' }
AIDendrogram >> leaves [
	
	| stream |
	stream := Array new writeStream.
	self leavesDo: [:each | stream nextPut: each].
	^stream contents
]

{ #category : 'enumerating' }
AIDendrogram >> leavesDo: aBlock [
	
	^self subclassResponsibility
]

{ #category : 'accessing' }
AIDendrogram >> left [
	
	^self subclassResponsibility
]

{ #category : 'instance creation' }
AIDendrogram >> merge: dendrogram at: threshold [
	
	^AIDendrogramNode with: self with: dendrogram at: threshold
]

{ #category : 'accessing' }
AIDendrogram >> nodes [
	
	| stream |
	stream := Array new writeStream.
	self nodesDo: [:each | stream nextPut: each].
	^stream contents
]

{ #category : 'enumerating' }
AIDendrogram >> nodesDo: aBlock [
	
	^self subclassResponsibility
]

{ #category : 'seriation' }
AIDendrogram >> orderLeafs [
	
	^self subclassResponsibility
]

{ #category : 'accessing' }
AIDendrogram >> parent [
	
	^parent
]

{ #category : 'accessing' }
AIDendrogram >> parent: anObject [
	parent := anObject
]

{ #category : 'removing' }
AIDendrogram >> remove: oldObject ifAbsent: anExceptionBlock [
	
	self shouldNotImplement
]

{ #category : 'accessing' }
AIDendrogram >> right [
	
	^self subclassResponsibility
]

{ #category : 'accessing' }
AIDendrogram >> size [
	
	^self subclassResponsibility
]

{ #category : 'private' }
AIDendrogram >> species [
	
	^OrderedCollection
]

{ #category : 'seriation' }
AIDendrogram >> swap [
	
	^self subclassResponsibility
]

{ #category : 'accessing' }
AIDendrogram >> threshold [
	
	^self subclassResponsibility
]
