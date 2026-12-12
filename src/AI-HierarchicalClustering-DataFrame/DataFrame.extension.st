Extension { #name : 'DataFrame' }

{ #category : '*AI-HierarchicalClustering-DataFrame' }
DataFrame >> initializeDistanceSquareFor: anAIDistanceSquare [
	" Initialize anAIDistanceSquare matrix using the receiver's contents "

	anAIDistanceSquare initializeFromDataFrame: self
]
