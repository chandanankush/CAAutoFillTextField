//
//  CAAutoFillTextField
//  Chandan_Controls
//
//  Created by Singh, Chandan F. on 16/05/16.
//  Copyright © 2016 Chandan SIngh. All rights reserved.
//

import SwiftUI

public struct CAAutoFillTextField: View {

    @Binding public var text: String
    public let dataSource: [CAAutoCompleteObject]
    public var canEdit: Bool
    public var onBeginEditing: (() -> Void)?
    public var onEndEditing: (() -> Void)?

    @State private var suggestions: [CAAutoCompleteObject] = []
    @FocusState private var isFocused: Bool

    private let tableCellHeight: CGFloat = 44
    private let maxVisibleRows = 3

    public init(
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

    public var body: some View {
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
                            Button(action: {
                                text = suggestion.objName
                                isFocused = false
                                withAnimation(.easeInOut(duration: 0.3)) {
                                    suggestions = []
                                }
                            }) {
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
                .overlay(
                    RoundedRectangle(cornerRadius: 4)
                        .stroke(Color(.separator), lineWidth: 0.5)
                )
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
