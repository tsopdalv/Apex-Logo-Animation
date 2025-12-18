//
//  CatView.swift
//  Path
//
//  Created by Vladislav Kuznetsov on 19. 10. 2025..
//

import SwiftUI

struct ApexLogoView: View {
    @Binding var start: Bool
    
    var body: some View {
        GeometryReader { geometry in
            let width = geometry.size.width
            let height = geometry.size.height
            let size = min(width, height)
            let middle = size / 2
            let nearline = size * 0.1
            let farline = size * 0.9
            
            Path { path in
                path.move(to: CGPoint(x: middle, y: nearline))
                path.addLine(to: CGPoint(x: farline, y: farline))
                path.addLine(to: CGPoint(x: farline - nearline, y: farline + nearline))
                path.addLine(to: CGPoint(x: middle + nearline, y: farline - nearline))
                path.addLine(to: CGPoint(x: middle + nearline * 2, y: farline - nearline))
                path.addLine(to: CGPoint(x: middle, y: nearline * 4))
            }
            .fill(Color(.black))
            .opacity(start ? 1 : 0)
            .animation(.bouncy(duration: 2.5), value: start)
            
            Path { path in
                path.move(to: CGPoint(x: middle, y: nearline))
                path.addLine(to: CGPoint(x: farline, y: farline))
                path.addLine(to: CGPoint(x: farline - nearline, y: farline + nearline))
                path.addLine(to: CGPoint(x: middle + nearline, y: farline - nearline))
                path.addLine(to: CGPoint(x: middle + nearline * 2, y: farline - nearline))
                path.addLine(to: CGPoint(x: middle, y: nearline * 4))
            }
            .fill(Color(.black))
            .scaleEffect(x: -1)
            .opacity(start ? 1 : 0)
            .animation(.bouncy(duration: 2.5), value: start)
        }
        .contentShape(Rectangle())
        .onTapGesture {
            start.toggle()
        }
    }
}

#Preview {
    ApexLogoView(start: .constant(false))
        .frame(width: 350, height: 350)
}
