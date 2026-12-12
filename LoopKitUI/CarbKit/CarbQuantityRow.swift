//
//  CarbQuantityRow.swift
//  LoopKitUI
//
//  Created by Noah Brauner on 7/20/23.
//  Copyright © 2023 LoopKit Authors. All rights reserved.
//

import SwiftUI
import LoopKit

public struct CarbQuantityRow: View {
    @Environment(\.locale) private var locale
    @Binding private var quantity: Double?
    @Binding private var isFocused: Bool
    @FocusState private var amountFocused: Bool

    private let title: String
    private let preferredCarbUnit: LoopUnit

    public init(quantity: Binding<Double?>, isFocused: Binding<Bool>, title: String, preferredCarbUnit: LoopUnit = .gram) {
        self._quantity = quantity
        self._isFocused = isFocused
        self.title = title
        self.preferredCarbUnit = preferredCarbUnit
    }

    public var body: some View {
        let format = CarbAmountFormatStyle(locale: locale)

        HStack(spacing: 2) {
            Text(title)
                .layoutPriority(1)
                .accessibilityHidden(true)

            TextField(title, value: $quantity, format: format, prompt: Text(format.format(0)))
                .keyboardType(.decimalPad)
                .multilineTextAlignment(.trailing)
                .focused($amountFocused)
                .accessibilityLabel(Text(title))
                .accessibilityIdentifier("textField_CarbsAmount")

            Text(QuantityFormatter(for: preferredCarbUnit).localizedUnitStringWithPlurality())
                .foregroundStyle(.secondary)
        }
        .onChange(of: isFocused, initial: true) { _, focused in
            amountFocused = focused
        }
        .onChange(of: amountFocused) { _, focused in
            if isFocused != focused {
                isFocused = focused
            }
        }
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                if amountFocused {
                    Spacer()
                    Button("Done") { amountFocused = false }
                }
            }
        }
    }
}
