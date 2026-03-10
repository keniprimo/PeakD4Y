import SwiftUI

// MARK: - Alcohol Dose Input View

struct AlcoholDoseInputView: View {
    @Binding var input: AlcoholDoseInput

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Drink type selector
            VStack(alignment: .leading, spacing: 8) {
                Text("What are you drinking?")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        ForEach(AlcoholDrinkType.allCases) { type in
                            DrinkTypeButton(
                                type: type,
                                isSelected: input.drinkType == type
                            ) {
                                input.drinkType = type
                            }
                        }
                    }
                }
            }

            // Items for selected drink type
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text("Drinks")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    Spacer()

                    Button {
                        addItem()
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .foregroundColor(.blue)
                    }
                }

                if input.items.isEmpty {
                    Text("Tap + to add drinks")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .padding(.vertical, 8)
                } else {
                    ForEach($input.items) { $item in
                        AlcoholItemRow(item: $item, drinkType: input.drinkType) {
                            removeItem(item)
                        }
                    }
                }
            }

            // Total units display
            HStack {
                Text("Total Units:")
                    .font(.headline)
                    .foregroundColor(.white)

                Spacer()

                Text(String(format: "%.1f", input.totalStandardUnits))
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.blue)
            }
            .padding()
            .background(Color(white: 0.15))
            .cornerRadius(8)
        }
    }

    private func addItem() {
        let itemTypes = AlcoholItemType.items(for: input.drinkType)
        if let firstType = itemTypes.first {
            let sizes = AlcoholSize.sizes(for: input.drinkType)
            input.items.append(AlcoholItem(type: firstType, size: sizes.first))
        }
    }

    private func removeItem(_ item: AlcoholItem) {
        input.items.removeAll { $0.id == item.id }
    }
}

struct DrinkTypeButton: View {
    let type: AlcoholDrinkType
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                Image(systemName: type.icon)
                    .font(.title2)
                Text(type.rawValue)
                    .font(.caption)
            }
            .foregroundColor(isSelected ? .white : .secondary)
            .frame(width: 70, height: 60)
            .background(isSelected ? Color.blue : Color(white: 0.15))
            .cornerRadius(10)
        }
    }
}

struct AlcoholItemRow: View {
    @Binding var item: AlcoholItem
    let drinkType: AlcoholDrinkType
    let onRemove: () -> Void

    private var availableTypes: [AlcoholItemType] {
        AlcoholItemType.items(for: drinkType)
    }

    private var availableSizes: [AlcoholSize] {
        AlcoholSize.sizes(for: drinkType)
    }

    var body: some View {
        VStack(spacing: 12) {
            HStack {
                // Type picker
                Picker("Type", selection: $item.type) {
                    ForEach(availableTypes) { type in
                        Text(type.rawValue).tag(type)
                    }
                }
                .pickerStyle(.menu)
                .tint(.white)

                Spacer()

                // Quantity stepper
                HStack(spacing: 8) {
                    Button {
                        if item.quantity > 1 { item.quantity -= 1 }
                    } label: {
                        Image(systemName: "minus.circle.fill")
                            .foregroundColor(.secondary)
                    }

                    Text("\(item.quantity)")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(minWidth: 30)

                    Button {
                        item.quantity += 1
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .foregroundColor(.blue)
                    }
                }

                Button(action: onRemove) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.red.opacity(0.7))
                }
            }

            HStack {
                // Size picker (if applicable)
                if !availableSizes.isEmpty {
                    Picker("Size", selection: Binding(
                        get: { item.size ?? availableSizes.first! },
                        set: { item.size = $0 }
                    )) {
                        ForEach(availableSizes) { size in
                            Text(size.rawValue).tag(size)
                        }
                    }
                    .pickerStyle(.menu)
                    .tint(.white)
                }

                Spacer()

                // ABV display/edit
                HStack(spacing: 4) {
                    Text("ABV:")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text("\(Int(item.abv))%")
                        .font(.caption)
                        .foregroundColor(.white)
                }
            }
        }
        .padding()
        .background(Color(white: 0.12))
        .cornerRadius(8)
    }
}

// MARK: - Cannabis Dose Input View

struct CannabisDoseInputView: View {
    @Binding var input: CannabisDoseInput

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Method selector
            VStack(alignment: .leading, spacing: 8) {
                Text("Method")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        ForEach(CannabisMethod.allCases) { method in
                            MethodButton(
                                label: method.rawValue,
                                icon: method.icon,
                                isSelected: input.method == method
                            ) {
                                input.method = method
                            }
                        }
                    }
                }
            }

            // Quantity/Amount based on method
            if input.method.usesThcMg {
                // THC mg input for edibles/tinctures
                VStack(alignment: .leading, spacing: 8) {
                    Text("THC Content")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    HStack {
                        TextField("10", value: $input.thcMg, format: .number)
                            .keyboardType(.numberPad)
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                            .frame(width: 80)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(Color(white: 0.15))
                            .cornerRadius(8)

                        Text("mg THC")
                            .foregroundColor(.secondary)
                    }
                }
            } else {
                // Quantity input
                VStack(alignment: .leading, spacing: 8) {
                    Text("Quantity")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    HStack {
                        Button {
                            if input.quantity > 1 { input.quantity -= 1 }
                        } label: {
                            Image(systemName: "minus.circle.fill")
                                .font(.title)
                                .foregroundColor(.secondary)
                        }

                        Text("\(Int(input.quantity))")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .frame(minWidth: 50)

                        Button {
                            input.quantity += 1
                        } label: {
                            Image(systemName: "plus.circle.fill")
                                .font(.title)
                                .foregroundColor(.blue)
                        }

                        Text(quantityLabel)
                            .foregroundColor(.secondary)
                    }
                }

                // Size selector for joints/blunts
                if input.method.usesSizeSelector {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Size")
                            .font(.subheadline)
                            .foregroundColor(.secondary)

                        HStack(spacing: 10) {
                            ForEach(CannabisSize.allCases) { size in
                                Button {
                                    input.size = size
                                } label: {
                                    Text(size.rawValue)
                                        .font(.subheadline)
                                        .foregroundColor(input.size == size ? .white : .secondary)
                                        .padding(.horizontal, 16)
                                        .padding(.vertical, 8)
                                        .background(input.size == size ? Color.green : Color(white: 0.15))
                                        .cornerRadius(8)
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    private var quantityLabel: String {
        switch input.method {
        case .joint: return "joint\(input.quantity > 1 ? "s" : "")"
        case .blunt: return "blunt\(input.quantity > 1 ? "s" : "")"
        case .bong: return "hit\(input.quantity > 1 ? "s" : "")"
        case .vape: return "puff\(input.quantity > 1 ? "s" : "")"
        default: return ""
        }
    }
}

struct MethodButton: View {
    let label: String
    let icon: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.title3)
                Text(label)
                    .font(.caption2)
            }
            .foregroundColor(isSelected ? .white : .secondary)
            .frame(width: 65, height: 55)
            .background(isSelected ? Color.green : Color(white: 0.15))
            .cornerRadius(10)
        }
    }
}

// MARK: - MDMA Dose Input View

struct MDMADoseInputView: View {
    @Binding var input: MDMADoseInput

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Input type selector
            HStack(spacing: 10) {
                ForEach(MDMAInputType.allCases) { type in
                    Button {
                        input.inputType = type
                    } label: {
                        Text(type.rawValue)
                            .font(.subheadline)
                            .fontWeight(input.inputType == type ? .semibold : .regular)
                            .foregroundColor(input.inputType == type ? .white : .secondary)
                            .padding(.horizontal, 20)
                            .padding(.vertical, 10)
                            .background(input.inputType == type ? Color.pink : Color(white: 0.15))
                            .cornerRadius(8)
                    }
                }
            }

            // Amount input
            if input.inputType == .pills {
                // Pills stepper
                VStack(alignment: .leading, spacing: 8) {
                    Text("Number of pills")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    HStack {
                        Button {
                            if input.pills > 1 { input.pills -= 1 }
                        } label: {
                            Image(systemName: "minus.circle.fill")
                                .font(.title)
                                .foregroundColor(.secondary)
                        }

                        Text("\(input.pills)")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .frame(minWidth: 50)

                        Button {
                            input.pills += 1
                        } label: {
                            Image(systemName: "plus.circle.fill")
                                .font(.title)
                                .foregroundColor(.pink)
                        }
                    }
                }
            } else {
                // mg input
                VStack(alignment: .leading, spacing: 8) {
                    Text("Amount (mg)")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    HStack {
                        TextField("100", value: $input.mgDose, format: .number)
                            .keyboardType(.numberPad)
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                            .frame(width: 100)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(Color(white: 0.15))
                            .cornerRadius(8)

                        Text("mg")
                            .foregroundColor(.secondary)
                    }
                }
            }

            // Re-dose toggle
            Toggle(isOn: $input.hasRedose) {
                Text("Re-dose?")
                    .foregroundColor(.white)
            }
            .tint(.pink)

            if input.hasRedose {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Re-dose amount (mg)")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    HStack {
                        TextField("50", value: $input.redoseMg, format: .number)
                            .keyboardType(.numberPad)
                            .font(.title3)
                            .foregroundColor(.white)
                            .frame(width: 80)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(Color(white: 0.15))
                            .cornerRadius(8)

                        Text("mg")
                            .foregroundColor(.secondary)

                        Spacer()

                        if let redoseTime = input.redoseTime {
                            DatePicker("", selection: Binding(
                                get: { redoseTime },
                                set: { input.redoseTime = $0 }
                            ), displayedComponents: .hourAndMinute)
                            .labelsHidden()
                        } else {
                            Button("Set time") {
                                input.redoseTime = Date()
                            }
                            .font(.caption)
                            .foregroundColor(.blue)
                        }
                    }
                }
            }
        }
    }
}

// MARK: - Cocaine Dose Input View

struct CocaineDoseInputView: View {
    @Binding var input: CocaineDoseInput

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Method selector
            VStack(alignment: .leading, spacing: 8) {
                Text("Method")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack(spacing: 10) {
                    ForEach(CocaineMethod.allCases) { method in
                        Button {
                            input.method = method
                        } label: {
                            Text(method.rawValue)
                                .font(.subheadline)
                                .foregroundColor(input.method == method ? .white : .secondary)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 10)
                                .background(input.method == method ? Color.orange : Color(white: 0.15))
                                .cornerRadius(8)
                        }
                    }
                }
            }

            if input.method.showCrackWarning {
                HStack(spacing: 8) {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .foregroundColor(.red)
                    Text("Smoking crack cocaine significantly increases cardiovascular risk and addiction potential")
                        .font(.caption)
                        .foregroundColor(.red)
                }
                .padding()
                .background(Color.red.opacity(0.1))
                .cornerRadius(8)
            }

            // Input type selector
            HStack(spacing: 10) {
                ForEach(CocaineInputType.allCases) { type in
                    Button {
                        input.inputType = type
                    } label: {
                        Text(type.rawValue)
                            .font(.subheadline)
                            .fontWeight(input.inputType == type ? .semibold : .regular)
                            .foregroundColor(input.inputType == type ? .white : .secondary)
                            .padding(.horizontal, 20)
                            .padding(.vertical, 10)
                            .background(input.inputType == type ? Color.orange : Color(white: 0.15))
                            .cornerRadius(8)
                    }
                }
            }

            if input.inputType == .lines {
                // Lines input
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Button {
                            if input.lines > 1 { input.lines -= 1 }
                        } label: {
                            Image(systemName: "minus.circle.fill")
                                .font(.title)
                                .foregroundColor(.secondary)
                        }

                        Text("\(input.lines)")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .frame(minWidth: 50)

                        Button {
                            input.lines += 1
                        } label: {
                            Image(systemName: "plus.circle.fill")
                                .font(.title)
                                .foregroundColor(.orange)
                        }

                        Text("line\(input.lines > 1 ? "s" : "")")
                            .foregroundColor(.secondary)
                    }

                    // Line size
                    HStack(spacing: 10) {
                        ForEach(CocaineLineSize.allCases) { size in
                            Button {
                                input.lineSize = size
                            } label: {
                                VStack(spacing: 4) {
                                    Text(size.rawValue)
                                        .font(.subheadline)
                                    Text("~\(Int(size.mgEstimate))mg")
                                        .font(.caption2)
                                }
                                .foregroundColor(input.lineSize == size ? .white : .secondary)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 8)
                                .background(input.lineSize == size ? Color.orange.opacity(0.8) : Color(white: 0.15))
                                .cornerRadius(8)
                            }
                        }
                    }
                }
            } else {
                // Grams input
                VStack(alignment: .leading, spacing: 8) {
                    Text("Amount (grams)")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    HStack {
                        TextField("0.5", value: $input.grams, format: .number)
                            .keyboardType(.decimalPad)
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                            .frame(width: 80)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(Color(white: 0.15))
                            .cornerRadius(8)

                        Text("g")
                            .foregroundColor(.secondary)
                    }
                }
            }
        }
    }
}

// MARK: - Ketamine Dose Input View

struct KetamineDoseInputView: View {
    @Binding var input: KetamineDoseInput

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Method selector
            VStack(alignment: .leading, spacing: 8) {
                Text("Method")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack(spacing: 10) {
                    ForEach(KetamineMethod.allCases) { method in
                        Button {
                            input.method = method
                        } label: {
                            Text(method.rawValue)
                                .font(.subheadline)
                                .foregroundColor(input.method == method ? .white : .secondary)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 10)
                                .background(input.method == method ? Color.cyan : Color(white: 0.15))
                                .cornerRadius(8)
                        }
                    }
                }
            }

            if input.method.showIMWarning {
                HStack(spacing: 8) {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .foregroundColor(.yellow)
                    Text("IM injection requires sterile technique and precise dosing")
                        .font(.caption)
                        .foregroundColor(.yellow)
                }
                .padding()
                .background(Color.yellow.opacity(0.1))
                .cornerRadius(8)
            }

            // Input type
            HStack(spacing: 10) {
                ForEach(KetamineInputType.allCases) { type in
                    Button {
                        input.inputType = type
                    } label: {
                        Text(type.rawValue)
                            .font(.subheadline)
                            .fontWeight(input.inputType == type ? .semibold : .regular)
                            .foregroundColor(input.inputType == type ? .white : .secondary)
                            .padding(.horizontal, 20)
                            .padding(.vertical, 10)
                            .background(input.inputType == type ? Color.cyan : Color(white: 0.15))
                            .cornerRadius(8)
                    }
                }
            }

            if input.inputType == .bumps {
                HStack {
                    Button {
                        if input.bumps > 1 { input.bumps -= 1 }
                    } label: {
                        Image(systemName: "minus.circle.fill")
                            .font(.title)
                            .foregroundColor(.secondary)
                    }

                    Text("\(input.bumps)")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(minWidth: 50)

                    Button {
                        input.bumps += 1
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title)
                            .foregroundColor(.cyan)
                    }

                    Text("bump\(input.bumps > 1 ? "s" : "") (~\(input.bumps * 30)mg)")
                        .foregroundColor(.secondary)
                }
            } else {
                HStack {
                    TextField("50", value: $input.mg, format: .number)
                        .keyboardType(.numberPad)
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(width: 80)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(Color(white: 0.15))
                        .cornerRadius(8)

                    Text("mg")
                        .foregroundColor(.secondary)
                }
            }
        }
    }
}

// MARK: - Psychedelics Dose Input View

struct PsychedelicsDoseInputView: View {
    @Binding var input: PsychedelicsDoseInput

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Type selector
            VStack(alignment: .leading, spacing: 8) {
                Text("Substance")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack(spacing: 10) {
                    ForEach(PsychedelicType.allCases) { type in
                        Button {
                            input.type = type
                        } label: {
                            VStack(spacing: 4) {
                                Image(systemName: type.icon)
                                    .font(.title3)
                                Text(type.rawValue)
                                    .font(.caption)
                            }
                            .foregroundColor(input.type == type ? .white : .secondary)
                            .frame(width: 70, height: 55)
                            .background(input.type == type ? Color.purple : Color(white: 0.15))
                            .cornerRadius(10)
                        }
                    }
                }
            }

            // Type-specific inputs
            switch input.type {
            case .lsd:
                lsdInputs
            case .mushrooms:
                mushroomInputs
            case .dmt:
                dmtInputs
            }
        }
    }

    private var lsdInputs: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Tabs
            VStack(alignment: .leading, spacing: 8) {
                Text("Number of tabs")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack {
                    Button {
                        if input.lsdTabs > 1 { input.lsdTabs -= 1 }
                    } label: {
                        Image(systemName: "minus.circle.fill")
                            .font(.title)
                            .foregroundColor(.secondary)
                    }

                    Text("\(input.lsdTabs)")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(minWidth: 50)

                    Button {
                        input.lsdTabs += 1
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title)
                            .foregroundColor(.purple)
                    }

                    Text("tab\(input.lsdTabs > 1 ? "s" : "")")
                        .foregroundColor(.secondary)
                }
            }

            // Estimated μg (optional)
            VStack(alignment: .leading, spacing: 8) {
                Text("Estimated μg per tab (optional)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack {
                    TextField("100", value: $input.lsdUg, format: .number)
                        .keyboardType(.numberPad)
                        .font(.title3)
                        .foregroundColor(.white)
                        .frame(width: 80)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(Color(white: 0.15))
                        .cornerRadius(8)

                    Text("μg")
                        .foregroundColor(.secondary)
                }
            }
        }
    }

    private var mushroomInputs: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Dried weight (grams)")
                .font(.subheadline)
                .foregroundColor(.secondary)

            HStack {
                Button {
                    if input.mushroomGrams > 0.5 { input.mushroomGrams -= 0.5 }
                } label: {
                    Image(systemName: "minus.circle.fill")
                        .font(.title)
                        .foregroundColor(.secondary)
                }

                Text(String(format: "%.1f", input.mushroomGrams))
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .frame(minWidth: 60)

                Button {
                    input.mushroomGrams += 0.5
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .font(.title)
                        .foregroundColor(.purple)
                }

                Text("g dried")
                    .foregroundColor(.secondary)
            }

            // Dose guidance
            Text(doseGuidance(for: input.mushroomGrams))
                .font(.caption)
                .foregroundColor(.secondary)
                .padding(.top, 4)
        }
    }

    private func doseGuidance(for grams: Double) -> String {
        switch grams {
        case ..<1: return "Microdose to light dose"
        case 1..<2: return "Light to moderate dose"
        case 2..<3.5: return "Moderate to strong dose"
        case 3.5..<5: return "Strong dose"
        default: return "Heroic dose"
        }
    }

    private var dmtInputs: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Method
            VStack(alignment: .leading, spacing: 8) {
                Text("Method")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack(spacing: 10) {
                    ForEach(DMTMethod.allCases) { method in
                        Button {
                            input.dmtMethod = method
                        } label: {
                            Text(method.rawValue)
                                .font(.subheadline)
                                .foregroundColor(input.dmtMethod == method ? .white : .secondary)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 8)
                                .background(input.dmtMethod == method ? Color.purple : Color(white: 0.15))
                                .cornerRadius(8)
                        }
                    }
                }
            }

            // mg input
            VStack(alignment: .leading, spacing: 8) {
                Text("Amount (mg)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack {
                    TextField("30", value: $input.dmtMg, format: .number)
                        .keyboardType(.numberPad)
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(width: 80)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(Color(white: 0.15))
                        .cornerRadius(8)

                    Text("mg")
                        .foregroundColor(.secondary)
                }

                Text(dmtDoseGuidance(for: input.dmtMg))
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
    }

    private func dmtDoseGuidance(for mg: Double) -> String {
        switch mg {
        case ..<15: return "Light dose"
        case 15..<30: return "Moderate dose"
        case 30..<50: return "Strong dose (breakthrough possible)"
        default: return "Very strong dose (breakthrough likely)"
        }
    }
}

// MARK: - Opioid Dose Input View

struct OpioidDoseInputView: View {
    @Binding var input: OpioidDoseInput
    var showTypeSelector: Bool = true  // Hide when specific opioid already selected

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Type selector (only show if not pre-selected)
            if showTypeSelector {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Type")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(OpioidType.allCases) { type in
                                Button {
                                    input.type = type
                                    input.mg = type.standardDoseMg
                                } label: {
                                    Text(type.shortName)
                                        .font(.caption)
                                        .foregroundColor(input.type == type ? .white : .secondary)
                                        .padding(.horizontal, 10)
                                        .padding(.vertical, 8)
                                        .background(input.type == type ? Color.red : Color(white: 0.15))
                                        .cornerRadius(6)
                                }
                            }
                        }
                    }
                }
            }

            // Method selector
            VStack(alignment: .leading, spacing: 8) {
                Text("Method")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack(spacing: 8) {
                    ForEach(OpioidMethod.allCases) { method in
                        Button {
                            input.method = method
                        } label: {
                            Text(method.rawValue)
                                .font(.caption)
                                .foregroundColor(input.method == method ? .white : .secondary)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 8)
                                .background(input.method == method ? Color.red.opacity(0.8) : Color(white: 0.15))
                                .cornerRadius(6)
                        }
                    }
                }
            }

            if input.showIVWarning {
                HStack(spacing: 8) {
                    Image(systemName: "exclamationmark.octagon.fill")
                        .foregroundColor(.red)
                    Text("IV use dramatically increases overdose risk. Always have naloxone available.")
                        .font(.caption)
                        .foregroundColor(.red)
                }
                .padding()
                .background(Color.red.opacity(0.15))
                .cornerRadius(8)
            }

            // Amount
            if input.type.usesPills {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Number of pills")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    HStack {
                        Button {
                            if input.pills > 1 { input.pills -= 1 }
                        } label: {
                            Image(systemName: "minus.circle.fill")
                                .font(.title)
                                .foregroundColor(.secondary)
                        }

                        Text("\(input.pills)")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .frame(minWidth: 50)

                        Button {
                            input.pills += 1
                        } label: {
                            Image(systemName: "plus.circle.fill")
                                .font(.title)
                                .foregroundColor(.red)
                        }

                        Text("(\(Int(Double(input.pills) * input.type.mgPerPill))mg)")
                            .foregroundColor(.secondary)
                    }
                }
            } else {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Amount")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    HStack {
                        TextField("", value: $input.mg, format: .number)
                            .keyboardType(.decimalPad)
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                            .frame(width: 80)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(Color(white: 0.15))
                            .cornerRadius(8)

                        Text(input.type == .fentanyl ? "μg" : "mg")
                            .foregroundColor(.secondary)
                    }
                }
            }
        }
    }
}

// MARK: - Nicotine Dose Input View

struct NicotineDoseInputView: View {
    @Binding var input: NicotineDoseInput

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Method selector
            VStack(alignment: .leading, spacing: 8) {
                Text("Method")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack(spacing: 10) {
                    ForEach(NicotineMethod.allCases) { method in
                        Button {
                            input.method = method
                        } label: {
                            VStack(spacing: 4) {
                                Image(systemName: method.icon)
                                    .font(.title3)
                                Text(method.rawValue)
                                    .font(.caption2)
                                    .lineLimit(1)
                            }
                            .foregroundColor(input.method == method ? .white : .secondary)
                            .frame(width: 85, height: 55)
                            .background(input.method == method ? Color.gray : Color(white: 0.15))
                            .cornerRadius(10)
                        }
                    }
                }
            }

            // Method-specific inputs
            switch input.method {
            case .cigarettes:
                cigaretteInputs
            case .vape:
                vapeInputs
            case .pouches:
                pouchInputs
            }
        }
    }

    private var cigaretteInputs: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Number of cigarettes")
                .font(.subheadline)
                .foregroundColor(.secondary)

            HStack {
                Button {
                    if input.cigarettes > 1 { input.cigarettes -= 1 }
                } label: {
                    Image(systemName: "minus.circle.fill")
                        .font(.title)
                        .foregroundColor(.secondary)
                }

                Text("\(input.cigarettes)")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .frame(minWidth: 50)

                Button {
                    input.cigarettes += 1
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .font(.title)
                        .foregroundColor(.gray)
                }
            }
        }
    }

    private var vapeInputs: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Puffs
            VStack(alignment: .leading, spacing: 8) {
                Text("Approximate puffs")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack {
                    Button {
                        if input.vapePuffs > 5 { input.vapePuffs -= 5 }
                    } label: {
                        Image(systemName: "minus.circle.fill")
                            .font(.title)
                            .foregroundColor(.secondary)
                    }

                    Text("\(input.vapePuffs)")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(minWidth: 50)

                    Button {
                        input.vapePuffs += 5
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title)
                            .foregroundColor(.gray)
                    }

                    Text("puffs")
                        .foregroundColor(.secondary)
                }
            }

            Text("— or —")
                .font(.caption)
                .foregroundColor(.secondary)
                .frame(maxWidth: .infinity)

            // Session length
            VStack(alignment: .leading, spacing: 8) {
                Text("Session length (minutes)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack {
                    TextField("0", value: $input.vapeSessionMinutes, format: .number)
                        .keyboardType(.numberPad)
                        .font(.title3)
                        .foregroundColor(.white)
                        .frame(width: 60)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(Color(white: 0.15))
                        .cornerRadius(8)

                    Text("min")
                        .foregroundColor(.secondary)
                }
            }
        }
    }

    private var pouchInputs: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Strength
            VStack(alignment: .leading, spacing: 8) {
                Text("Pouch strength")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack(spacing: 8) {
                    ForEach([4.0, 6.0, 8.0, 12.0, 16.0], id: \.self) { mg in
                        Button {
                            input.pouchMg = mg
                        } label: {
                            Text("\(Int(mg))mg")
                                .font(.subheadline)
                                .foregroundColor(input.pouchMg == mg ? .white : .secondary)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 8)
                                .background(input.pouchMg == mg ? Color.gray : Color(white: 0.15))
                                .cornerRadius(6)
                        }
                    }
                }
            }

            // Number of pouches
            VStack(alignment: .leading, spacing: 8) {
                Text("Number of pouches")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack {
                    Button {
                        if input.pouches > 1 { input.pouches -= 1 }
                    } label: {
                        Image(systemName: "minus.circle.fill")
                            .font(.title)
                            .foregroundColor(.secondary)
                    }

                    Text("\(input.pouches)")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(minWidth: 50)

                    Button {
                        input.pouches += 1
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title)
                            .foregroundColor(.gray)
                    }
                }
            }
        }
    }
}

// MARK: - Benzodiazepine Dose Input View

struct BenzodiazepineDoseInputView: View {
    @Binding var input: BenzodiazepineDoseInput
    var showTypeSelector: Bool = true  // Hide when specific benzo already selected

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Type selector (only show if not pre-selected)
            if showTypeSelector {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Type")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(BenzodiazepineType.allCases) { type in
                                Button {
                                    input.type = type
                                    input.mg = type.typicalDose
                                } label: {
                                    Text(type.shortName)
                                        .font(.caption)
                                        .foregroundColor(input.type == type ? .white : .secondary)
                                        .padding(.horizontal, 10)
                                        .padding(.vertical, 8)
                                        .background(input.type == type ? Color.indigo : Color(white: 0.15))
                                        .cornerRadius(6)
                                }
                            }
                        }
                    }
                }
            }

            // Amount
            VStack(alignment: .leading, spacing: 8) {
                Text("Amount (mg)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack {
                    TextField("", value: $input.mg, format: .number)
                        .keyboardType(.decimalPad)
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(width: 80)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(Color(white: 0.15))
                        .cornerRadius(8)

                    Text("mg")
                        .foregroundColor(.secondary)
                }

                // Equivalence note
                Text("≈ \(String(format: "%.0f", input.mg / input.type.diazepamEquivalent * 10))mg diazepam equivalent")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
    }
}

// MARK: - Generic Dose Input View

struct GenericDoseInputView: View {
    @Binding var input: GenericDoseInput

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Amount")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    TextField("0", value: $input.amount, format: .number)
                        .keyboardType(.decimalPad)
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(Color(white: 0.15))
                        .cornerRadius(8)
                }
                .frame(maxWidth: 100)

                VStack(alignment: .leading, spacing: 4) {
                    Text("Unit")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Picker("Unit", selection: $input.unit) {
                        ForEach(DoseUnit.allCases, id: \.self) { unit in
                            Text(unit.abbreviation).tag(unit)
                        }
                    }
                    .pickerStyle(.menu)
                    .tint(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(Color(white: 0.15))
                    .cornerRadius(8)
                }
            }
        }
    }
}

// MARK: - THC Edible Dose Input View

struct THCEdibleDoseInputView: View {
    @Binding var input: THCEdibleDoseInput

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // THC Content
            VStack(alignment: .leading, spacing: 8) {
                Text("THC Content")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack {
                    TextField("10", value: $input.thcMg, format: .number)
                        .keyboardType(.numberPad)
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(width: 80)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(Color(white: 0.15))
                        .cornerRadius(8)

                    Text("mg THC")
                        .foregroundColor(.secondary)
                }

                // Dose guidance
                Text(edibleDoseGuidance(for: input.thcMg))
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            // Optional CBD
            VStack(alignment: .leading, spacing: 8) {
                Text("CBD Content (optional)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack {
                    TextField("0", value: $input.cbdMg, format: .number)
                        .keyboardType(.numberPad)
                        .font(.title3)
                        .foregroundColor(.white)
                        .frame(width: 80)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(Color(white: 0.15))
                        .cornerRadius(8)

                    Text("mg CBD")
                        .foregroundColor(.secondary)
                }
            }
        }
    }

    private func edibleDoseGuidance(for mg: Double) -> String {
        switch mg {
        case ..<5: return "Microdose"
        case 5..<10: return "Low dose - mild effects"
        case 10..<25: return "Standard dose - moderate effects"
        case 25..<50: return "Strong dose - intense effects"
        default: return "Very strong dose - experienced users only"
        }
    }
}

// MARK: - THC Smoked Dose Input View

struct THCSmokedDoseInputView: View {
    @Binding var input: THCSmokedDoseInput

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Method selector
            VStack(alignment: .leading, spacing: 8) {
                Text("Method")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        ForEach(THCSmokedMethod.allCases) { method in
                            MethodButton(
                                label: method.rawValue,
                                icon: method.icon,
                                isSelected: input.method == method
                            ) {
                                input.method = method
                            }
                        }
                    }
                }
            }

            // Quantity
            VStack(alignment: .leading, spacing: 8) {
                Text("Quantity")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack {
                    Button {
                        if input.quantity > 1 { input.quantity -= 1 }
                    } label: {
                        Image(systemName: "minus.circle.fill")
                            .font(.title)
                            .foregroundColor(.secondary)
                    }

                    Text("\(Int(input.quantity))")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(minWidth: 50)

                    Button {
                        input.quantity += 1
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title)
                            .foregroundColor(.green)
                    }

                    Text(quantityLabel)
                        .foregroundColor(.secondary)
                }
            }

            // Size selector for joints/blunts
            if input.method == .joint || input.method == .blunt {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Size")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    HStack(spacing: 10) {
                        ForEach(CannabisSize.allCases) { size in
                            Button {
                                input.size = size
                            } label: {
                                Text(size.rawValue)
                                    .font(.subheadline)
                                    .foregroundColor(input.size == size ? .white : .secondary)
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 8)
                                    .background(input.size == size ? Color.green : Color(white: 0.15))
                                    .cornerRadius(8)
                            }
                        }
                    }
                }
            }
        }
    }

    private var quantityLabel: String {
        switch input.method {
        case .joint: return "joint\(input.quantity > 1 ? "s" : "")"
        case .blunt: return "blunt\(input.quantity > 1 ? "s" : "")"
        case .bong: return "hit\(input.quantity > 1 ? "s" : "")"
        case .pipe: return "bowl\(input.quantity > 1 ? "s" : "")"
        case .vape: return "puff\(input.quantity > 1 ? "s" : "")"
        }
    }
}

// MARK: - THC Concentrate Dose Input View

struct THCConcentrateDoseInputView: View {
    @Binding var input: THCConcentrateDoseInput

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Method selector
            VStack(alignment: .leading, spacing: 8) {
                Text("Method")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack(spacing: 10) {
                    ForEach(ConcentrateMethod.allCases) { method in
                        Button {
                            input.method = method
                        } label: {
                            Text(method.rawValue)
                                .font(.subheadline)
                                .foregroundColor(input.method == method ? .white : .secondary)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 10)
                                .background(input.method == method ? Color.green : Color(white: 0.15))
                                .cornerRadius(8)
                        }
                    }
                }
            }

            // Number of hits
            VStack(alignment: .leading, spacing: 8) {
                Text("Number of hits")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack {
                    Button {
                        if input.hits > 1 { input.hits -= 1 }
                    } label: {
                        Image(systemName: "minus.circle.fill")
                            .font(.title)
                            .foregroundColor(.secondary)
                    }

                    Text("\(input.hits)")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(minWidth: 50)

                    Button {
                        input.hits += 1
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title)
                            .foregroundColor(.green)
                    }
                }
            }

            // Hit size
            VStack(alignment: .leading, spacing: 8) {
                Text("Hit size")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack(spacing: 10) {
                    ForEach(ConcentrateHitSize.allCases) { size in
                        Button {
                            input.size = size
                        } label: {
                            Text(size.rawValue)
                                .font(.subheadline)
                                .foregroundColor(input.size == size ? .white : .secondary)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                                .background(input.size == size ? Color.green : Color(white: 0.15))
                                .cornerRadius(8)
                        }
                    }
                }
            }

            // Warning
            HStack(spacing: 8) {
                Image(systemName: "exclamationmark.triangle.fill")
                    .foregroundColor(.yellow)
                Text("Concentrates are significantly more potent than flower")
                    .font(.caption)
                    .foregroundColor(.yellow)
            }
            .padding()
            .background(Color.yellow.opacity(0.1))
            .cornerRadius(8)
        }
    }
}

// MARK: - LSD Dose Input View

struct LSDDoseInputView: View {
    @Binding var input: LSDDoseInput

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Tabs
            VStack(alignment: .leading, spacing: 8) {
                Text("Number of tabs")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack {
                    Button {
                        if input.tabs > 1 { input.tabs -= 1 }
                    } label: {
                        Image(systemName: "minus.circle.fill")
                            .font(.title)
                            .foregroundColor(.secondary)
                    }

                    Text("\(input.tabs)")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(minWidth: 50)

                    Button {
                        input.tabs += 1
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title)
                            .foregroundColor(.purple)
                    }

                    Text("tab\(input.tabs > 1 ? "s" : "")")
                        .foregroundColor(.secondary)
                }
            }

            // Estimated μg (optional)
            VStack(alignment: .leading, spacing: 8) {
                Text("Estimated μg per tab (optional)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack {
                    TextField("100", value: $input.ugPerTab, format: .number)
                        .keyboardType(.numberPad)
                        .font(.title3)
                        .foregroundColor(.white)
                        .frame(width: 80)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(Color(white: 0.15))
                        .cornerRadius(8)

                    Text("μg")
                        .foregroundColor(.secondary)
                }
            }
        }
    }
}

// MARK: - Mushroom Dose Input View

struct MushroomDoseInputView: View {
    @Binding var input: MushroomDoseInput

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Type selector
            VStack(alignment: .leading, spacing: 8) {
                Text("Type")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack(spacing: 10) {
                    ForEach(MushroomType.allCases) { type in
                        Button {
                            input.type = type
                        } label: {
                            Text(type.shortName.capitalized)
                                .font(.subheadline)
                                .foregroundColor(input.type == type ? .white : .secondary)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 8)
                                .background(input.type == type ? Color.purple : Color(white: 0.15))
                                .cornerRadius(8)
                        }
                    }
                }
            }

            // Weight
            VStack(alignment: .leading, spacing: 8) {
                Text("Dried weight (grams)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack {
                    Button {
                        if input.grams > 0.5 { input.grams -= 0.5 }
                    } label: {
                        Image(systemName: "minus.circle.fill")
                            .font(.title)
                            .foregroundColor(.secondary)
                    }

                    Text(String(format: "%.1f", input.grams))
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(minWidth: 60)

                    Button {
                        input.grams += 0.5
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title)
                            .foregroundColor(.purple)
                    }

                    Text("g dried")
                        .foregroundColor(.secondary)
                }

                // Dose guidance
                Text(doseGuidance(for: input.grams, type: input.type))
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .padding(.top, 4)
            }
        }
    }

    private func doseGuidance(for grams: Double, type: MushroomType) -> String {
        let adjusted = grams / type.standardDoseGrams * 2.0 // Normalize to cubes
        switch adjusted {
        case ..<1: return "Microdose to light dose"
        case 1..<2: return "Light to moderate dose"
        case 2..<3.5: return "Moderate to strong dose"
        case 3.5..<5: return "Strong dose"
        default: return "Heroic dose"
        }
    }
}

// MARK: - DMT Dose Input View

struct DMTDoseInputView: View {
    @Binding var input: DMTDoseInput

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Method
            VStack(alignment: .leading, spacing: 8) {
                Text("Method")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack(spacing: 10) {
                    ForEach(DMTMethod.allCases) { method in
                        Button {
                            input.method = method
                        } label: {
                            Text(method.rawValue)
                                .font(.subheadline)
                                .foregroundColor(input.method == method ? .white : .secondary)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 8)
                                .background(input.method == method ? Color.purple : Color(white: 0.15))
                                .cornerRadius(8)
                        }
                    }
                }
            }

            // mg input
            VStack(alignment: .leading, spacing: 8) {
                Text("Amount (mg)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack {
                    TextField("30", value: $input.mg, format: .number)
                        .keyboardType(.numberPad)
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(width: 80)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(Color(white: 0.15))
                        .cornerRadius(8)

                    Text("mg")
                        .foregroundColor(.secondary)
                }

                Text(dmtDoseGuidance(for: input.mg))
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
    }

    private func dmtDoseGuidance(for mg: Double) -> String {
        switch mg {
        case ..<15: return "Light dose"
        case 15..<30: return "Moderate dose"
        case 30..<50: return "Strong dose (breakthrough possible)"
        default: return "Very strong dose (breakthrough likely)"
        }
    }
}

// MARK: - Psychedelic mg Dose Input View

struct PsychedelicMgDoseInputView: View {
    @Binding var input: PsychedelicMgDoseInput

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 8) {
                Text("Amount (mg)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack {
                    TextField("", value: $input.mg, format: .number)
                        .keyboardType(.decimalPad)
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(width: 80)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(Color(white: 0.15))
                        .cornerRadius(8)

                    Text("mg")
                        .foregroundColor(.secondary)
                }
            }
        }
    }
}

// MARK: - Ayahuasca Dose Input View

struct AyahuascaDoseInputView: View {
    @Binding var input: AyahuascaDoseInput

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Number of doses
            VStack(alignment: .leading, spacing: 8) {
                Text("Number of doses")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack {
                    Button {
                        if input.doses > 1 { input.doses -= 1 }
                    } label: {
                        Image(systemName: "minus.circle.fill")
                            .font(.title)
                            .foregroundColor(.secondary)
                    }

                    Text("\(input.doses)")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(minWidth: 50)

                    Button {
                        input.doses += 1
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title)
                            .foregroundColor(.purple)
                    }

                    Text("dose\(input.doses > 1 ? "s" : "")")
                        .foregroundColor(.secondary)
                }
            }

            // Strength
            VStack(alignment: .leading, spacing: 8) {
                Text("Brew strength")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack(spacing: 10) {
                    ForEach(AyahuascaStrength.allCases) { strength in
                        Button {
                            input.strength = strength
                        } label: {
                            Text(strength.rawValue)
                                .font(.subheadline)
                                .foregroundColor(input.strength == strength ? .white : .secondary)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                                .background(input.strength == strength ? Color.purple : Color(white: 0.15))
                                .cornerRadius(8)
                        }
                    }
                }
            }
        }
    }
}

// MARK: - Salvia Dose Input View

struct SalviaDoseInputView: View {
    @Binding var input: SalviaDoseInput

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Extract strength
            VStack(alignment: .leading, spacing: 8) {
                Text("Extract strength")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(SalviaExtract.allCases) { extract in
                            Button {
                                input.extract = extract
                            } label: {
                                Text(extract.rawValue)
                                    .font(.subheadline)
                                    .foregroundColor(input.extract == extract ? .white : .secondary)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 8)
                                    .background(input.extract == extract ? Color.purple : Color(white: 0.15))
                                    .cornerRadius(8)
                            }
                        }
                    }
                }
            }

            // Number of hits
            VStack(alignment: .leading, spacing: 8) {
                Text("Number of hits")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack {
                    Button {
                        if input.hits > 1 { input.hits -= 1 }
                    } label: {
                        Image(systemName: "minus.circle.fill")
                            .font(.title)
                            .foregroundColor(.secondary)
                    }

                    Text("\(input.hits)")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(minWidth: 50)

                    Button {
                        input.hits += 1
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title)
                            .foregroundColor(.purple)
                    }

                    Text("hit\(input.hits > 1 ? "s" : "")")
                        .foregroundColor(.secondary)
                }
            }
        }
    }
}

// MARK: - DXM Dose Input View

struct DXMDoseInputView: View {
    @Binding var input: DXMDoseInput

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Form
            VStack(alignment: .leading, spacing: 8) {
                Text("Form")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack(spacing: 10) {
                    ForEach(DXMForm.allCases) { form in
                        Button {
                            input.form = form
                        } label: {
                            Text(form.rawValue)
                                .font(.subheadline)
                                .foregroundColor(input.form == form ? .white : .secondary)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 8)
                                .background(input.form == form ? Color.cyan : Color(white: 0.15))
                                .cornerRadius(8)
                        }
                    }
                }
            }

            // mg input
            VStack(alignment: .leading, spacing: 8) {
                Text("DXM amount (mg)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack {
                    TextField("200", value: $input.mg, format: .number)
                        .keyboardType(.numberPad)
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(width: 80)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(Color(white: 0.15))
                        .cornerRadius(8)

                    Text("mg")
                        .foregroundColor(.secondary)
                }

                Text(dxmDoseGuidance(for: input.mg))
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            // Warning
            HStack(spacing: 8) {
                Image(systemName: "exclamationmark.triangle.fill")
                    .foregroundColor(.yellow)
                Text("Only use DXM-only products. Avoid products with acetaminophen, guaifenesin, or antihistamines.")
                    .font(.caption)
                    .foregroundColor(.yellow)
            }
            .padding()
            .background(Color.yellow.opacity(0.1))
            .cornerRadius(8)
        }
    }

    private func dxmDoseGuidance(for mg: Double) -> String {
        switch mg {
        case ..<100: return "1st plateau - mild stimulation"
        case 100..<200: return "1st-2nd plateau - euphoria, music enhancement"
        case 200..<400: return "2nd plateau - intoxication, closed-eye visuals"
        case 400..<600: return "3rd plateau - dissociation, out-of-body"
        default: return "4th plateau - complete dissociation"
        }
    }
}

// MARK: - Nitrous Oxide Dose Input View

struct NitrousOxideDoseInputView: View {
    @Binding var input: NitrousOxideDoseInput

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 8) {
                Text("Number of chargers")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack {
                    Button {
                        if input.chargers > 1 { input.chargers -= 1 }
                    } label: {
                        Image(systemName: "minus.circle.fill")
                            .font(.title)
                            .foregroundColor(.secondary)
                    }

                    Text("\(input.chargers)")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(minWidth: 50)

                    Button {
                        input.chargers += 1
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title)
                            .foregroundColor(.cyan)
                    }

                    Text("charger\(input.chargers > 1 ? "s" : "")")
                        .foregroundColor(.secondary)
                }
            }

            // B12 warning
            HStack(spacing: 8) {
                Image(systemName: "info.circle.fill")
                    .foregroundColor(.blue)
                Text("Regular nitrous use depletes vitamin B12. Consider supplementation.")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .padding()
            .background(Color.blue.opacity(0.1))
            .cornerRadius(8)
        }
    }
}

// MARK: - Poppers Dose Input View

struct PoppersDoseInputView: View {
    @Binding var input: PoppersDoseInput

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 8) {
                Text("Number of hits")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack {
                    Button {
                        if input.hits > 1 { input.hits -= 1 }
                    } label: {
                        Image(systemName: "minus.circle.fill")
                            .font(.title)
                            .foregroundColor(.secondary)
                    }

                    Text("\(input.hits)")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(minWidth: 50)

                    Button {
                        input.hits += 1
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title)
                            .foregroundColor(.gray)
                    }

                    Text("hit\(input.hits > 1 ? "s" : "")")
                        .foregroundColor(.secondary)
                }
            }

            // Warning
            HStack(spacing: 8) {
                Image(systemName: "exclamationmark.triangle.fill")
                    .foregroundColor(.red)
                Text("Never combine with erectile dysfunction medications (Viagra, Cialis) - can cause dangerous blood pressure drop.")
                    .font(.caption)
                    .foregroundColor(.red)
            }
            .padding()
            .background(Color.red.opacity(0.1))
            .cornerRadius(8)
        }
    }
}
