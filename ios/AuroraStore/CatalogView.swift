import SwiftUI

struct CatalogEntry: Identifiable, Hashable {
    let id: String
    let name: String
    let developer: String
    let category: String
    let summary: String
    let projectURL: URL

    static let samples: [CatalogEntry] = [
        CatalogEntry(
            id: "sample-open-source",
            name: "Open-source project",
            developer: "Developer information not provided",
            category: "Utilities",
            summary: "A sample listing. Replace this entry with a reviewed project and its official source link.",
            projectURL: URL(string: "https://github.com/")!
        ),
        CatalogEntry(
            id: "sample-documentation",
            name: "Project documentation",
            developer: "Developer information not provided",
            category: "Education",
            summary: "A sample catalog item linking to project documentation.",
            projectURL: URL(string: "https://docs.github.com/")!
        )
    ]
}

struct CatalogView: View {
    @State private var searchText = ""
    @State private var selectedCategory = "All"

    private let entries = CatalogEntry.samples
    private let categories = ["All", "Utilities", "Education"]

    private var filteredEntries: [CatalogEntry] {
        entries.filter { entry in
            (selectedCategory == "All" || entry.category == selectedCategory) &&
            (searchText.isEmpty || "\(entry.name) \(entry.developer) \(entry.summary)".localizedCaseInsensitiveContains(searchText))
        }
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 14) {
                VStack(alignment: .leading, spacing: 5) {
                    Text("Discover projects")
                        .font(.largeTitle.bold())
                    Text("AuroraStore for iOS · Catalog preview")
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                Picker("Category", selection: $selectedCategory) {
                    ForEach(categories, id: \.self) { category in
                        Text(category).tag(category)
                    }
                }
                .pickerStyle(.segmented)

                List(filteredEntries) { entry in
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Image(systemName: "app.fill")
                                .font(.title2)
                                .foregroundStyle(.tint)
                            VStack(alignment: .leading) {
                                Text(entry.name).font(.headline)
                                Text(entry.developer).font(.caption).foregroundStyle(.secondary)
                            }
                            Spacer()
                            Text(entry.category)
                                .font(.caption2.weight(.medium))
                                .padding(.horizontal, 8).padding(.vertical, 4)
                                .background(.quaternary, in: Capsule())
                        }
                        Text(entry.summary).font(.subheadline).foregroundStyle(.secondary)
                        Link(destination: entry.projectURL) {
                            Label("Open official project", systemImage: "arrow.up.right.square")
                                .font(.subheadline.weight(.semibold))
                        }
                    }
                    .padding(.vertical, 6)
                }
                .listStyle(.plain)
            }
            .padding(.horizontal)
            .searchable(text: $searchText, prompt: "Search catalog")
            .navigationTitle("AuroraStore")
            .navigationBarTitleDisplayMode(.inline)
            .overlay {
                if filteredEntries.isEmpty {
                    ContentUnavailableView.search(text: searchText)
                }
            }
        }
    }
}

#Preview {
    CatalogView()
}
