import SwiftUI

struct PlaceholderRootView: View {
    var body: some View {
        VStack {
            Spacer()
            Image(systemName: "books.vertical")
                .font(.system(size: 64))
                .foregroundStyle(.secondary)
            Text("Welcome to your Journal!")
                .font(.title)
                .padding()
            Spacer()
        }
        .navigationTitle("Home")
    }
}
