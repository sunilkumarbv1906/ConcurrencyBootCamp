//
//  CheckedContinuationBootCamp.swift
//  ConcurrencyBootCamp
//
//  Created by Sunil Kumar on 11/10/24.
//

import SwiftUI


class CheckedContinuationBootCampVM: ObservableObject {
  
  // Continuation is as similar as the async await, but few APIs doesn't support the Asyn/Await as they might not be included. So in this case we use Contiunation for handling the asynchronous operations
  func fetchImageData() async throws -> Data {
    let url = URL(string: "https://picsum.photos/200")!
    return try await withCheckedThrowingContinuation { continuation in
      URLSession.shared.dataTask(with: url) { data, response, error in
        if let data {
          continuation.resume(returning: data)
        } else if let error {
          continuation.resume(throwing: error)
        } else {
          continuation.resume(throwing: URLError(.badURL))
        }
      }.resume()
    }
  }
  
  
  func fetchImageData2() async throws -> Data? {
    guard let url = URL(string: "https://picsum.photos/200") else { return nil }
    return try await withCheckedThrowingContinuation { continuation in
      URLSession.shared.dataTask(with: url) { data, response, error in
        
        if let data {
          continuation.resume(returning: data)
        } else if let error {
          continuation.resume(throwing: error)
        } else {
          continuation.resume(throwing: URLError(.badURL))
        }
      }.resume()
    }
  }
  
// Note:
// 1.Only A single asynchronous function can be performed in the checkedContinuation.
// 2. only one continuation should be resumed in using CheckedContinuation either continuation.resume(returning: data)/continuation.resume(throwing: error)
}

struct CheckedContinuationBootCamp: View {
  @StateObject var viewModel = CheckedContinuationBootCampVM()
  @State var imageArray: [UIImage] = []
  
    var body: some View {
      
      List {
        
        ForEach(imageArray, id: \.self) { image in
          Image(uiImage: image)
            .scaledToFill()
            .frame(width: 300, height: 200)
        }
      }
      .onAppear {
        Task {
         
          if let image1 = try await UIImage(data: viewModel.fetchImageData()) {
            imageArray.append(image1)
          }
          if let data = try await viewModel.fetchImageData2() {
            if let image2 = UIImage(data: data) {
              imageArray.append(image2)
            }
          }
        }
     }
      
    }
}

#Preview {
    CheckedContinuationBootCamp()
}
