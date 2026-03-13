//
//  ContentView.swift
//  CAAutoFillTextField
//
//  Created by chandanankush on 05/22/2018.
//  Copyright (c) 2018 chandanankush. All rights reserved.
//

import SwiftUI

struct ContentView: View {

    @State private var cityText: String = ""
    @State private var languageText: String = ""
    @State private var statusMessage: String = ""

    private let cities: [CAAutoCompleteObject] = [
        CAAutoCompleteObject(objName: "New York", objID: 1),
        CAAutoCompleteObject(objName: "New Delhi", objID: 2),
        CAAutoCompleteObject(objName: "New Orleans", objID: 3),
        CAAutoCompleteObject(objName: "Los Angeles", objID: 4),
        CAAutoCompleteObject(objName: "London", objID: 5),
        CAAutoCompleteObject(objName: "Paris", objID: 6),
        CAAutoCompleteObject(objName: "Tokyo", objID: 7),
        CAAutoCompleteObject(objName: "Toronto", objID: 8),
        CAAutoCompleteObject(objName: "Sydney", objID: 9),
        CAAutoCompleteObject(objName: "San Francisco", objID: 10),
    ]

    private let languages: [CAAutoCompleteObject] = [
        CAAutoCompleteObject(objName: "Swift", objID: 1),
        CAAutoCompleteObject(objName: "SwiftUI", objID: 2),
        CAAutoCompleteObject(objName: "Objective-C", objID: 3),
        CAAutoCompleteObject(objName: "Python", objID: 4),
        CAAutoCompleteObject(objName: "JavaScript", objID: 5),
        CAAutoCompleteObject(objName: "Kotlin", objID: 6),
        CAAutoCompleteObject(objName: "Java", objID: 7),
        CAAutoCompleteObject(objName: "TypeScript", objID: 8),
    ]

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    Group {
                        Text("City")
                            .font(.headline)
                        CAAutoFillTextField(
                            text: $cityText,
                            dataSource: cities,
                            onBeginEditing: { statusMessage = "Editing city…" },
                            onEndEditing: { statusMessage = "Done editing city" }
                        )
                    }

                    Group {
                        Text("Language")
                            .font(.headline)
                        CAAutoFillTextField(
                            text: $languageText,
                            dataSource: languages,
                            onBeginEditing: { statusMessage = "Editing language…" },
                            onEndEditing: { statusMessage = "Done editing language" }
                        )
                    }

                    if !statusMessage.isEmpty {
                        Text(statusMessage)
                            .font(.footnote)
                            .foregroundColor(.secondary)
                    }
                }
                .padding()
            }
            .navigationTitle("AutoFill Demo")
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}

struct CAAutoCompleteObject: Identifiable {
    let objName: String
    let objID: Int
    let isSelectable: Bool

    var id: Int { objID }

    init(objName: String, objID: Int, isSelectable: Bool = true) {
        self.objName = objName
        self.objID = objID
        self.isSelectable = isSelectable
    }
}

struct CAAutoFillTextField: View {

    @Binding var text: String
    let dataSource: [CAAutoCompleteObject]
    var canEdit: Bool
    var onBeginEditing: (() -> Void)?
    var onEndEditing: (() -> Void)?

    @State private var suggestions: [CAAutoCompleteObject] = []
    @FocusState private var isFocused: Bool

    private let tableCellHeight: CGFloat = 44
    private let maxVisibleRows = 3

    init(
        text: Binding<String>,
        dataSource: [CAAutoCompleteObject],
        canEdit: Bool = true,
        onBeginEditing: (() -> Void)? = nil,
        onEndEditing: (() -> Void)? = nil
    ) {
        self._text = text
        self.dataSource = dataSource
        self.canEdit = canEdit
        self.onBeginEditing = onBeginEditing
        self.onEndEditing = onEndEditing
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            TextField("", text: $text)
                .textFieldStyle(.roundedBorder)
                .autocorrectionDisabled()
                .disabled(!canEdit)
                .submitLabel(.done)
                .focused($isFocused)
                .font(.system(size: 17))
                .onChange(of: text) { newValue in
                    filterSuggestions(for: newValue)
                }
                .onChange(of: isFocused) { focused in
                    if focused {
                        onBeginEditing?()
                    } else {
                        onEndEditing?()
                        withAnimation(.easeInOut(duration: 0.3)) {
                            suggestions = []
                        }
                    }
                }
                .onSubmit {
                    isFocused = false
                    withAnimation(.easeInOut(duration: 0.3)) {
                        suggestions = []
                    }
                }

            if !suggestions.isEmpty {
                let visibleCount = min(suggestions.count, maxVisibleRows)
                ScrollView {
                    LazyVStack(spacing: 0) {
                        ForEach(suggestions) { suggestion in
                            Button {
                                text = suggestion.objName
                                isFocused = false
                                withAnimation(.easeInOut(duration: 0.3)) {
                                    suggestions = []
                                }
                            } label: {
                                HStack {
                                    Text(suggestion.objName)
                                        .font(.system(size: 14))
                                        .foregroundColor(.primary)
                                    Spacer()
                                }
                                .padding(.horizontal, 12)
                                .frame(height: tableCellHeight)
                            }
                            .buttonStyle(.plain)
                            Divider()
                        }
                    }
                }
                .frame(height: CGFloat(visibleCount) * tableCellHeight)
                .background(Color(.systemBackground))
                .overlay {
                    RoundedRectangle(cornerRadius: 4)
                        .stroke(Color(.separator), lineWidth: 0.5)
                }
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .animation(.easeInOut(duration: 0.3), value: suggestions.isEmpty)
    }

    private func filterSuggestions(for input: String) {
        guard !input.isEmpty else {
            withAnimation(.easeInOut(duration: 0.3)) {
                suggestions = []
            }
            return
        }

        let filtered = dataSource.filter {
            $0.isSelectable && $0.objName.lowercased().contains(input.lowercased())
        }

        withAnimation(.easeInOut(duration: 0.3)) {
            suggestions = filtered
        }
    }
}
