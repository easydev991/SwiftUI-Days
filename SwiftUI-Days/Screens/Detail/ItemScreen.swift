import SwiftUI

struct ItemScreen: View {
    @Environment(\.analyticsService) private var analytics
    @Environment(\.currentDate) private var currentDate
    @State private var isEditing = false
    let item: Item

    var body: some View {
        ScrollView {
            ZStack {
                if isEditing {
                    EditItemScreen(oldItem: item) { isEditing = false }
                        .transition(
                            .move(edge: .trailing)
                                .combined(with: .scale)
                                .combined(with: .opacity)
                        )
                } else {
                    regularView
                        .transition(
                            .move(edge: .leading)
                                .combined(with: .scale)
                                .combined(with: .opacity)
                        )
                }
            }
            .animation(.default, value: isEditing)
            .navigationBarTitleDisplayMode(.inline)
        }
        .scrollBounceBehavior(.basedOnSize)
        .trackScreen(.item)
    }
}

private extension ItemScreen {
    var regularView: some View {
        VStack(alignment: .leading, spacing: 20) {
            titleSectionView
            detailsSectionView
            colorTagSectionView
            datePickerView
            displayOptionPickerView
            Spacer()
        }
        .padding()
        .navigationTitle(item.makeDaysCount(to: currentDate))
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                DaysEditButton {
                    analytics.log(.userAction(action: .edit))
                    isEditing.toggle()
                }
                .labelStyle(.titleOnly)
            }
        }
    }

    var titleSectionView: some View {
        ReadSectionView(
            headerText: String(localized: .title),
            bodyText: item.title
        )
        .accessibilityElement()
        .accessibilityLabel(.title)
        .accessibilityValue(item.title)
    }

    @ViewBuilder
    var detailsSectionView: some View {
        if !item.details.isEmpty {
            ReadSectionView(
                headerText: String(localized: .details),
                bodyText: item.details
            )
            .accessibilityElement()
            .accessibilityLabel(.details)
            .accessibilityValue(item.details)
        }
    }

    @ViewBuilder
    var colorTagSectionView: some View {
        if let colorTag = item.colorTag {
            ColorPicker(
                .colorTag,
                selection: .constant(colorTag)
            )
            .bold()
            .disabled(true)
            .padding(.bottom, 4)
        }
    }

    var datePickerView: some View {
        ItemDatePicker(date: .constant(item.timestamp))
            .disabled(true)
    }

    var displayOptionPickerView: some View {
        let value = item.displayOption ?? .day
        return ItemDisplayOptionPicker(displayOption: .constant(value))
            .accessibilityElement()
            .accessibilityLabel(.displayFormat)
            .accessibilityValue(Text(value.localizedTitle))
            .disabled(true)
    }
}

#if DEBUG
#Preview("Много текста, без цветового тега") {
    NavigationStack {
        ItemScreen(item: .singleLong)
    }
}

#Preview("Есть цветовой тег") {
    NavigationStack {
        ItemScreen(item: .singleWithColorTag)
    }
}
#endif
