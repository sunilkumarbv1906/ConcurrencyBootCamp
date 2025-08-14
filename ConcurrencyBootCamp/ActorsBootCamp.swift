//
//  ActorsBootCamp.swift
//  ConcurrencyBootCamp
//
//  Created by Sunil Kumar on 17/10/24.
//

import SwiftUI

class myDataManager {
  static let shared = myDataManager()
  
  
  var data: [String] = []
  init() {
    
  }
  
  // here 2 different threads are accessinng at the same to this class, so thats why we are getting this warning about ther access race in ConcurrencyBootCamp
  func getRandomData() -> String? {
    self.data.append(UUID().uuidString)
    return data.randomElement()
  }

}

struct HomeView: View {
  let manager = myDataManager.shared
  
  @State private var text = ""
  let timer = Timer.publish(every: 0.1, on: .main, in: .common).autoconnect()
  
  var body: some View {
    ZStack {
      Color.gray.opacity(0.5).ignoresSafeArea()
      
      Text(text)
    }
    .onReceive(timer) { _ in
      DispatchQueue.global(qos: .background).async {
        if let data = manager.getRandomData() {
          DispatchQueue.main.async {                  // 2 threads from here
            self.text = data
          }
        }
      }
    }
  }
   
}

//struct BrowseView: View {
//  let manager = myDataManager.shared
//  
//  @State private var text = ""
//  let timer = Timer.publish(every: 0.3, on: .main, in: .common).autoconnect()
//  
//  var body: some View {
//    ZStack {
//      Color.yellow.opacity(0.5).ignoresSafeArea()
//      
//      Text(text)
//    }
//    .onReceive(timer) { _ in
//      DispatchQueue.global(qos: .background).async {
//        if let data = manager.getRandomData() {
//          DispatchQueue.main.async {
//            self.text = data
//          }
//        }
//      }
//    }
//  }
//   
//}

//struct ActorsBootCamp: View {
//    var body: some View {
//      
//      TabView {
//        HomeView()
//          .tabItem {
//            Label("Home", systemImage: "house.fill")
//          }
//        
//        BrowseView()
//          .tabItem {
//            Label("Browse", systemImage: "magnifyingglass")
//          }
//      }
//    }
//  
//}



struct ViewA: View {
  
  @State var text: String = "Jaya"
  @State var isPresented: Bool = false
  var body: some View {
    ZStack {
      NavigationLink {
        CustomButton(text: $text)
      } label: {
        Text(text)
      }

    }
    .background(.pink)
    
  }
  
}

struct CustomButton: View {
  
  @Binding var text: String
  
  init(text: Binding<String>) {
    _text = text
  }
  
  var body: some View {
    ZStack {
      
      Button {
        text = "navya"
      } label: {
        Text("click here")
      }
    }
    .background(.red)
   

  }
}

#Preview {
  ViewA()
}
