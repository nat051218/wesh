//
//  LottieView.swift
//  Wesh
//
//  Created by natalee chen on 05/12/2025.
//

import Lottie
import SwiftUI

struct LottieView: UIViewRepresentable { //UIViewRepresentable = put a UIKit view inside SwiftUI
    let name: String
    
    func makeUIView(context: Context) -> LottieAnimationView {
        let view = LottieAnimationView(name: name)
        view.loopMode = .loop //repeat forever
        view.play()
        return view
    }
    
    func updateUIView(_ uiView: LottieAnimationView, context: Context) { //nothing changes based on state
    }
}






