//
//  CardView.swift
//  Dragon night
//
//  Created by IOS DEV on 05/06/26.
//
import SwiftUI

struct CardView: View {

    let card: Card

    var body: some View {

        VStack(spacing: 10) {

            Text(card.topText)

            Image(systemName: card.icon)
                .font(.title)

            Text(card.bottomText)
        }
        .font(.caption)
        .fontWeight(.bold)
        .padding()
        .frame(width: 160)
        .background(Color(.systemBackground))
        .cornerRadius(12)
    }
}
