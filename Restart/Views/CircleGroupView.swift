    //
    //  CircleGroupView.swift
    //  Restart
    //
    //  Created by Bülent TÜRÜDÜ on 18.08.2025.
    //

    import SwiftUI

    // MARK: - [+] BEGIN: CircleGroupView ------------------------->
    struct CircleGroupView: View {

        // MARK: - [+] PROPERTY ------------------------->
        var ShapeColor: Color
        var ShapeOpacity: Double
        //-- [-] END: PROPERTY ------------------------->

        // MARK: - [+] BODY ------------------------->
        var body: some View {
            ZStack {
                Circle()
                    .stroke(ShapeColor.opacity(ShapeOpacity), lineWidth: 40)
                    .frame(width: 260, height: 260)

                Circle()
                    .stroke(ShapeColor.opacity(ShapeOpacity), lineWidth: 80)
                    .frame(width: 200, height: 200)
            }
        }
        //-- [-] END: BODY ------------------------->
    }

    // MARK: - [+] PREVIEW ------------------------->
    #Preview {
        CircleGroupView(ShapeColor: .blue, ShapeOpacity: 0.2)
    }
    //-- [-] END: PREVIEW ------------------------->
