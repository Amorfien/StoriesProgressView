//
//  ContentView.swift
//  StoriesProgressView
//
//  Created by Pavel Grigorev on 24.09.2025.
//

import SwiftUI

struct StoriesView: View {

    @StateObject private var vm = StoriesViewModel(screenInfo: StoriesModel.mockData)

    var body: some View {
        ZStack {
            Color(uiColor: .systemFill).ignoresSafeArea()
            VStack(spacing: 40) {
                let slide = vm.screenInfo[vm.currentSlide]
                HStack {
                    progressView
                }
                .onAppear {
                    vm.startProgress()
                }
                VStack(alignment: .leading, spacing: 20) {
                    Text(slide.title)
                        .font(.title)
                        .fontWeight(.semibold)
                    Image(slide.imageName)
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: .infinity)
                        .padding()
                    Text(slide.text)
                        .font(.title3)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 10)

                Spacer()

                Button {
                    vm.goNext()
                } label: {
                    Text(vm.isLastSlide ? "Finish" : "Next")
                        .font(.title)
                        .fontWeight(.semibold)
                        .frame(width: 120, height: 40)
                }
                .buttonStyle(.borderedProminent)
                .foregroundStyle(.white)
                .padding()
            }
            .padding(.horizontal, 10)
        }
    }
}

extension StoriesView {
    var progressView: some View {
        ForEach(vm.screenInfo.indices, id: \.self) { index in
            GeometryReader { proxy in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(.gray)
                        .frame(height: 5)
                    if index < vm.currentSlide {
                        Capsule()
                            .fill(.foreground)
                            .frame(width: proxy.size.width, height: 5)
                    } else if index == vm.currentSlide {
                        Capsule()
                            .fill(.foreground)
                            .frame(
                                width: proxy.size.width * self.vm.progress,
                                height: 5
                            )
                    }
                }
                .onTapGesture {
                    if vm.currentSlide != index {
                        vm.currentSlide = index
                        vm.startProgress()
                    }
                }
            }
            .frame(height: 5)
        }
    }
}

#Preview {
    StoriesView()
}
