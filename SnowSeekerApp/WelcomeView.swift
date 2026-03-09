//
//  WelcomeView.swift
//  SnowSeekerApp
//
//  Created by Emircan Özer on 28.07.2024.
// bu view ipad için çünkü ilk başlandığında ipad büyük ekran diye ki biz de navsplitview kullandık kullancıya diyoruz ki sola çek ki menüyü gör 

import SwiftUI

struct WelcomeView: View {
    var body: some View {
                VStack {
                    Text("Welcome to SnowSeeker!")
                        .font(.largeTitle)

                    Text("Please select a resort from the left-hand menu; swipe from the left edge to show it.")
                        .foregroundStyle(.secondary)
                }
            }
        }


#Preview {
    WelcomeView()
}
