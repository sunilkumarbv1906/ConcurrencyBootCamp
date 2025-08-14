//
//  AsyncAwaitIntoDeep.swift
//  ConcurrencyBootCamp
//
//  Created by Sunil Kumar on 05/10/24.
//

import SwiftUI

class AsyncAwaitDeepVM: ObservableObject {
  @Published var dataArray: [String] = []
  
//  func fetchData1() {
//        let author1 = "Author1: \(Thread.current)"
//        dataArray.append(author1)
//  }
//  func fetchData2() {
//        let author1 = "Author2: \(Thread.current)"
//        dataArray.append(author1)
//  }
//  func fetchData3() {
//        let author1 = "Author3: \(Thread.current)"
//        dataArray.append(author1)
//  }
//  func fetchData4() {
//        let author1 = "Author4: \(Thread.current)"
//        dataArray.append(author1)
//  }
  
    func fetchData() async {
      let author1 = "Author1: \(Thread.current)"
      await MainActor.run {
        dataArray.append(author1)
      }
  
      try? await Task.sleep(nanoseconds: 2_000_000_000)
  
      let author2 = "Author2: \(Thread.current)"
      await MainActor.run {
        dataArray.append(author2)
      }
      
      
      try? await Task.sleep(nanoseconds: 2_000_000_000)
      
      let author3 = "Author3: \(Thread.current)"
      await MainActor.run {
        dataArray.append(author3)
      }
      
      try? await Task.sleep(nanoseconds: 2_000_000_000)
      
      let author4 = "Author4: \(Thread.current)"
      await MainActor.run {
        dataArray.append(author4)
      }
      
      try? await Task.sleep(nanoseconds: 2_000_000_000)
      
      let author5 = "Author5: \(Thread.current)"
      await MainActor.run {
        dataArray.append(author5)
      }
    }
}

struct AsyncAwaitIntoDeep: View {
  @StateObject var viewModel = AsyncAwaitDeepVM()
  
    var body: some View {
        VStack {
          List {
            ForEach(viewModel.dataArray, id: \.self) { data in
              Text(data)
            }
          }
        }
        .padding()
        .onAppear {
          Task {
             await viewModel.fetchData()
          }
        }
    }
}

#Preview {
  AsyncAwaitIntoDeep()
}
