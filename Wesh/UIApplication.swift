//
//  UIApplication.swift
//  Wesh
//
//  Created by natalee chen on 03/12/2025.
//

import UIKit  //the older version of SwiftUI

extension UIApplication {
    var topViewController: UIViewController? {
       guard let window = connectedScenes      //connectedScenes = all active scenes
        .compactMap({ $0 as? UIWindowScene })
        .first?.windows
        .first(where: { $0.isKeyWindow }), //KeyWindow = the one receiving user input
        
        var top = window.rootViewController else {
           return nil
        }
        while let next = top.presentedViewController {  //find the top screen to show the share sheet on
            top = next
        }
        return top
       }
    }
