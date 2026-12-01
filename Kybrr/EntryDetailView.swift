//
//  EntryDetailView.swift
//  Kybrr
//
//  Created by Cole on 11/22/26.
//

import SwiftUI

struct EntryDetailView: View {
    let entry: Entry

    var body: some View {
        ScrollView {
            Text(entry.title)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(4)
            Divider()
            
            Text((try? entry.text()) ?? "(can't decrypt)")
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(4)
        }
        .navigationTitle(entry.createdAt.formatted(date: .long, time: .omitted))
        .navigationBarTitleDisplayMode(.inline)
    }
}
