//
//  ColomsView.swift
//  Path
//
//  Created by Vladislav Kuznetsov on 25. 10. 2025..
//

import SwiftUI

struct ColomsView: View {
    @Binding var start: Bool
    
    var body: some View {
        GeometryReader { geometry in
            let width = geometry.size.width
            let height = geometry.size.height
            let size = min(width, height)
            let nearline = size * 0.1
            let farline = size * 0.9
            
            HStack {
                Path { path in
                    path.move(to: CGPoint(x: nearline, y: nearline))
                    path.addLine(to: CGPoint(x: nearline * 2, y: nearline * 2))
                    path.addLine(to: CGPoint(x: nearline * 2, y: farline))
                    path.addLine(to: CGPoint(x: nearline, y: farline - nearline))
                }
                .offset(y: start ? 0 : height - 1100)
                .animation(.default, value: start)
                .scaleEffect(x: 3, y: 1, anchor: .center)
                
                Path { path in
                    path.move(to: CGPoint(x: nearline, y: nearline))
                    path.addLine(to: CGPoint(x: nearline * 2, y: nearline * 2))
                    path.addLine(to: CGPoint(x: nearline * 2, y: farline))
                    path.addLine(to: CGPoint(x: nearline, y: farline))
                }
                .offset(y: start ? 0 : height + 1100)
                .animation(.default, value: start)
                .scaleEffect(x: 3, y: 1, anchor: .center)
                
                Path { path in
                    path.move(to: CGPoint(x: nearline, y: nearline))
                    path.addLine(to: CGPoint(x: nearline * 2, y: nearline * 2))
                    path.addLine(to: CGPoint(x: nearline * 2, y: farline - nearline))
                    path.addLine(to: CGPoint(x: nearline, y: farline))
                }
                .offset(y: start ? 0 : height - 1100)
                .animation(.default, value: start)
                .scaleEffect(x: 3, y: 1, anchor: .center)
            }
            .padding()
            .foregroundStyle(.red)
            .contentShape(Rectangle())
            .onTapGesture {
                start.toggle()
            }
        }
    }
}


#Preview {
    ColomsView(start: .constant(false))
        .frame(width: 400, height: 400)
}
