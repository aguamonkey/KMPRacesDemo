//
//  RacesSwiftUIView.swift
//  iosApp
//
//  Created by Joshua Browne on 06/12/2025.
//

import Foundation

import SwiftUI

struct RacesSwiftUIView: View {
    @StateObject private var viewModel = RacesViewModel()

    var body: some View {
        NavigationView {
            Group {
                if viewModel.isLoading {
                    ProgressView("Loading races…")
                } else if let error = viewModel.errorMessage {
                    VStack(spacing: 8) {
                        Text("Something went wrong")
                            .font(.headline)
                        Text(error)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                } else if viewModel.races.isEmpty {
                    Text("No races available.")
                        .foregroundColor(.secondary)
                } else {
                    List(viewModel.races) { race in
                        VStack(alignment: .leading, spacing: 4) {
                            Text(race.name)
                                .font(.headline)
                            Text(race.venue ?? "Unknown venue")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                            Text(race.startTime)
                                .font(.caption2)
                                .foregroundColor(.secondary)
                        }
                        .padding(.vertical, 4)
                    }
                }
            }
            .navigationTitle("Races (SwiftUI)")
        }
        .task {
            await viewModel.load()
        }
    }
}
