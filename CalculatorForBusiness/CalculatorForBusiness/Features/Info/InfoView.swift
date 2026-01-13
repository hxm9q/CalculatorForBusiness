import SwiftUI

struct InfoView: View {
    var body: some View {
        
        NavigationStack {
            List(InfoArticle.sampleArticles) { article in
                NavigationLink {
                    ArticleDetailView(article: article)
                } label: {
                    HStack(spacing: 16) {
                        Image(systemName: article.icon)
                            .font(.title2)
                            .foregroundStyle(.blue)
                            .frame(width: 44)
                        
                        Text(article.title)
                            .font(.headline)
                    }
                    .padding(.vertical, 8)
                }
            }
            .listStyle(.plain)
            .navigationTitle("Info")
        }
    }
    
}
