//
//  ContentView.swift
//  Path
//
//  Created by Vladislav Kuznetsov on 19. 10. 2025..
//

import SwiftUI

struct ContentView: View {
    @State private var start = false
    
    var body: some View {
        HStack {
            ZStack {
                ColomsView(start: $start)
                ApexLogoView(start: $start)
                    .frame(width: 300, height: 300)
            }
        }
        .onTapGesture {
            start.toggle()
        }
        .padding(10)
        .frame(width: 400, height: 400)
    }
}

#Preview {
    ContentView()
}
