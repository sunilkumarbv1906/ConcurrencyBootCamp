//
//  TaskGroupBootCamp.swift
//  ConcurrencyBootCamp
//
//  Created by Sunil Kumar on 06/10/24.
//

import SwiftUI

class TaskGroupBootCampVM: ObservableObject {
 
  func fetchImagesWithTaskGroup() async throws -> [UIImage] {
    
    return try await withThrowingTaskGroup(of: UIImage.self) { group in
      var imageArray: [UIImage] = []
      
//      group.addTask {
//        try await self.fetch(urlString: "https://picsum.photos/200")
//      }
//      group.addTask {
//        try await self.fetch(urlString: "https://picsum.photos/200")
//      }
//      group.addTask {
//        try await self.fetch(urlString: "https://picsum.photos/200")
//      }
//      group.addTask {
//        try await self.fetch(urlString: "https://picsum.photos/200")
//      }
//      group.addTask {
//        try await self.fetch(urlString: "https://picsum.photos/200")
//      }
//      group.addTask {
//        try await self.fetch(urlString: "https://picsum.photos/200")
//      }
      
      let urlStrings = ["https://picsum.photos/200",
                        "https://picsum.photos/200",
                        "https://picsum.photos/200",
                        "https://picsum.photos/200",
                        "https://picsum.photos/200",
                        "https://picsum.photos/200",
                        "https://picsum.photos/200"]
      for urlString in urlStrings {
        group.addTask {
          try await self.fetch(urlString: urlString)
        }
      }
      
      for try await result in group {
        imageArray.append(result)
      }
      
      return imageArray
    }
    
  }
  
  func fetch(urlString: String) async throws -> UIImage {
    let url = URL(string: urlString)!
    do {
      let (data, _) = try await URLSession.shared.data(from: url)
      
      if let image = UIImage(data: data) {
        return image
      } else {
        throw URLError(.badURL)
      }
    } catch  {
      throw error
    }
  }
}


struct TaskGroupBootCamp: View {
  
  @StateObject var viewModel = TaskGroupBootCampVM()
  @State var imageArray: [UIImage] = []
  
    var body: some View {
      
      List {
        
        ForEach(imageArray, id: \.self) { image in
          Image(uiImage: image)
            .scaledToFit()
            .frame(width: 200, height: 200)
        }
      }
      .onAppear {
        Task {
          self.imageArray = try await viewModel.fetchImagesWithTaskGroup()
        }
     }
      
    }}

#Preview {
    TaskGroupBootCamp()
}
