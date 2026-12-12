Extension { #name : 'AIDistanceSquare' }

{ #category : '*AI-HierarchicalClustering-DataFrame' }
AIDistanceSquare >> initializeFromDataFrame: aDataFrame [
	" Private - Read items from aCollection and set the receiver's lower triangular items applying the distance formula between vectors in the data frame."

	items := aDataFrame.
	partialColumns doWithIndex: [ :vector :column | 
		vector putWithIndex: [ : row |
			self distanceBlock
					value: ((aDataFrame at: column) values) asVector
					value: ((aDataFrame at: row) values) asVector ] ]


]
