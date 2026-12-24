//
//  MatchMarkers.swift
//  CS193 Lecture 1
//
//  Created by Adam Schaust on 12/24/26.
//

import SwiftUI

struct MatchMarkers: View {
    var matches: [Match]
    
    var body: some View {
        HStack{
            VStack{
                matchMarker(peg: 0)
                matchMarker(peg: 1)
            }
            VStack{
                matchMarker(peg: 2)
                matchMarker(peg: 3)
            }
        }
    }
    
    func matchMarker(peg: Int) -> some View {
        let exactCount: Int = matches.count(where: {match in match == .exact})
        let foundCount: Int = matches.count(where: {match in match != .nomatch})
        return Circle()
            .fill(exactCount > peg ? Color.primary : Color.clear)
            .strokeBorder(foundCount > peg ? Color.primary : Color.clear, lineWidth: 2).aspectRatio(1, contentMode: .fit)
    }
}

enum Match {
    case nomatch
    case exact
    case inexact
}

#Preview {
    MatchMarkers(matches: [])
}
