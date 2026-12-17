//
//  SourceDetailsComponents.swift
//  AltStore
//
//  Created by Riley Testut on 3/16/23.
//  Copyright © 2023 Riley Testut. All rights reserved.
//

@preconcurrency import UIKit





class PlaceholderCollectionReusableView: UICollectionReusableView
{
    let placeholderView: PlaceholderView
    
    override init(frame: CGRect)
    {
        self.placeholderView = PlaceholderView(frame: .zero)
        self.placeholderView.activityIndicatorView.style = .medium
        
        super.init(frame: frame)
        
        self.addSubview(self.placeholderView, pinningEdgesWith: .zero)
        
        NSLayoutConstraint.activate([
            self.placeholderView.stackView.topAnchor.constraint(equalTo: self.placeholderView.topAnchor),
            self.placeholderView.stackView.bottomAnchor.constraint(equalTo: self.placeholderView.bottomAnchor),
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
