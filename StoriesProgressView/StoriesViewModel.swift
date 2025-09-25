//
//  StoriesViewModel.swift
//  StoriesProgressView
//
//  Created by Pavel Grigorev on 24.09.2025.
//

import SwiftUI

private enum Constants {
    static let duration: Double = 4
}

final class StoriesViewModel: ObservableObject {

    let screenInfo: [StoriesModel]

    @Published var currentSlide: Int = 0
    @Published var progress: CGFloat = 0
    var isLastSlide: Bool { currentSlide == screenInfo.count - 1 }
    private var timerTask: DispatchWorkItem?

    init(screenInfo: [StoriesModel]) {
        self.screenInfo = screenInfo
    }

    func startProgress() {
        timerTask?.cancel()
        progress = 0
        withAnimation(.linear(duration: Constants.duration)) {
            progress = 1
        }
        timerTask = DispatchWorkItem(block: {
            self.goNext()
        })
        guard let timerTask else { return }
        DispatchQueue.main.asyncAfter(deadline: .now() + Constants.duration, execute: timerTask)
    }

    func goNext() {
        timerTask?.cancel()
        if currentSlide < screenInfo.count - 1 {
            currentSlide += 1
            startProgress()
        } else {
            print("The End")
            currentSlide = 0
            startProgress()
        }
    }
}
