//
//  ContentView.swift
//  CAAutoFillTextField
//
//  Created by chandanankush on 05/22/2018.
//  Copyright (c) 2018 chandanankush. All rights reserved.
//

import SwiftUI
import CAAutoFillTextField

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
