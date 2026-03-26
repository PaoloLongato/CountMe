//
//  ContentView.swift
//  CountMe
//
//  Created by Paolo Longato on 26/03/2026.
//

import SwiftUI
import Observation

struct ContentView: View {
    var body: some View {
        CountersOverviewContainerView()
    }
}

struct CountersOverviewContainerView: View {
    @Environment(\.counterStore) private var counterStore
    @State private var viewModel = CountersViewModel(counterStore: SwiftDataCounterStore.live)

    var body: some View {
        CountersOverviewView(viewModel: viewModel)
            .onAppear {
                viewModel.updateStoreIfNeeded(counterStore)
                viewModel.loadIfNeeded()
            }
    }
}

struct CountersOverviewView: View {
    @Bindable var viewModel: CountersViewModel

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                if viewModel.counters.isEmpty {
                    EmptyCountersView(onAdd: viewModel.presentAddSheet)
                } else {
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(viewModel.counters) { counter in
                                CounterRowView(
                                    counter: counter,
                                    onIncrement: { viewModel.incrementCounter(counter) },
                                    onDecrement: { viewModel.decrementCounter(counter) }
                                )
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.top, 16)
                        .padding(.bottom, 24)
                    }
                }
            }
            .navigationTitle("Counters")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: viewModel.presentAddSheet) {
                        Image(systemName: "plus")
                    }
                    .accessibilityLabel("Add Counter")
                }
            }
            .sheet(isPresented: $viewModel.isAddSheetPresented) {
                AddCounterSheetView(viewModel: viewModel)
            }
        }
    }
}

struct EmptyCountersView: View {
    let onAdd: () -> Void

    var body: some View {
        VStack(spacing: 16) {
            Text("No counters yet")
                .font(.title2)
                .fontWeight(.semibold)
            Text("Add your first counter to start tracking.")
                .font(.body)
                .foregroundStyle(.secondary)
            Button(action: onAdd) {
                Text("Add Counter")
            }
            .buttonStyle(.borderedProminent)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(24)
    }
}

struct CounterRowView: View {
    let counter: Counter
    let onIncrement: () -> Void
    let onDecrement: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(counter.name)
                    .font(.headline)
                Text("\(counter.value)")
                    .font(.title3)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            HStack(spacing: 8) {
                Button(action: onDecrement) {
                    Image(systemName: "minus")
                        .frame(width: 28, height: 28)
                }
                .buttonStyle(.bordered)
                .accessibilityLabel("Decrement")

                Button(action: onIncrement) {
                    Image(systemName: "plus")
                        .frame(width: 28, height: 28)
                }
                .buttonStyle(.borderedProminent)
                .accessibilityLabel("Increment")
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.secondarySystemBackground))
        )
    }
}

struct AddCounterSheetView: View {
    @Bindable var viewModel: CountersViewModel

    var body: some View {
        NavigationStack {
            Form {
                Section("Details") {
                    TextField("Name", text: $viewModel.addName)
                        .textInputAutocapitalization(.words)
                }

                Section("Values") {
                    TextField("Increment", text: $viewModel.addIncrement)
                        .keyboardType(.numberPad)
                        .onChange(of: viewModel.addIncrement) {
                            viewModel.validateAddFields()
                        }

                    if let error = viewModel.addIncrementError {
                        Text(error)
                            .font(.caption)
                            .foregroundStyle(.red)
                    }

                    TextField("Starting Value", text: $viewModel.addStartingValue)
                        .keyboardType(.numberPad)
                        .onChange(of: viewModel.addStartingValue) {
                            viewModel.validateAddFields()
                        }

                    if let error = viewModel.addStartingValueError {
                        Text(error)
                            .font(.caption)
                            .foregroundStyle(.red)
                    }
                }
            }
            .navigationTitle("Add Counter")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        viewModel.cancelAdd()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        viewModel.saveAdd()
                    }
                    .disabled(!viewModel.isSaveEnabled)
                }
            }
        }
    }
}

#Preview("Empty State") {
    let store = PreviewCounterStore(counters: [])
    CountersOverviewContainerView()
        .environment(\.counterStore, store)
}

#Preview("With Counters") {
    let store = PreviewCounterStore(counters: [
        Counter(name: "Pushups", value: 10, increment: 5),
        Counter(name: "Pages", value: 42, increment: 1),
    ])
    CountersOverviewContainerView()
        .environment(\.counterStore, store)
}

private final class PreviewCounterStore: CounterStore {
    private var counters: [Counter]

    init(counters: [Counter]) {
        self.counters = counters
    }

    @MainActor func loadCounters() throws -> [Counter] {
        counters
    }

    @MainActor func addCounter(name: String, startingValue: Int, increment: Int) throws -> Counter {
        let counter = Counter(name: name, value: startingValue, increment: increment)
        counters.append(counter)
        return counter
    }

    @MainActor func updateCounter(_ counter: Counter, newValue: Int) throws {
        counter.value = newValue
    }
}
