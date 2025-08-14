//
//  TaskBootCamp.swift
//  ConcurrencyBootCamp
//
//  Created by Sunil Kumar on 05/10/24.
//

import SwiftUI

@MainActor
class TaskBootCampVM: ObservableObject {
  @Published var image: UIImage? = nil
  @Published var image2: UIImage? = nil
    
  func fetchImage1() async {
    guard let url = URL(string: "https://picsum.photos/200") else { return }
    
    do {
    
      let (data, _) = try await URLSession.shared.data(from: url)
      self.image = UIImage(data: data)
      
    } catch  {
      print("\(error)")
    }
  }
  
  func fetchImage2() async {
    guard let url = URL(string: "https://picsum.photos/200") else { return }
    
    do {
      let (data, _) = try await URLSession.shared.data(from: url)
      self.image2 = UIImage(data: data)
    } catch  {
      print("\(error)")
    }
  }
}

struct InitialView: View {
  var body: some View {
    NavigationView {
      NavigationLink {
        TaskBootCamp()
      } label: {
        Text("Clik here..🥴")
      }
    }
    
  }
}

struct TaskBootCamp: View {
  @StateObject var viewModel = TaskBootCampVM()
  @State var fetchImageTask: Task<(), any Error>? = nil
    var body: some View {
      
      VStack {
        if let image = viewModel.image {
          Image(uiImage: image)
            .scaledToFit()
            .frame(width: 250, height: 250)
          Text("Image1")
        }
        
        if let image2 = viewModel.image2 {
          Image(uiImage: image2)
            .scaledToFit()
            .frame(width: 250, height: 250)
          Text("Image2")
        }
      }
      .onAppear {
        // task can ne perforemed with the priority
        self.fetchImageTask = Task(priority: .background) {
          // Task can have the multiple child tasks
          // and the properties of the parent task is inherited to the child tasks like priority etc..,
          try await Task.sleep(nanoseconds: 5_000_000_000)
          print("Fetch Image cancelled")
          await viewModel.fetchImage1()
        }
        
        self.fetchImageTask = Task(priority: .userInitiated) {
          await viewModel.fetchImage2()
        }
      }
      .onDisappear {
        // We can cancel the tasks whenever we want.
        fetchImageTask?.cancel()
      }
      
//// we have default .task to run the asynchronous code but it runs only when the view loads for first time, not everytime it appears
//      .task {
//        await viewModel.fetchImage1()
//      }
      
    }
}

#Preview {
  TaskBootCamp()
}
