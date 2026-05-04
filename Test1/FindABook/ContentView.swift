//
//  ContentView.swift
//  Test1
//
//  Created by Carpenter, Madeline F on 4/8/26.
//

import SwiftUI

// MARK: - 1. DATA MODEL
struct Tag: Identifiable, Hashable {
    let name: String
    let category: String
    
    var id: String { "\(name)-\(category)" }
}

let includeTags = [
    Tag(name: "Enemies to Lovers", category: "Tropes"),
    Tag(name: "Grumpy x Sunshine", category: "Tropes"),
    Tag(name: "Friends to Lovers", category: "Tropes"),
    Tag(name: "Found Family", category: "Tropes"),
    Tag(name: "Fake Dating", category: "Tropes"),
    Tag(name: "Slow Burn", category: "Tropes"),
    Tag(name: "Love Triangle", category: "Tropes"),
    Tag(name: "LGBTQ+", category: "Tropes"),
    Tag(name: "Sports", category: "Tropes"),
    Tag(name: "Magical School", category: "Tropes"),
    Tag(name: "Fantasy", category: "Themes"),
    Tag(name: "Cyberpunk", category: "Themes"),
    Tag(name: "Dystopian", category: "Themes"),
    Tag(name: "Academia", category: "Themes"),
    Tag(name: "Science Fiction", category: "Themes"),
    Tag(name: "Historical", category: "Themes"),
    Tag(name: "Contemporary", category: "Themes"),
    Tag(name: "No Romance", category: "Romance"),
    Tag(name: "Romance Subplot", category: "Romance"),
    Tag(name: "Background Romance Only", category: "Romance"),
    Tag(name: "Prominent Romance", category: "Romance"),
    ]
    let excludeTags = [
    Tag(name: "Fantasy", category: "ThemesExclude"),
    Tag(name: "Cyberpunk", category: "ThemesExclude"),
    Tag(name: "Dystopian", category: "ThemesExclude"),
    Tag(name: "Academia", category: "ThemesExclude"),
    Tag(name: "Science Fiction", category: "ThemesExclude"),
    Tag(name: "Historical", category: "ThemesExclude"),
    Tag(name: "Contemporary", category: "ThemesExclude"),
    Tag(name: "None", category: "ThemesExclude"),
    
    Tag(name: "Prominent Romance", category: "RomanceExclude"),
    Tag(name: "No Romance", category: "RomanceExclude"),
    
    Tag(name: "Animal Abuse", category: "WarningsExclude"),
    Tag(name: "Child Abuse", category: "WarningsExclude"),
    Tag(name: "Graphic Violence", category: "WarningsExclude"),
    Tag(name: "Sexual Assault", category: "WarningsExclude"),
    Tag(name: "Substance Abuse", category: "WarningsExclude"),
    Tag(name: "Suicide", category: "WarningsExclude"),
    Tag(name: "Terminal Illness", category: "WarningsExclude"),
    Tag(name: "Racism", category: "WarningsExclude"),
    Tag(name: "None", category: "WarningsExclude")
]

// MARK: - Data Models
struct Book: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let author: String
    let description: String
    let year: Int
    let coverImage: String
    let tags: [Tag]
    let coverColor: String
}

// MARK: - Sample Book Database
let sampleBooks: [Book] = [
    Book(
        title: "The Midnight Library",
        author: "Matt Haig",
        description: "Between life and death there is a library, and within that library, the shelves go on forever. Every book provides a chance to try another life you could have lived.",
        year: 2020,
        coverImage: "midnightlib",
        tags: [
            Tag(name: "Found Family", category: "Tropes"),
            Tag(name: "Contemporary", category: "Themes"),
            Tag(name: "Contemporary", category: "ThemesExclude"),
            Tag(name: "Suicide", category: "WarningsExclude"),
            Tag(name: "Drug Abuse", category: "WarningsExclude"),
            Tag(name: "Background Romance", category: "Romance")
        ],
        coverColor: "#8B5CF6"
    ),
    
    Book(
        title: "The Name of the Wind",
        author: "Patrick Rothfuss",
        description: "Told in Kvothe's own voice, this is the tale of the magically gifted young man who grows to be the most notorious wizard his world has ever seen.",
        year: 2007,
        coverImage: "notw",
        tags: [
            Tag(name: "Academia", category: "Themes"),
            Tag(name: "Academia", category: "ThemesExclude"),
            Tag(name: "Fantasy", category: "Themes"),
            Tag(name: "Fantasy", category: "ThemesExclude"),
            Tag(name: "Slow Burn", category: "Tropes"),
            Tag(name: "Magical School", category: "Tropes"),
            Tag(name: "Graphic Violence", category: "WarningsExclude"),
            Tag(name: "Drug Abuse", category: "WarningsExclude"),
            Tag(name: "Background Romance", category: "Romance")
        ],
        coverColor: "#DC2626"
    ),
    
    Book(
        title: "Red, White & Royal Blue",
        author: "Casey McQuiston",
        description: "First Son of the United States Alex Claremont-Diaz must fake a friendship with the Prince of Wales after a royal scandal—but their fake friendship soon becomes a real romance.",
        year: 2019,
        coverImage: "rwrb",
        tags: [
            Tag(name: "Enemies to Lovers", category: "Tropes"),
            Tag(name: "LGBTQ+", category: "Tropes"),
            Tag(name: "Contemporary", category: "Themes"),
            Tag(name: "Contemporary", category: "ThemesExclude"),
            Tag(name: "Sexual Assault", category: "WarningsExclude"),
            Tag(name: "Racism", category: "WarningsExclude"),
            Tag(name: "Prominent Romance", category: "RomanceExclude"),
            Tag(name: "Prominent Romance", category: "Romance")
        ],
        coverColor: "#EF4444"
    ),
    
    Book(
        title: "The City We Became",
        author: "N.K. Jemisin",
        description: "New York City is alive. It has five boroughs, and each is a living part of a whole being: the city itself. But a magical cancer is killing her.",
        year: 2020,
        coverImage: "cwb",
        tags: [
            Tag(name: "Found Family", category: "Tropes"),
            Tag(name: "LGBTQ+", category: "Tropes"),
            Tag(name: "Fantasy", category: "Themes"),
            Tag(name: "Fantasy", category: "ThemesExclude"),
            Tag(name: "Sexual Assault", category: "WarningsExclude"),
            Tag(name: "Racism", category: "WarningsExclude"),
            Tag(name: "No Romance", category: "RomanceExclude"),
            Tag(name: "No Romance", category: "Romance")
        ],
        coverColor: "#6366F1"
    ),
    
    Book(
        title: "Project Hail Mary",
        author: "Andy Weir",
        description: "Ryland Grace is the sole survivor on a desperate, last-chance mission—and if he fails, humanity and the earth itself will perish.",
        year: 2021,
        coverImage: "phm",
        tags: [
            Tag(name: "Found Family", category: "Tropes"),
            Tag(name: "Science Fiction", category: "Themes"),
            Tag(name: "Science Fiction", category: "ThemesExclude"),
            Tag(name: "Suicide", category: "WarningsExclude"),
            Tag(name: "Background Romance Only", category: "Romance")
        ],
        coverColor: "#F59E0B"
    ),
  
    Book(
        title: "The Gilded Wolves",
        author: "Roshani Chokshi",
        description: "In a Paris of gaslit streets and secret societies, a young man and woman from rival gangs must work together to uncover a powerful artifact.",
        year: 2019,
        coverImage: "tgw",
        tags: [
            Tag(name: "Enemies to Lovers", category: "Tropes"),
            Tag(name: "Love Triangle", category: "Tropes"),
            Tag(name: "LGBTQ+", category: "Tropes"),
            Tag(name: "Found family", category: "Tropes"),
            Tag(name: "Historical", category: "Themes"),
            Tag(name: "Historical", category: "ThemesExclude"),
            Tag(name: "Fantasy", category: "Themes"),
            Tag(name: "Fantasy", category: "ThemesExclude"),
            Tag(name: "Child Abuse", category: "WarningsExclude"),
            Tag(name: "Racism", category: "WarningsExclude"),
            Tag(name: "Prominent Romance", category: "RomanceExclude"),
            Tag(name: "Prominent Romance", category: "Romance")
        ],
        coverColor: "#F97316"
    ),
    
    Book(
        title: "Klara and the Sun",
        author: "Kazuo Ishiguro",
        description: "Klara, a solar-powered Artificial friend (AF), gets chosen by a girl named Josie. With the help of the Sun, she tries to save her new human family. ",
        year: 2021,
        coverImage: "kats",
        tags: [
            Tag(name: "Grumpy x Sunshine", category: "Tropes"),
            Tag(name: "Contemporary", category: "Themes"),
            Tag(name: "Contemporary", category: "ThemesExclude"),
            Tag(name: "Terminal illness", category: "WarningsExclude"),
            Tag(name: "Background Romance Only", category: "Romance")
        ],
        coverColor: "#10B981"
    ),
    
    Book(
        title: "The Invisible Life of Addie LaRue",
        author: "V.E. Schwab",
        description: "A life no one will remember. A story you will never forget. France, 1714. In a moment of desperation, a young woman makes a Faustian bargain to live forever.",
        year: 2020,
        coverImage: "addie",
        tags: [
            Tag(name: "Slow Burn", category: "Tropes"),
            Tag(name: "Historical", category: "Themes"),
            Tag(name: "Historical", category: "ThemesExclude"),
            Tag(name: "Suicide", category: "WarningsExclude"),
            Tag(name: "Prominent Romance", category: "RomanceExclude"),
            Tag(name: "Prominent Romance", category: "Romance")
        ],
        coverColor: "#8B5CF6"
    ),
    
    Book(
        title: "The Martian",
        author: "Andy Weir",
        description: "Six days ago, astronaut Mark Watney became one of the first people to walk on Mars. Now, he's sure he'll be the first person to die there.",
        year: 2011,
        coverImage: "martian",
        tags: [
            Tag(name: "Science Fiction", category: "Themes"),
            Tag(name: "Science Fiction", category: "ThemesExclude"),
            Tag(name: "No Romance", category: "RomanceExclude"),
            Tag(name: "No Romance", category: "Romance")
        ],
        coverColor: "#DC2626"
    ),
    
    Book(
        title: "One Last Stop",
        author: "Casey McQuiston",
        description: "Seventeen-year-old August has never felt like she belongs— until she meets a mysterious girl on the subway who claims to be from 1962.",
        year: 2021,
        coverImage: "ols",
        tags: [
            Tag(name: "Enemies to Lovers", category: "Tropes"),
            Tag(name: "Contemporary", category: "Themes"),
            Tag(name: "Contemporary", category: "ThemesExclude"),
            Tag(name: "Racism", category: "WarningsExclude"),
            Tag(name: "Prominent Romance", category: "RomanceExclude"),
            Tag(name: "Prominent Romance", category: "Romance")
        ],
        coverColor: "#EC4899"
    ),
    
    Book(
        title: "Ninth House",
        author: "Leigh Bardugo",
        description: " After tragedy strikes, Galaxy “Alex” Stern is offered a full ride to Yale University. Once she arrives, she is tasked with monitoring Yale's secret societies run by its most powerful students.",
        year: 2019,
        coverImage: "nh",
        tags: [
            Tag(name: "Academia", category: "Themes"),
            Tag(name: "Academia", category: "ThemesExclude"),
            Tag(name: "Slow Burn", category: "Tropes"),
            Tag(name: "Sexual Assault", category: "WarningsExclude"),
            Tag(name: "Drug Abuse", category: "WarningsExclude"),
            Tag(name: "Romance Subplot", category: "Romance")
        ],
        coverColor: "#1F2937"
    ),
    
    Book(
        title: "The Priory of the Orange Tree",
        author: "Samantha Shannon",
        description: "A standalone epic fantasy novel set in a world where dragons are real and one woman must unite the world against a coming darkness.",
        year: 2019,
        coverImage: "poot",
        tags: [
            Tag(name: "Fantasy", category: "Themes"),
            Tag(name: "Fantasy", category: "ThemesExclude"),
            Tag(name: "Found Family", category: "Tropes"),
            Tag(name: "Graphic violence", category: "WarningsExclude"),
            Tag(name: "Prominent Romance", category: "RomanceExclude"),
            Tag(name: "Prominent Romance", category: "Romance")
        ],
        coverColor: "#7C3AED"
    ),
    
    Book(
        title: "Circe",
        author: "Madeline Miller",
        description: "In the house of Helios, god of the sun and mightiest of the Titans, a daughter is born. But Circe is a strange child, not powerful like her father.",
        year: 2018,
        coverImage: "circe",
        tags: [
            Tag(name: "Historical", category: "Themes"),
            Tag(name: "Historical", category: "ThemesExclude"),
            Tag(name: "Slow Burn", category: "Tropes"),
            Tag(name: "Sexual Assault", category: "WarningsExclude"),
            Tag(name: "Graphic violence", category: "WarningsExclude"),
            Tag(name: "Romance Subplot", category: "Romance")
        ],
        coverColor: "#F59E0B"
    ),
    Book(
        title: "The Hunger Games",
        author: "Suzanne Collins",
        description: "Every year, one boy and one girl from each district of Panem must fight to the death in an event hosted by the Capitol.",
        year: 2008,
        coverImage: "thg",
        tags: [
            Tag(name: "Dystopian", category: "Themes"),
            Tag(name: "Dystopian", category: "ThemesExclude"),
            Tag(name: "Grumpy x Sunshine", category: "Tropes"),
            Tag(name: "Found Family", category: "Tropes"),
            Tag(name: "Fake Dating", category: "Tropes"),
            Tag(name: "Drug Abuse", category: "WarningsExclude"),
            Tag(name: "Child Abuse", category: "WarningsExclude"),
            Tag(name: "Graphic violence", category: "WarningsExclude"),
            Tag(name: "Romance Subplot", category: "Romance")
        ],
        coverColor: "#DC2626"
    ),
    
    Book(
        title: "Fourth Wing",
        author: "Rebecca Yarros",
        description: "Violet Sorrengail, who had trained her whole life to join the Scribe Squadrant, is suddenly forced to  become a dragoon rider. ",
        year: 2023,
        coverImage: "fw",
        tags: [
            Tag(name: "Fantasy", category: "Themes"),
            Tag(name: "Fantasy", category: "ThemesExclude"),
            Tag(name: "Enemies to Lovers", category: "Tropes"),
            Tag(name: "Magical School", category: "Tropes"),
            Tag(name: "Graphic Violence", category: "WarningsExclude"),
            Tag(name: "Prominent Romance", category: "Romance"),
            Tag(name: "Prominent Romance", category: "RomanceExclude")
        ],
        coverColor: "#DC2626"
    ),
    Book(
        title: "The Cruel Prince",
        author: "Holly Black",
        description: "Jude Duarte, a seventeen-year-old mortal girl, tries to earn her place in the High Court of Faerie. ",
        year: 2018,
        coverImage: "tcp",
        tags: [
            Tag(name: "Fantasy", category: "Themes"),
            Tag(name: "Fantasy", category: "ThemesExclude"),
            Tag(name: "Enemies to Lovers", category: "Tropes"),
            Tag(name: "Slow Burn", category: "Tropes"),
            Tag(name: "Romance Subplot", category: "Romance")
        ],
        coverColor: "#DC2626"
    ),
    Book(
        title: "Six of Crows",
        author: "Leigh Bardugo",
        description: "A crew of six dangerous outcasts in the city of Ketterdam are hired for an impossible heist to break into an impenetrable fortress to rescue a scientist.",
        year: 2018,
        coverImage: "soc",
        tags: [
            Tag(name: "Fantasy", category: "Themes"),
            Tag(name: "Fantasy", category: "ThemesExclude"),
            Tag(name: "Slow Burn", category: "Tropes"),
            Tag(name: "Found family", category: "Tropes"),
            Tag(name: "LGBTQ+", category: "Tropes"),
            Tag(name: "Sexual Assault", category: "WarningsExclude"),
            Tag(name: "Graphic violence", category: "WarningsExclude"),
            Tag(name: "Romance Subplot", category: "Romance")
        ],
        coverColor: "#F59E0B"
    ),
    Book(
        title: "The Love Hypothesis",
        author: "Ali Hazelwood",
        description: "A PHD student fake-dates a grumpy, renowned professor.",
        year: 2021,
        coverImage: "tlh",
        tags: [
            Tag(name: "Fake dating", category: "Tropes"),
            Tag(name: "Grumpy x Sunshine", category: "Tropes"),
            Tag(name: "Contemporary", category: "Themes"),
            Tag(name: "Contemporary", category: "ThemesExclude"),
            Tag(name: "Sexual Assault", category: "WarningsExclude"),
            Tag(name: "Prominent Romance", category: "RomanceExclude"),
            Tag(name: "Prominent Romance", category: "Romance")

        ],
        coverColor: "#8B5CF6"
    ),
    Book(
        title: "The Seven Husbands of Evelyn Hugo",
        author: "Taylor Jenkins Reid",
        description: "A reclusive Hollywood icon tells her life story to an unknown journalist, revealing a decades-long love affair.",
        year: 2017,
        coverImage: "ehugo",
        tags: [
            Tag(name: "Slow Burn", category: "Tropes"),
            Tag(name: "LGBTQ+", category: "Tropes"),
            Tag(name: "Contemporary", category: "Themes"),
            Tag(name: "Contemporary", category: "ThemesExclude"),
            Tag(name: "Historical", category: "Themes"),
            Tag(name: "Historical", category: "ThemesExclude"),
            Tag(name: "Sexual Assault", category: "WarningsExclude"),
            Tag(name: "Terminal Illness", category: "WarningsExclude"),
            Tag(name: "Prominent Romance", category: "RomanceExclude"),
            Tag(name: "Prominent Romance", category: "Romance")

        ],
        coverColor: "#8B5CF6"
    ),
    Book(
        title: "Carry On",
        author: "Rainbow Rowell",
        description: "A Chosen One and his vampire roommate go from rivals to reluctant allies to something more at a British magical school.",
        year: 2015,
        coverImage: "co",
        tags: [
            Tag(name: "Slow Burn", category: "Tropes"),
            Tag(name: "LGBTQ+", category: "Tropes"),
            Tag(name: "Magical School", category: "Tropes"),
            Tag(name: "Fantasy", category: "Themes"),
            Tag(name: "Fantasy", category: "ThemesExclude"),
            Tag(name: "Graphic Violence", category: "WarningsExclude"),
            Tag(name: "Prominent Romance", category: "RomanceExclude"),
            Tag(name: "Prominent Romance", category: "Romance")

        ],
        coverColor: "#8B5CF6"
    ),
    Book(
        title: "Beach Read",
        author: "Emily Henry",
        description: "Two writers with opposite styles spend a summer in neighboring beach houses, challenging each other's genres and hearts.",
        year: 2020,
        coverImage: "br",
        tags: [
            Tag(name: "Slow Burn", category: "Tropes"),
            Tag(name: "Grumpy x Sunshine", category: "Tropes"),
            Tag(name: "Contemporary", category: "Themes"),
            Tag(name: "Contemporary", category: "ThemesExclude"),
            Tag(name: "Child Abuse", category: "WarningsExclude"),
            Tag(name: "Terminal Illness", category: "WarningsExclude"),
            Tag(name: "Prominent Romance", category: "RomanceExclude"),
            Tag(name: "Prominent Romance", category: "Romance")

        ],
        coverColor: "#8B5CF6"
    ),
    Book(
        title: "The Simple Wild",
        author: "K.A. Tucker",
        description: "A city girl travels to remote Alaska to reconnect with her estranged father and butts heads with a rugged pilot.",
        year: 2018,
        coverImage: "tsw",
        tags: [
            Tag(name: "Slow Burn", category: "Tropes"),
            Tag(name: "Grumpy x Sunshine", category: "Tropes"),
            Tag(name: "Enemies to Lovers", category: "Tropes"),
            Tag(name: "Contemporary", category: "Themes"),
            Tag(name: "Contemporary", category: "ThemesExclude"),
            Tag(name: "Terminal Illness", category: "WarningsExclude"),
            Tag(name: "Prominent Romance", category: "RomanceExclude"),
            Tag(name: "Prominent Romance", category: "Romance")

        ],
        coverColor: "#8B5CF6"
    ),
    Book(
        title: "Fangirl",
        author: "Rainbow Rowell",
        description: "An introverted fanfiction writer navigates college, her twin, and a sweet romance with her writing partner.",
        year: 2013,
        coverImage: "fg",
        tags: [
            Tag(name: "Slow Burn", category: "Tropes"),
            Tag(name: "Friends to Lovers", category: "Tropes"),
            Tag(name: "Contemporary", category: "Themes"),
            Tag(name: "Contemporary", category: "ThemesExclude"),
            Tag(name: "Academia", category: "Themes"),
            Tag(name: "Academia", category: "ThemesExclude"),
            Tag(name: "Drug Abuse", category: "WarningsExclude"),
            Tag(name: "Prominent Romance", category: "RomanceExclude"),
            Tag(name: "Prominent Romance", category: "Romance")

        ],
        coverColor: "#8B5CF6"
    ),
    Book(
        title: "The Kiss Quotient",
        author: "Helen Hoang",
        description: "An autistic econometrician hires an escort to teach her about relationships, but they both get more than they bargained for.",
        year: 2018,
        coverImage: "kq",
        tags: [
            Tag(name: "Slow Burn", category: "Tropes"),
            Tag(name: "Grumpy x Sunshine", category: "Tropes"),
            Tag(name: "Contemporary", category: "Themes"),
            Tag(name: "Contemporary", category: "ThemesExclude"),
            Tag(name: "Sexual Assault", category: "WarningsExclude"),
            Tag(name: "Prominent Romance", category: "RomanceExclude"),
            Tag(name: "Prominent Romance", category: "Romance")

        ],
        coverColor: "#8B5CF6"
    ),
    Book(
        title: "The Poppy War",
        author: "R.F. Kuang",
        description: "Rin is a war orphan in a rural village, struggling to survive. But when she's accepted into the most elite military academy in the Nikan Empire, she discovers she might be the one person who can save her country.",
        year: 2018,
        coverImage: "poppywar",
        tags: [
            Tag(name: "Fantasy", category: "Themes"),
            Tag(name: "Fantasy", category: "ThemesExclude"),
            Tag(name: "Academia", category: "Themes"),
            Tag(name: "Enemies to Lovers", category: "Tropes"),
            Tag(name: "Sexual Assault", category: "WarningsExclude"),
            Tag(name: "Graphic Violence", category: "WarningsExclude"),
            Tag(name: "Drug Abuse", category: "WarningsExclude"),
            Tag(name: "Background Romance", category: "Romance")
        ],
        coverColor: "#DC2626"
    ),
    
    Book(
        title: "The House in the Cerulean Sea",
        author: "T.J. Klune",
        description: "In 1949, a case leads social worker Linus Baker to the Marsyas Orphanage for Magical Children, where he must determine whether the six dangerous children living there are truly a threat to the world.",
        year: 2020,
        coverImage: "hics",
        tags: [
            Tag(name: "Found Family", category: "Tropes"),
            Tag(name: "Grumpy x Sunshine", category: "Tropes"),
            Tag(name: "Contemporary", category: "Themes"),
            Tag(name: "Contemporary", category: "ThemesExclude"),
            Tag(name: "Child Abuse", category: "WarningsExclude"),
            Tag(name: "Racism", category: "WarningsExclude"),
            Tag(name: "Prominent Romance", category: "RomanceExclude"),
            Tag(name: "Prominent Romance", category: "Romance")
        ],
        coverColor: "#06B6D4"
    )
]
// MARK: - Filter Functions
struct BookFilter {
    static func filterBooks(books: [Book], includeTags: Set<Tag>, excludeTags: Set<Tag>) -> [Book] {
        return books.filter { book in
            // Check if book has any include tags OR if no include tags selected
            let hasIncludeTags = includeTags.isEmpty || book.tags.contains(where: { includeTags.contains($0) })
            
            // Check if book doesn't have any exclude tags
            let hasExcludeTags = excludeTags.contains(where: { book.tags.contains($0) })
            
            return hasIncludeTags && !hasExcludeTags
        }
    }
    
    static func getMatchesCount(books: [Book], includeTags: Set<Tag>, excludeTags: Set<Tag>) -> Int {
        return filterBooks(books: books, includeTags: includeTags, excludeTags: excludeTags).count
    }
}



// MARK: - 2. HOME PAGE (The Front Page)
struct HomeView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 30) {
                Spacer()
                
                // Hero Image/Icon
                ZStack {
                    Circle()
                        .fill(Color.mint)
                        .frame(width: 160, height: 160)
                    Image(systemName: "books.vertical.fill")
                        .font(.system(size: 80))
                        .foregroundColor(Color.white)
                }
                
                VStack(spacing: 10) {
                    Text("FindABook")
                        .font(.system(size: 40, weight: .bold, design: .serif));
                       
                    Text("Find your new favorite book")
                        .font(.subheadline)
                        .foregroundColor(Color.mint)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 40)
                }
                
                Spacer()
                
                // THE BUTTON that takes you to the next page
                NavigationLink(destination: SelectionsView()) {
                    HStack {
                        Text("Get Started")
                        Image(systemName: "arrow.right")
                    }
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.mint)
                    .cornerRadius(15)
                    .padding(.horizontal, 40)
                    .shadow(color: .mint.opacity(0.3), radius: 10, x: 0, y: 5)
                }
                
                Spacer()
            }
            .navigationTitle("Welcome")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

// MARK: - 3. SELECTIONS PAGE (The Second Page)
struct SelectionsView: View {
    @State private var selectedTags: Set<Tag> = []
    
    // Grouping tags by category
    let themes = includeTags.filter { $0.category == "Themes" }
    let tropes = includeTags.filter { $0.category == "Tropes" }
    let setting = includeTags.filter { $0.category == "Setting" }
    let romance = includeTags.filter { $0.category == "Romance" }
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 25) {
                tagSection(title: "Themes", tags: themes)
                tagSection(title: "Romance Level", tags: romance)
                tagSection(title: "Tropes", tags: tropes)
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                VStack {
                    Text("Selections")
                        .font(.system(size: 30, weight: .bold))
                    
                }
            }
            
        }
        .safeAreaInset(edge: .bottom) {
            if !selectedTags.isEmpty {
                selectionFooter
            }
        }
    }
    
    
    // Helper to build sections
    @ViewBuilder
    func tagSection(title: String, tags: [Tag]) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.title2.bold())
   
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 120))], alignment: .leading, spacing: 10) {
                ForEach(tags) { tag in
                    Button(action: {
                        if selectedTags.contains(tag) {
                            selectedTags.remove(tag)
                        } else {
                            selectedTags.insert(tag)
                        }
                    }) {
                        Text(tag.name)
                            .font(.body.bold())
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(selectedTags.contains(tag) ? Color.mint : Color.gray.opacity(0.2))
                            .foregroundColor(selectedTags.contains(tag) ? .white : .primary)
                            .cornerRadius(20)
                            .multilineTextAlignment(.leading)
                           
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
    
    var selectionFooter: some View {
        
            
            // THE BUTTON that takes you to the next page
            NavigationLink(
                destination: WarningView(includeTags: selectedTags))
            {
                HStack {
                    Text("Continue")
                    Image(systemName: "arrow.right")
                }
                .font(.headline)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.mint)
                .cornerRadius(15)
                .padding(.horizontal, 40)
                .shadow(color: .mint.opacity(0.3), radius: 10, x: 0, y: 5)
            
            
            Spacer()
        }
        }
    }



// MARK: - 3. Warnings PAGE (The Third Page)
struct WarningView: View {
    let includeTags: Set<Tag>
    @State private var selectedTags: Set<Tag> = []
    
    
    // Grouping tags by category
    let themes = excludeTags.filter { $0.category == "ThemesExclude" }
    let warnings = excludeTags.filter { $0.category == "WarningsExclude" }
    let romance = excludeTags.filter { $0.category == "RomanceExclude" }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 25) {
                tagSection(title: "Warnings", tags: warnings)
                tagSection(title: "Themes", tags: themes)
                tagSection(title: "Romance Level", tags: romance)
                
                
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                VStack {
                    Text("Exclude")
                        .font(.system(size: 30, weight: .bold))
                }
            }
        }
        .safeAreaInset(edge: .bottom) {
            if !selectedTags.isEmpty {
                selectionFooter
            }
        }
    }
    // Helper to build sections
    @ViewBuilder
    func tagSection(title: String, tags: [Tag]) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.title2.bold())
            
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 120))], alignment: .leading, spacing: 10) {
                ForEach(tags) { tag in
                    Button(action: {
                        if selectedTags.contains(tag) {
                            selectedTags.remove(tag)
                        } else {
                            selectedTags.insert(tag)
                        }
                    }) {
                        Text(tag.name)
                            .font(.body.bold())
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(selectedTags.contains(tag) ? Color.mint : Color.gray.opacity(0.2))
                            .foregroundColor(selectedTags.contains(tag) ? .white : .primary)
                            .cornerRadius(20)
                            .multilineTextAlignment(.leading)
                        
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
    
    
    var selectionFooter: some View {
            // THE BUTTON that takes you to the next page
            NavigationLink(
                destination: ResultsView(
                    includeTags: includeTags,      // from previous screen
                    excludeTags: selectedTags      // from this screen
                
                           )
                       )
                           {
                              HStack {
                                  Text("Continue")
                                  Image(systemName: "arrow.right")
                              }
                              .font(.headline)
                              .foregroundColor(.white)
                              .frame(maxWidth: .infinity)
                              .padding()
                              .background(Color.mint)
                              .cornerRadius(15)
                              .padding(.horizontal, 40)
                              .shadow(color: .mint.opacity(0.3), radius: 10, x: 0, y: 5)
                          
                          
                          Spacer()
                       }
                   }
            
               }
           

// MARK: - 4. Results PAGE (The Fourth Page)
    struct ResultsView: View {
        let includeTags: Set<Tag>
        let excludeTags: Set<Tag>
        @State private var expandedBookID: UUID? = nil
    
        
        // Filtered books using your existing logic
        var filteredBooks: [Book] {
            BookFilter.filterBooks(
                books: sampleBooks,
                includeTags: includeTags,
                excludeTags: excludeTags
            )
        }
        
        var body: some View {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    
                    // Header
                    Text("Recommended for You")
                        .font(.largeTitle.bold())
                    
                    Text("\(filteredBooks.count) books found")
                        .foregroundColor(.secondary)
                    
                    // Empty state
                    if filteredBooks.isEmpty {
                        VStack(spacing: 12) {
                            Image(systemName: "book.closed")
                                .font(.system(size: 50))
                                .foregroundColor(.gray)
                            
                            Text("No matches found")
                                .font(.headline)
                            
                            Text("Try selecting fewer filters or removing exclusions.")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.top, 50)
                    }
                    
                    // Book list
                    ForEach(filteredBooks) { book in
                        BookCard(
                            book: book,
                            isExpanded: expandedBookID == book.id
                        )
                        .onTapGesture {
                            withAnimation(.spring()) {
                                if expandedBookID == book.id {
                                    expandedBookID = nil
                                } else {
                                    expandedBookID = book.id
                                }
                            }
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Matches")
            .safeAreaInset(edge: .bottom) {

                }
            }
        }
struct BookCard: View {
    let book: Book
    let isExpanded: Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            
            HStack(alignment: .top, spacing: 15) {
                
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: 70, height: 100)
                    .overlay(
                           Image(book.coverImage)
                               .resizable()
                               .scaledToFill()
                               .frame(width: 70, height: 100)
                               .clipped()
                               .cornerRadius(10)
                       )
                
                VStack(alignment: .leading, spacing: 6) {
                    
                    Text(book.title)
                        .font(.headline)
                    
                    Text("by \(book.author)")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    // 👇 Short preview when collapsed
                    if !isExpanded {
                        Text(book.description)
                            .font(.caption)
                            .foregroundColor(.gray)
                            .lineLimit(2)
                    }
                }
            }
            
            // 👇 EXPANDED CONTENT
            if isExpanded {
                VStack(alignment: .leading, spacing: 8) {
                    
                    Text(book.description)
                        .font(.body)
                    
                    // Tags
                    let visibleTags = book.tags.filter { !$0.category.contains("Exclude") }

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack {
                            ForEach(visibleTags, id: \.self) { tag in
                                Text(tag.name)
                                    .font(.caption2.bold())
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 4)
                                    .background(Color.teal.opacity(0.2))
                                    .cornerRadius(8)
                            }
                        }
                    }
             
                }
                .transition(.opacity.combined(with: .slide))
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(15)
        .shadow(color: .black.opacity(0.05), radius: 5)
    }
}

    // MARK: - PREVIEW
    #Preview {
        HomeView()
    }

