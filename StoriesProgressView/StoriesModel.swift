//
//  StoriesModel.swift
//  StoriesProgressView
//
//  Created by Pavel Grigorev on 24.09.2025.
//

import Foundation

struct StoriesModel {
    let title: String
    let text: String
    let imageName: String
}

extension StoriesModel {
    static let mockData: [StoriesModel] = [
        .init(title: "Secure payments", text: "Lorem ipsum dolor sit amet consectetur adipiscing elit. Placerat in id cursus mi pretium tellus duis. Urna tempor pulvinar vivamus fringilla lacus nec metus.", imageName: "bank1"),
        .init(title: "Banking support", text: "Integer nunc posuere ut hendrerit semper vel class. Conubia nostra inceptos himenaeos orci varius natoque penatibus. Mus donec rhoncus eros lobortis nulla molestie mattis. Purus est efficitur laoreet mauris pharetra vestibulum fusce.", imageName: "bank2"),
        .init(title: "Investment", text: "Sodales consequat magna ante condimentum neque at luctus. Ligula congue sollicitudin erat viverra ac tincidunt nam.", imageName: "bank3"),
        .init(title: "Business opportunities", text: "Lectus commodo augue arcu dignissim velit aliquam imperdiet. Cras eleifend turpis fames primis vulputate ornare sagittis. Libero feugiat tristique accumsan maecenas potenti ultricies habitant. Cubilia curae hac habitasse platea dictumst lorem ipsum. Faucibus ex sapien vitae pellentesque sem.", imageName: "bank4")
    ]
}
