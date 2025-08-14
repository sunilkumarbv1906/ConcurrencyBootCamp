//
//  AsyncAwaitBootCamp.swift
//  ConcurrencyBootCamp
//
//  Created by Sunil Kumar on 05/10/24.
//

import SwiftUI

class ImageLoader {
  
  // download using escaping Closure
//  func downloadWithEscaping(completion: @escaping(UIImage?) -> Void) {
//    guard let url = URL(string: "https://picsum.photos/200") else { return }
//    URLSession.shared.dataTask(with: url) { data, response, error in
//      guard let data, let image = UIImage(data: data) else {
//        completion(nil)
//        return
//      }
//      completion(image)
//    }
//    .resume()
//  }
  
  // download using Aynsc Await
  func downloadWithAsync() async throws -> UIImage? {
    guard let url = URL(string: "https://picsum.photos/200") else { return nil }
    
    do {
      let (data, _) = try await URLSession.shared.data(from: url)
      return UIImage(data: data)
    } catch  {
      return nil
    }
  }
}


class AsyncAwaitBootCampVM: ObservableObject {
  
  @Published var image: UIImage? = nil
  let loader = ImageLoader()
  
  func fetchImage() {
    Task {
      //     loader.downloadWithEscaping { [weak self] image in
      //        DispatchQueue.main.async {
      //          if let image {
      //          self?.image = image
      //          }
      //        }
      //     }
      
      let image = try? await loader.downloadWithAsync()
      
      // Do not run the DispatchQueue.main.async i.e MainThread in the async environment, so use the MainActor
      await MainActor.run {
        self.image = image
      }
    }
  }
}

struct AsyncAwaitBootCamp: View {
  
  @StateObject var viewModel = AsyncAwaitBootCampVM()
  
  var body: some View {
    
    ZStack {
      if let image = viewModel.image {
        Image(uiImage: image)
          .scaledToFit()
          .frame(width: 250, height: 250)
      }
    }
    .onAppear {
      viewModel.fetchImage()
//      Task {
//        await viewModel.fetchImage()
//      }
    }
  }
}

#Preview {
  AsyncAwaitBootCamp()
}
