//
//  AsyncLetBootCamp.swift
//  ConcurrencyBootCamp
//
//  Created by Sunil Kumar on 06/10/24.
//

import SwiftUI

class AsyncLetBootCampVM: ObservableObject {
 
  func fetchImage1() async throws -> UIImage {
     let url = URL(string: "https://picsum.photos/300")!
    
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
  
  func fetchImage2() async throws -> UIImage {
    let url = URL(string: "https://picsum.photos/200")!
    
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



struct AsyncLetBootCamp: View {
  
  @StateObject var viewModel = AsyncLetBootCampVM()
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
          // Here async let allows us to run the multiple asynchronous tasks concurrently and await untill all the tasks are execute and give the output at once.
          
          async let image1: UIImage = viewModel.fetchImage1()
          async let image2: UIImage = viewModel.fetchImage2()
          
          let (img1, img2) = await (try image1, try image2)
          
          imageArray.append(contentsOf: [img1, img2])
        }
     }
      
    }
}

#Preview {
    AsyncLetBootCamp()
}
