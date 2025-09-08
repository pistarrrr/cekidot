//
//  ScheduleView.swift
//  Cekidot
//
//  Created by Vistar Tiop R on 16/09/25.
//


//import SwiftUI
//
//struct ScheduleView: View {
//    @State private var currentDate = Date()
//    @State private var isCalendarExpanded = false
//    
//    private let calendar = Calendar.current
//    private let dateFormatter: DateFormatter = {
//        let formatter = DateFormatter()
//        formatter.dateFormat = "MMMM yyyy"
//        return formatter
//    }()
//    
//    var body: some View {
//        NavigationView {
//            VStack(spacing: 0) {
//                // Header
//                HStack {
//                    Text("Schedule")
//                        .font(.largeTitle)
//                        .fontWeight(.bold)
//                    Spacer()
//                }
//                .padding(.horizontal, 20)
//                .padding(.top, 10)
//                
//                // Month Navigation
//                HStack {
//                    Button(action: previousMonth) {
//                        Image(systemName: "chevron.left")
//                            .foregroundColor(.blue)
//                            .font(.title2)
//                    }
//                    
//                    Spacer()
//                    
//                    Text(dateFormatter.string(from: currentDate).capitalized)
//                        .font(.title2)
//                        .fontWeight(.medium)
//                    
//                    Spacer()
//                    
//                    Button(action: nextMonth) {
//                        Image(systemName: "chevron.right")
//                            .foregroundColor(.blue)
//                            .font(.title2)
//                    }
//                    
//                    Button(action: {
//                        withAnimation(.easeInOut(duration: 0.3)) {
//                            isCalendarExpanded.toggle()
//                        }
//                    }) {
//                        ZStack {
//                            Circle()
//                                .fill(isCalendarExpanded ? Color.blue : Color.clear)
//                                .frame(width: 35, height: 35)
//                            
//                            Image(systemName: "calendar")
//                                .foregroundColor(isCalendarExpanded ? .white : .primary)
//                                .font(.title2)
//                        }
//                    }
//                    .padding(.leading, 10)
//                }
//                .padding(.horizontal, 20)
//                .padding(.vertical, 15)
//                
//                // Calendar View
//                if isCalendarExpanded {
//                    FullCalendarView(currentDate: $currentDate)
//                        .transition(.opacity.combined(with: .scale))
//                } else {
//                    CalendarWeekView(currentDate: $currentDate)
//                        .transition(.opacity.combined(with: .scale))
//                }
//                
//                // Filter Buttons (only show when calendar is expanded)
//                if isCalendarExpanded {
//                    FilterButtons()
//                        .transition(.opacity.combined(with: .move(edge: .top)))
//                        .padding(.horizontal, 20)
//                        .padding(.bottom, 10)
//                }
//                
//                // Schedule List
//                ScrollView {
//                    LazyVStack(spacing: 12) {
//                        ScheduleItem(
//                            title: "Buat Outline Laporan",
//                            time: "08.00 am - 09.00 am",
//                            backgroundColor: Color(.systemBlue).opacity(0.1),
//                            icon: "doc.text",
//                            isCompleted: true,
//                            isLast: false
//                        )
//                        
//                        ScheduleItem(
//                            title: "Download Asset Presentasi",
//                            time: "09.00 am - 10.00 am",
//                            backgroundColor: Color(.systemOrange).opacity(0.1),
//                            icon: "clock.arrow.circlepath",
//                            isCompleted: false,
//                            isLast: false
//                        )
//                        
//                        ScheduleItem(
//                            title: "Mengumpulkan daftar pustaka",
//                            time: "10.00 am - 11.00 am",
//                            backgroundColor: Color(.systemPink).opacity(0.1),
//                            icon: "book",
//                            isCompleted: false,
//                            isLast: false
//                        )
//                        
//                        ScheduleItem(
//                            title: "Mengumpulkan daftar pustaka",
//                            time: "10.00 am - 11.00 am",
//                            backgroundColor: Color(.systemPink).opacity(0.1),
//                            icon: "book",
//                            isCompleted: false,
//                            isLast: false
//                        )
//                        
//                        ScheduleItem(
//                            title: "Mengumpulkan daftar pustaka",
//                            time: "10.00 am - 11.00 am",
//                            backgroundColor: Color(.systemPink).opacity(0.1),
//                            icon: "book",
//                            isCompleted: false,
//                            isLast: true
//                        )
//                    }
//                    .padding(.horizontal, 20)
//                    .padding(.top, 10)
//                }
//            }
//            .background(Color(.systemGroupedBackground))
//        }
//    }
//    
//    private func previousMonth() {
//        withAnimation(.easeInOut(duration: 0.3)) {
//            if let newDate = calendar.date(byAdding: .month, value: -1, to: currentDate) {
//                currentDate = newDate
//            }
//        }
//    }
//    
//    private func nextMonth() {
//        withAnimation(.easeInOut(duration: 0.3)) {
//            if let newDate = calendar.date(byAdding: .month, value: 1, to: currentDate) {
//                currentDate = newDate
//            }
//        }
//    }
//}
//
//struct FullCalendarView: View {
//    @Binding var currentDate: Date
//    
//    private let calendar = Calendar.current
//    private let weekdays = ["SUN", "MON", "TUE", "WED", "THU", "FRI", "SAT"]
//    
//    var body: some View {
//        VStack(spacing: 15) {
//            // Weekday headers
//            HStack {
//                ForEach(weekdays, id: \.self) { weekday in
//                    Text(weekday)
//                        .font(.caption)
//                        .fontWeight(.medium)
//                        .foregroundColor(.secondary)
//                        .frame(maxWidth: .infinity)
//                }
//            }
//            
//            // Calendar grid
//            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 7), spacing: 8) {
//                ForEach(getDatesForMonth(), id: \.self) { date in
//                    CalendarDayView(date: date, currentDate: currentDate)
//                }
//            }
//        }
//        .padding(.horizontal, 20)
//        .padding(.bottom, 20)
//    }
//    
//    private func getDatesForMonth() -> [Date] {
//        guard let monthRange = calendar.range(of: .day, in: .month, for: currentDate),
//              let firstOfMonth = calendar.date(from: calendar.dateComponents([.year, .month], from: currentDate)) else {
//            return []
//        }
//        
//        let firstWeekday = calendar.component(.weekday, from: firstOfMonth) - 1
//        var dates: [Date] = []
//        
//        // Add empty dates for the beginning of the month
//        for _ in 0..<firstWeekday {
//            if let date = calendar.date(byAdding: .day, value: -(firstWeekday - dates.count), to: firstOfMonth) {
//                dates.append(date)
//            }
//        }
//        
//        // Add dates for the current month
//        for day in monthRange {
//            if let date = calendar.date(byAdding: .day, value: day - 1, to: firstOfMonth) {
//                dates.append(date)
//            }
//        }
//        
//        // Add dates for the next month to complete the grid
//        let remainingDays = 42 - dates.count // 6 rows × 7 days
//        for i in 0..<remainingDays {
//            if let lastDate = dates.last,
//               let date = calendar.date(byAdding: .day, value: 1, to: lastDate) {
//                dates.append(date)
//            }
//        }
//        
//        return dates
//    }
//}
//
//struct CalendarDayView: View {
//    let date: Date
//    let currentDate: Date
//    
//    private let calendar = Calendar.current
//    
//    var body: some View {
//        let day = calendar.component(.day, from: date)
//        let isToday = calendar.isDateInToday(date)
//        let isCurrentMonth = calendar.isDate(date, equalTo: currentDate, toGranularity: .month)
//        let isFirstOfMonth = day == 1 && isCurrentMonth
//        
//        ZStack {
//            if isToday {
//                Circle()
//                    .fill(Color.blue)
//                    .frame(width: 35, height: 35)
//                
//                Text("\(day)")
//                    .font(.system(size: 16, weight: .medium))
//                    .foregroundColor(.white)
//            } else {
//                Text("\(day)")
//                    .font(.system(size: 16, weight: .medium))
//                    .foregroundColor(
//                        isFirstOfMonth ? .blue :
//                        isCurrentMonth ? .primary : .secondary.opacity(0.5)
//                    )
//            }
//        }
//        .frame(maxWidth: .infinity, minHeight: 40)
//    }
//}
//
//struct CalendarWeekView: View {
//    @Binding var currentDate: Date
//    
//    private let calendar = Calendar.current
//    private let weekdays = ["SUN", "MON", "TUE", "WED", "THU", "FRI", "SAT"]
//    
//    var body: some View {
//        VStack(spacing: 10) {
//            // Weekday headers
//            HStack {
//                ForEach(weekdays, id: \.self) { weekday in
//                    Text(weekday)
//                        .font(.caption)
//                        .fontWeight(.medium)
//                        .foregroundColor(.secondary)
//                        .frame(maxWidth: .infinity)
//                }
//            }
//            
//            // Date numbers for current week
//            HStack {
//                ForEach(getCurrentWeekDates(), id: \.self) { date in
//                    CalendarDayView(date: date, currentDate: currentDate)
//                }
//            }
//        }
//        .padding(.horizontal, 20)
//        .padding(.bottom, 20)
//    }
//    
//    private func getCurrentWeekDates() -> [Date] {
//        let today = Date()
//        let startOfWeek = calendar.dateInterval(of: .weekOfYear, for: today)?.start ?? today
//        
//        var dates: [Date] = []
//        for i in 0..<7 {
//            if let date = calendar.date(byAdding: .day, value: i, to: startOfWeek) {
//                dates.append(date)
//            }
//        }
//        return dates
//    }
//}
//
//struct FilterButtons: View {
//    @State private var selectedFilter = "Today"
//    
//    var body: some View {
//        HStack(spacing: 12) {
//            Button(action: {
//                selectedFilter = "Today"
//            }) {
//                Text("Today")
//                    .font(.system(size: 14, weight: .medium))
//                    .foregroundColor(selectedFilter == "Today" ? .white : .primary)
//                    .padding(.horizontal, 20)
//                    .padding(.vertical, 10)
//                    .background(selectedFilter == "Today" ? Color.blue : Color(.systemGray6))
//                    .cornerRadius(20)
//            }
//            
//            Button(action: {
//                selectedFilter = "Big Task"
//            }) {
//                Text("Big Task")
//                    .font(.system(size: 14, weight: .medium))
//                    .foregroundColor(selectedFilter == "Big Task" ? .white : .primary)
//                    .padding(.horizontal, 20)
//                    .padding(.vertical, 10)
//                    .background(selectedFilter == "Big Task" ? Color.blue : Color(.systemGray6))
//                    .cornerRadius(20)
//            }
//            
//            Spacer()
//        }
//    }
//}
//
//struct ScheduleItem: View {
//    let title: String
//    let time: String
//    let backgroundColor: Color
//    let icon: String
//    var isCompleted: Bool = false
//    var isLast: Bool = false
//    
//    var body: some View {
//        HStack(spacing: 0) {
//            // Timeline indicator
//            VStack {
//                Circle()
//                    .fill(isCompleted ? Color.blue : Color.gray.opacity(0.3))
//                    .frame(width: 12, height: 12)
//                
//                if !isLast {
//                    Rectangle()
//                        .fill(Color.blue.opacity(0.3))
//                        .frame(width: 2, height: 60)
//                }
//            }
//            .padding(.trailing, 15)
//            
//            // Content card
//            HStack {
//                VStack(alignment: .leading, spacing: 4) {
//                    HStack {
//                        if isCompleted {
//                            Image(systemName: "checkmark")
//                                .font(.caption)
//                                .foregroundColor(.blue)
//                        }
//                        
//                        Text(title)
//                            .font(.headline)
//                            .fontWeight(.medium)
//                            .multilineTextAlignment(.leading)
//                    }
//                    
//                    Text(time)
//                        .font(.subheadline)
//                        .foregroundColor(.secondary)
//                }
//                
//                Spacer()
//                
//                Image(systemName: icon)
//                    .font(.title2)
//                    .foregroundColor(.primary)
//            }
//            .padding(.all, 16)
//            .background(backgroundColor)
//            .cornerRadius(12)
//        }
//    }
//}
//
//// Preview
//struct ScheduleView_Previews: PreviewProvider {
//    static var previews: some View {
//        ScheduleView()
//    }
//}
//


//import SwiftUI
//import EventKit
//
//// MARK: - Schedule Manager
//class ScheduleManager: ObservableObject {
//    private let eventStore = EKEventStore()
//    @Published var events: [EKEvent] = []
//    @Published var hasCalendarAccess = false
//    @Published var isLoading = false
//    
//    init() {
//        checkCalendarAuthorizationStatus()
//    }
//    
//    private func checkCalendarAuthorizationStatus() {
//        switch EKEventStore.authorizationStatus(for: .event) {
//        case .authorized:
//            hasCalendarAccess = true
//            loadTodayEvents()
//        case .notDetermined:
//            requestCalendarAccess()
//        case .denied, .restricted:
//            hasCalendarAccess = false
//        case .fullAccess:
//            hasCalendarAccess = true
//            loadTodayEvents()
//        case .writeOnly:
//            hasCalendarAccess = true
//            loadTodayEvents()
//        @unknown default:
//            hasCalendarAccess = false
//        }
//    }
//    
//    func checkAuthorizationStatus() {
//        checkCalendarAuthorizationStatus()
//    }
//    
//    private func requestCalendarAccess() {
//        if #available(iOS 17.0, *) {
//            eventStore.requestFullAccessToEvents { [weak self] granted, error in
//                DispatchQueue.main.async {
//                    self?.hasCalendarAccess = granted
//                    if granted {
//                        self?.loadTodayEvents()
//                    }
//                }
//            }
//        } else {
//            eventStore.requestAccess(to: .event) { [weak self] granted, error in
//                DispatchQueue.main.async {
//                    self?.hasCalendarAccess = granted
//                    if granted {
//                        self?.loadTodayEvents()
//                    }
//                }
//            }
//        }
//    }
//    
//    func loadTodayEvents() {
//        isLoading = true
//        let today = Date()
//        loadEvents(for: today)
//    }
//    
//    func loadEvents(for date: Date) {
//        guard hasCalendarAccess else { return }
//        
//        isLoading = true
//        
//        // Create date range for the selected day
//        let calendar = Calendar.current
//        let startOfDay = calendar.startOfDay(for: date)
//        let endOfDay = calendar.date(byAdding: .day, value: 1, to: startOfDay) ?? startOfDay
//        
//        // Create predicate to fetch events
//        let predicate = eventStore.predicateForEvents(
//            withStart: startOfDay,
//            end: endOfDay,
//            calendars: nil
//        )
//        
//        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
//            let fetchedEvents = self?.eventStore.events(matching: predicate) ?? []
//            
//            DispatchQueue.main.async {
//                self?.events = fetchedEvents.sorted { $0.startDate < $1.startDate }
//                self?.isLoading = false
//            }
//        }
//    }
//    
//    func createEvent(title: String, startDate: Date, endDate: Date) -> Bool {
//        guard hasCalendarAccess else { return false }
//        
//        let event = EKEvent(eventStore: eventStore)
//        event.title = title
//        event.startDate = startDate
//        event.endDate = endDate
//        event.calendar = eventStore.defaultCalendarForNewEvents
//        
//        do {
//            try eventStore.save(event, span: .thisEvent)
//            loadTodayEvents() // Refresh the events
//            return true
//        } catch {
//            print("Failed to save event: \(error)")
//            return false
//        }
//    }
//    
//    func deleteEvent(_ event: EKEvent) -> Bool {
//        guard hasCalendarAccess else { return false }
//        
//        do {
//            try eventStore.remove(event, span: .thisEvent)
//            loadTodayEvents() // Refresh the events
//            return true
//        } catch {
//            print("Failed to delete event: \(error)")
//            return false
//        }
//    }
//}
//
//// MARK: - Main Schedule View
//struct ScheduleView: View {
//    @StateObject private var scheduleManager = ScheduleManager()
//    @State private var currentDate = Date()
//    @State private var isCalendarExpanded = false
//    @State private var selectedDate = Date()
//    @State private var showingAddEventSheet = false
//    
//    private let calendar = Calendar.current
//    private let dateFormatter: DateFormatter = {
//        let formatter = DateFormatter()
//        formatter.dateFormat = "MMMM yyyy"
//        return formatter
//    }()
//    
//    var body: some View {
//        NavigationView {
//            VStack(spacing: 0) {
//                // Header
//                HStack {
//                    Text("Schedule")
//                        .font(.largeTitle)
//                        .fontWeight(.bold)
//                    Spacer()
//                    
//                    // Add Event Button
//                    Button(action: {
//                        showingAddEventSheet = true
//                    }) {
//                        Image(systemName: "plus")
//                            .foregroundColor(.blue)
//                            .font(.title2)
//                    }
//                }
//                .padding(.horizontal, 20)
//                .padding(.top, 10)
//                
//                // Month Navigation
//                HStack {
//                    Button(action: previousMonth) {
//                        Image(systemName: "chevron.left")
//                            .foregroundColor(.blue)
//                            .font(.title2)
//                    }
//                    
//                    Spacer()
//                    
//                    Text(dateFormatter.string(from: currentDate).capitalized)
//                        .font(.title2)
//                        .fontWeight(.medium)
//                    
//                    Spacer()
//                    
//                    Button(action: nextMonth) {
//                        Image(systemName: "chevron.right")
//                            .foregroundColor(.blue)
//                            .font(.title2)
//                    }
//                    
//                    Button(action: {
//                        withAnimation(.easeInOut(duration: 0.3)) {
//                            isCalendarExpanded.toggle()
//                        }
//                    }) {
//                        ZStack {
//                            Circle()
//                                .fill(isCalendarExpanded ? Color.blue : Color.clear)
//                                .frame(width: 35, height: 35)
//                            
//                            Image(systemName: "calendar")
//                                .foregroundColor(isCalendarExpanded ? .white : .primary)
//                                .font(.title2)
//                        }
//                    }
//                    .padding(.leading, 10)
//                }
//                .padding(.horizontal, 20)
//                .padding(.vertical, 15)
//                
//                // Calendar View
//                if isCalendarExpanded {
//                    FullCalendarView(
//                        currentDate: $currentDate,
//                        selectedDate: $selectedDate,
//                        onDateSelected: { date in
//                            selectedDate = date
//                            scheduleManager.loadEvents(for: date)
//                        }
//                    )
//                    .transition(.opacity.combined(with: .scale))
//                } else {
//                    CalendarWeekView(
//                        currentDate: $currentDate,
//                        selectedDate: $selectedDate,
//                        onDateSelected: { date in
//                            selectedDate = date
//                            scheduleManager.loadEvents(for: date)
//                        }
//                    )
//                    .transition(.opacity.combined(with: .scale))
//                }
//                
//                // Filter Buttons (only show when calendar is expanded)
//                if isCalendarExpanded {
//                    FilterButtons()
//                        .transition(.opacity.combined(with: .move(edge: .top)))
//                        .padding(.horizontal, 20)
//                        .padding(.bottom, 10)
//                }
//                
//                // Calendar Access Status
//                if !scheduleManager.hasCalendarAccess {
//                    CalendarAccessView {
//                        scheduleManager.checkAuthorizationStatus()
//                    }
//                    .padding(.horizontal, 20)
//                }
//                
//                // Schedule List
//                ScrollView {
//                    LazyVStack(spacing: 12) {
//                        if scheduleManager.isLoading {
//                            ProgressView("Loading events...")
//                                .padding()
//                        } else if scheduleManager.events.isEmpty {
//                            EmptyScheduleView()
//                                .padding()
//                        } else {
//                            ForEach(Array(scheduleManager.events.enumerated()), id: \.element.eventIdentifier) { index, event in
//                                EventScheduleItem(
//                                    event: event,
//                                    isLast: index == scheduleManager.events.count - 1,
//                                    onDelete: {
//                                        _ = scheduleManager.deleteEvent(event)
//                                    }
//                                )
//                            }
//                        }
//                    }
//                    .padding(.horizontal, 20)
//                    .padding(.top, 10)
//                }
//            }
//            .background(Color(.systemGroupedBackground))
//            .sheet(isPresented: $showingAddEventSheet) {
//                AddEventView { title, startDate, endDate in
//                    _ = scheduleManager.createEvent(title: title, startDate: startDate, endDate: endDate)
//                }
//            }
//            .onChange(of: selectedDate) { newDate in
//                scheduleManager.loadEvents(for: newDate)
//            }
//        }
//    }
//    
//    private func previousMonth() {
//        withAnimation(.easeInOut(duration: 0.3)) {
//            if let newDate = calendar.date(byAdding: .month, value: -1, to: currentDate) {
//                currentDate = newDate
//            }
//        }
//    }
//    
//    private func nextMonth() {
//        withAnimation(.easeInOut(duration: 0.3)) {
//            if let newDate = calendar.date(byAdding: .month, value: 1, to: currentDate) {
//                currentDate = newDate
//            }
//        }
//    }
//}
//
//// MARK: - Calendar Access View
//struct CalendarAccessView: View {
//    let onRetry: () -> Void
//    
//    var body: some View {
//        VStack(spacing: 10) {
//            Image(systemName: "calendar.badge.exclamationmark")
//                .font(.largeTitle)
//                .foregroundColor(.orange)
//            
//            Text("Calendar Access Required")
//                .font(.headline)
//            
//            Text("To show your real events, please allow access to your calendar in Settings.")
//                .font(.subheadline)
//                .foregroundColor(.secondary)
//                .multilineTextAlignment(.center)
//            
//            Button("Retry") {
//                onRetry()
//            }
//            .buttonStyle(.borderedProminent)
//        }
//        .padding()
//        .background(Color(.systemBackground))
//        .cornerRadius(12)
//    }
//}
//
//// MARK: - Empty Schedule View
//struct EmptyScheduleView: View {
//    var body: some View {
//        VStack(spacing: 15) {
//            Image(systemName: "calendar")
//                .font(.system(size: 50))
//                .foregroundColor(.gray)
//            
//            Text("No Events Today")
//                .font(.headline)
//                .foregroundColor(.primary)
//            
//            Text("Tap the + button to add a new event")
//                .font(.subheadline)
//                .foregroundColor(.secondary)
//        }
//        .padding(.vertical, 40)
//    }
//}
//
//// MARK: - Add Event View
//struct AddEventView: View {
//    @Environment(\.presentationMode) var presentationMode
//    @State private var title = ""
//    @State private var startDate = Date()
//    @State private var endDate = Date().addingTimeInterval(3600) // 1 hour later
//    
//    let onSave: (String, Date, Date) -> Void
//    
//    var body: some View {
//        NavigationView {
//            Form {
//                Section("Event Details") {
//                    TextField("Event Title", text: $title)
//                    
//                    DatePicker("Start Time", selection: $startDate, displayedComponents: [.date, .hourAndMinute])
//                    
//                    DatePicker("End Time", selection: $endDate, displayedComponents: [.date, .hourAndMinute])
//                }
//            }
//            .navigationTitle("New Event")
//            .navigationBarTitleDisplayMode(.inline)
//            .toolbar {
//                ToolbarItem(placement: .navigationBarLeading) {
//                    Button("Cancel") {
//                        presentationMode.wrappedValue.dismiss()
//                    }
//                }
//                
//                ToolbarItem(placement: .navigationBarTrailing) {
//                    Button("Save") {
//                        onSave(title, startDate, endDate)
//                        presentationMode.wrappedValue.dismiss()
//                    }
//                    .disabled(title.isEmpty)
//                }
//            }
//        }
//    }
//}
//
//// MARK: - Event Schedule Item
//struct EventScheduleItem: View {
//    let event: EKEvent
//    let isLast: Bool
//    let onDelete: () -> Void
//    
//    private var timeString: String {
//        let formatter = DateFormatter()
//        formatter.dateFormat = "HH:mm a"
//        let startTime = formatter.string(from: event.startDate)
//        let endTime = formatter.string(from: event.endDate)
//        return "\(startTime) - \(endTime)"
//    }
//    
//    private var backgroundColor: Color {
//        if let calendarColor = event.calendar.cgColor {
//            return Color(calendarColor).opacity(0.1)
//        }
//        return Color.blue.opacity(0.1)
//    }
//    
//    private var isCompleted: Bool {
//        // You can implement custom logic here
//        // For now, let's say past events are completed
//        event.endDate < Date()
//    }
//    
//    var body: some View {
//        HStack(spacing: 0) {
//            // Timeline indicator
//            VStack {
//                Circle()
//                    .fill(isCompleted ? Color.blue : Color.gray.opacity(0.3))
//                    .frame(width: 12, height: 12)
//                
//                if !isLast {
//                    Rectangle()
//                        .fill(Color.blue.opacity(0.3))
//                        .frame(width: 2, height: 60)
//                }
//            }
//            .padding(.trailing, 15)
//            
//            // Content card
//            HStack {
//                VStack(alignment: .leading, spacing: 4) {
//                    HStack {
//                        if isCompleted {
//                            Image(systemName: "checkmark")
//                                .font(.caption)
//                                .foregroundColor(.blue)
//                        }
//                        
//                        Text(event.title)
//                            .font(.headline)
//                            .fontWeight(.medium)
//                            .multilineTextAlignment(.leading)
//                    }
//                    
//                    Text(timeString)
//                        .font(.subheadline)
//                        .foregroundColor(.secondary)
//                    
//                    if let location = event.location, !location.isEmpty {
//                        Text(location)
//                            .font(.caption)
//                            .foregroundColor(.secondary)
//                    }
//                }
//                
//                Spacer()
//                
//                VStack {
//                    Image(systemName: getEventIcon())
//                        .font(.title2)
//                        .foregroundColor(.primary)
//                    
//                    Spacer()
//                    
//                    Button(action: onDelete) {
//                        Image(systemName: "trash")
//                            .font(.caption)
//                            .foregroundColor(.red)
//                    }
//                }
//            }
//            .padding(.all, 16)
//            .background(backgroundColor)
//            .cornerRadius(12)
//        }
//    }
//    
//    private func getEventIcon() -> String {
//        let title = event.title.lowercased()
//        if title.contains("meeting") || title.contains("call") {
//            return "phone"
//        } else if title.contains("lunch") || title.contains("dinner") {
//            return "fork.knife"
//        } else if title.contains("workout") || title.contains("gym") {
//            return "figure.run"
//        } else {
//            return "calendar"
//        }
//    }
//}
//
//// MARK: - Supporting Views (same as before but with date selection)
//struct FullCalendarView: View {
//    @Binding var currentDate: Date
//    @Binding var selectedDate: Date
//    let onDateSelected: (Date) -> Void
//    
//    private let calendar = Calendar.current
//    private let weekdays = ["SUN", "MON", "TUE", "WED", "THU", "FRI", "SAT"]
//    
//    var body: some View {
//        VStack(spacing: 15) {
//            HStack {
//                ForEach(weekdays, id: \.self) { weekday in
//                    Text(weekday)
//                        .font(.caption)
//                        .fontWeight(.medium)
//                        .foregroundColor(.secondary)
//                        .frame(maxWidth: .infinity)
//                }
//            }
//            
//            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 7), spacing: 8) {
//                ForEach(getDatesForMonth(), id: \.self) { date in
//                    CalendarDayView(
//                        date: date,
//                        currentDate: currentDate,
//                        selectedDate: selectedDate,
//                        onTap: {
//                            selectedDate = date
//                            onDateSelected(date)
//                        }
//                    )
//                }
//            }
//        }
//        .padding(.horizontal, 20)
//        .padding(.bottom, 20)
//    }
//    
//    private func getDatesForMonth() -> [Date] {
//        guard let monthRange = calendar.range(of: .day, in: .month, for: currentDate),
//              let firstOfMonth = calendar.date(from: calendar.dateComponents([.year, .month], from: currentDate)) else {
//            return []
//        }
//        
//        let firstWeekday = calendar.component(.weekday, from: firstOfMonth) - 1
//        var dates: [Date] = []
//        
//        for _ in 0..<firstWeekday {
//            if let date = calendar.date(byAdding: .day, value: -(firstWeekday - dates.count), to: firstOfMonth) {
//                dates.append(date)
//            }
//        }
//        
//        for day in monthRange {
//            if let date = calendar.date(byAdding: .day, value: day - 1, to: firstOfMonth) {
//                dates.append(date)
//            }
//        }
//        
//        let remainingDays = 42 - dates.count
//        for _ in 0..<remainingDays {
//            if let lastDate = dates.last,
//               let date = calendar.date(byAdding: .day, value: 1, to: lastDate) {
//                dates.append(date)
//            }
//        }
//        
//        return dates
//    }
//}
//
//struct CalendarDayView: View {
//    let date: Date
//    let currentDate: Date
//    let selectedDate: Date
//    let onTap: () -> Void
//    
//    private let calendar = Calendar.current
//    
//    var body: some View {
//        let day = calendar.component(.day, from: date)
//        let isToday = calendar.isDateInToday(date)
//        let isSelected = calendar.isDate(date, inSameDayAs: selectedDate)
//        let isCurrentMonth = calendar.isDate(date, equalTo: currentDate, toGranularity: .month)
//        let isFirstOfMonth = day == 1 && isCurrentMonth
//        
//        Button(action: onTap) {
//            ZStack {
//                if isSelected && !isToday {
//                    Circle()
//                        .fill(Color.gray.opacity(0.3))
//                        .frame(width: 35, height: 35)
//                } else if isToday {
//                    Circle()
//                        .fill(Color.blue)
//                        .frame(width: 35, height: 35)
//                }
//                
//                Text("\(day)")
//                    .font(.system(size: 16, weight: .medium))
//                    .foregroundColor(
//                        isToday ? .white :
//                        isSelected ? .primary :
//                        isFirstOfMonth ? .blue :
//                        isCurrentMonth ? .primary : .secondary.opacity(0.5)
//                    )
//            }
//            .frame(maxWidth: .infinity, minHeight: 40)
//        }
//        .buttonStyle(PlainButtonStyle())
//    }
//}
//
//struct CalendarWeekView: View {
//    @Binding var currentDate: Date
//    @Binding var selectedDate: Date
//    let onDateSelected: (Date) -> Void
//    
//    private let calendar = Calendar.current
//    private let weekdays = ["SUN", "MON", "TUE", "WED", "THU", "FRI", "SAT"]
//    
//    var body: some View {
//        VStack(spacing: 10) {
//            HStack {
//                ForEach(weekdays, id: \.self) { weekday in
//                    Text(weekday)
//                        .font(.caption)
//                        .fontWeight(.medium)
//                        .foregroundColor(.secondary)
//                        .frame(maxWidth: .infinity)
//                }
//            }
//            
//            HStack {
//                ForEach(getCurrentWeekDates(), id: \.self) { date in
//                    CalendarDayView(
//                        date: date,
//                        currentDate: currentDate,
//                        selectedDate: selectedDate,
//                        onTap: {
//                            selectedDate = date
//                            onDateSelected(date)
//                        }
//                    )
//                }
//            }
//        }
//        .padding(.horizontal, 20)
//        .padding(.bottom, 20)
//    }
//    
//    private func getCurrentWeekDates() -> [Date] {
//        let today = Date()
//        let startOfWeek = calendar.dateInterval(of: .weekOfYear, for: today)?.start ?? today
//        
//        var dates: [Date] = []
//        for i in 0..<7 {
//            if let date = calendar.date(byAdding: .day, value: i, to: startOfWeek) {
//                dates.append(date)
//            }
//        }
//        return dates
//    }
//}
//
//struct FilterButtons: View {
//    @State private var selectedFilter = "Today"
//    
//    var body: some View {
//        HStack(spacing: 12) {
//            Button(action: { selectedFilter = "Today" }) {
//                Text("Today")
//                    .font(.system(size: 14, weight: .medium))
//                    .foregroundColor(selectedFilter == "Today" ? .white : .primary)
//                    .padding(.horizontal, 20)
//                    .padding(.vertical, 10)
//                    .background(selectedFilter == "Today" ? Color.blue : Color(.systemGray6))
//                    .cornerRadius(20)
//            }
//            
//            Button(action: { selectedFilter = "Big Task" }) {
//                Text("Big Task")
//                    .font(.system(size: 14, weight: .medium))
//                    .foregroundColor(selectedFilter == "Big Task" ? .white : .primary)
//                    .padding(.horizontal, 20)
//                    .padding(.vertical, 10)
//                    .background(selectedFilter == "Big Task" ? Color.blue : Color(.systemGray6))
//                    .cornerRadius(20)
//            }
//            
//            Spacer()
//        }
//    }
//}
//
//// MARK: - Preview
//struct ScheduleView_Previews: PreviewProvider {
//    static var previews: some View {
//        ScheduleView()
//    }
//}


import SwiftUI
import EventKit

// MARK: - Schedule Manager
class ScheduleManager: ObservableObject {
    private let eventStore = EKEventStore()
    @Published var events: [EKEvent] = []
    @Published var hasCalendarAccess = false
    @Published var isLoading = false
    
    init() {
        checkCalendarAuthorizationStatus()
    }
    
    private func checkCalendarAuthorizationStatus() {
        switch EKEventStore.authorizationStatus(for: .event) {
        case .authorized:
            hasCalendarAccess = true
            loadTodayEvents()
        case .notDetermined:
            requestCalendarAccess()
        case .denied, .restricted:
            hasCalendarAccess = false
        case .fullAccess:
            hasCalendarAccess = true
            loadTodayEvents()
        case .writeOnly:
            hasCalendarAccess = true
            loadTodayEvents()
        @unknown default:
            hasCalendarAccess = false
        }
    }
    
    func checkAuthorizationStatus() {
        checkCalendarAuthorizationStatus()
    }
    
    private func requestCalendarAccess() {
        if #available(iOS 17.0, *) {
            eventStore.requestFullAccessToEvents { [weak self] granted, error in
                DispatchQueue.main.async {
                    self?.hasCalendarAccess = granted
                    if granted {
                        self?.loadTodayEvents()
                    }
                }
            }
        } else {
            eventStore.requestAccess(to: .event) { [weak self] granted, error in
                DispatchQueue.main.async {
                    self?.hasCalendarAccess = granted
                    if granted {
                        self?.loadTodayEvents()
                    }
                }
            }
        }
    }
    
    func loadTodayEvents() {
        isLoading = true
        let today = Date()
        loadEvents(for: today)
    }
    
    func loadEvents(for date: Date) {
        guard hasCalendarAccess else { return }
        
        isLoading = true
        
        // Create date range for the selected day
        let calendar = Calendar.current
        let startOfDay = calendar.startOfDay(for: date)
        let endOfDay = calendar.date(byAdding: .day, value: 1, to: startOfDay) ?? startOfDay
        
        // Create predicate to fetch events
        let predicate = eventStore.predicateForEvents(
            withStart: startOfDay,
            end: endOfDay,
            calendars: nil
        )
        
        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            let fetchedEvents = self?.eventStore.events(matching: predicate) ?? []
            
            DispatchQueue.main.async {
                self?.events = fetchedEvents.sorted { $0.startDate < $1.startDate }
                self?.isLoading = false
            }
        }
    }
    
    func createEvent(title: String, startDate: Date, endDate: Date) -> Bool {
        guard hasCalendarAccess else { return false }
        
        let event = EKEvent(eventStore: eventStore)
        event.title = title
        event.startDate = startDate
        event.endDate = endDate
        event.calendar = eventStore.defaultCalendarForNewEvents
        
        do {
            try eventStore.save(event, span: .thisEvent)
            loadTodayEvents() // Refresh the events
            return true
        } catch {
            print("Failed to save event: \(error)")
            return false
        }
    }
    
    func deleteEvent(_ event: EKEvent) -> Bool {
        guard hasCalendarAccess else { return false }
        
        do {
            try eventStore.remove(event, span: .thisEvent)
            loadTodayEvents() // Refresh the events
            return true
        } catch {
            print("Failed to delete event: \(error)")
            return false
        }
    }
}

// MARK: - Main Schedule View
struct ScheduleView: View {
    @StateObject private var scheduleManager = ScheduleManager()
    @State private var currentDate = Date()
    @State private var isCalendarExpanded = false
    @State private var selectedDate = Date()
    @State private var showingAddEventSheet = false
    
    private let calendar = Calendar.current
    private let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM yyyy"
        return formatter
    }()
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Header
                HStack {
                    Text("Schedule")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    Spacer()
                    
                    // Add Event Button
                    Button(action: {
                        showingAddEventSheet = true
                    }) {
                        Image(systemName: "plus")
                            .foregroundColor(.blue)
                            .font(.title2)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 10)
                
                // Month Navigation
                HStack {
                    Button(action: previousMonth) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(.blue)
                            .font(.title2)
                    }
                    
                    Spacer()
                    
                    Text(dateFormatter.string(from: currentDate).capitalized)
                        .font(.title2)
                        .fontWeight(.medium)
                    
                    Spacer()
                    
                    Button(action: nextMonth) {
                        Image(systemName: "chevron.right")
                            .foregroundColor(.blue)
                            .font(.title2)
                    }
                    
                    Button(action: {
                        withAnimation(.easeInOut(duration: 0.3)) {
                            isCalendarExpanded.toggle()
                        }
                    }) {
                        ZStack {
                            Circle()
                                .fill(isCalendarExpanded ? Color.blue : Color.clear)
                                .frame(width: 35, height: 35)
                            
                            Image(systemName: "calendar")
                                .foregroundColor(isCalendarExpanded ? .white : .primary)
                                .font(.title2)
                        }
                    }
                    .padding(.leading, 10)
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 15)
                
                // Calendar View
                if isCalendarExpanded {
                    FullCalendarView(
                        currentDate: $currentDate,
                        selectedDate: $selectedDate,
                        onDateSelected: { date in
                            selectedDate = date
                            scheduleManager.loadEvents(for: date)
                        }
                    )
                    .transition(.opacity.combined(with: .scale))
                } else {
                    CalendarWeekView(
                        currentDate: $currentDate,
                        selectedDate: $selectedDate,
                        onDateSelected: { date in
                            selectedDate = date
                            scheduleManager.loadEvents(for: date)
                        }
                    )
                    .transition(.opacity.combined(with: .scale))
                }
                
                // Filter Buttons (only show when calendar is expanded)
                if isCalendarExpanded {
                    FilterButtons()
                        .transition(.opacity.combined(with: .move(edge: .top)))
                        .padding(.horizontal, 20)
                        .padding(.bottom, 10)
                }
                
                // Calendar Access Status
                if !scheduleManager.hasCalendarAccess {
                    CalendarAccessView {
                        scheduleManager.checkAuthorizationStatus()
                    }
                    .padding(.horizontal, 20)
                }
                
                // Schedule List
                ScrollView {
                    LazyVStack(spacing: 12) {
                        if scheduleManager.isLoading {
                            ProgressView("Loading events...")
                                .padding()
                        } else if scheduleManager.events.isEmpty {
                            EmptyScheduleView()
                                .padding()
                        } else {
                            ForEach(Array(scheduleManager.events.enumerated()), id: \.element.eventIdentifier) { index, event in
                                EventScheduleItem(
                                    event: event,
                                    isLast: false, // Always show connecting line
                                    onDelete: {
                                        _ = scheduleManager.deleteEvent(event)
                                    }
                                )
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 10)
                }
            }
            .background(Color(.systemGroupedBackground))
            .sheet(isPresented: $showingAddEventSheet) {
                AddEventView { title, startDate, endDate in
                    _ = scheduleManager.createEvent(title: title, startDate: startDate, endDate: endDate)
                }
            }
            .onChange(of: selectedDate) { newDate in
                scheduleManager.loadEvents(for: newDate)
            }
        }
    }
    
    private func previousMonth() {
        withAnimation(.easeInOut(duration: 0.3)) {
            if let newDate = calendar.date(byAdding: .month, value: -1, to: currentDate) {
                currentDate = newDate
            }
        }
    }
    
    private func nextMonth() {
        withAnimation(.easeInOut(duration: 0.3)) {
            if let newDate = calendar.date(byAdding: .month, value: 1, to: currentDate) {
                currentDate = newDate
            }
        }
    }
}

// MARK: - Calendar Access View
struct CalendarAccessView: View {
    let onRetry: () -> Void
    
    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: "calendar.badge.exclamationmark")
                .font(.largeTitle)
                .foregroundColor(.orange)
            
            Text("Calendar Access Required")
                .font(.headline)
            
            Text("To show your real events, please allow access to your calendar in Settings.")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
            
            Button("Retry") {
                onRetry()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
    }
}

// MARK: - Empty Schedule View
struct EmptyScheduleView: View {
    var body: some View {
        VStack(spacing: 15) {
            Image(systemName: "calendar")
                .font(.system(size: 50))
                .foregroundColor(.gray)
            
            Text("No Events Today")
                .font(.headline)
                .foregroundColor(.primary)
            
            Text("Tap the + button to add a new event")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .padding(.vertical, 40)
    }
}

// MARK: - Add Event View
struct AddEventView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var title = ""
    @State private var startDate = Date()
    @State private var endDate = Date().addingTimeInterval(3600) // 1 hour later
    
    let onSave: (String, Date, Date) -> Void
    
    var body: some View {
        NavigationView {
            Form {
                Section("Event Details") {
                    TextField("Event Title", text: $title)
                    
                    DatePicker("Start Time", selection: $startDate, displayedComponents: [.date, .hourAndMinute])
                    
                    DatePicker("End Time", selection: $endDate, displayedComponents: [.date, .hourAndMinute])
                }
            }
            .navigationTitle("New Event")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        presentationMode.wrappedValue.dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        onSave(title, startDate, endDate)
                        presentationMode.wrappedValue.dismiss()
                    }
                    .disabled(title.isEmpty)
                }
            }
        }
    }
}

// MARK: - Event Schedule Item
struct EventScheduleItem: View {
    let event: EKEvent
    let isLast: Bool
    let onDelete: () -> Void
    
    private var timeString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "hh:mm a"
        let startTime = formatter.string(from: event.startDate)
        let endTime = formatter.string(from: event.endDate)
        return "\(startTime) - \(endTime)"
    }
    
    private var backgroundColor: Color {
        if let calendarColor = event.calendar.cgColor {
            return Color(calendarColor).opacity(0.1)
        }
        return Color.blue.opacity(0.1)
    }
    
    private var isCompleted: Bool {
        // Past events are completed
        event.endDate < Date()
    }
    
    var body: some View {
        HStack(spacing: 0) {
            // Timeline indicator
            VStack {
                Circle()
                    .fill(isCompleted ? Color.blue : Color.gray.opacity(0.3))
                    .frame(width: 12, height: 12)
                
                // Always show connecting line except for truly last item
                Rectangle()
                    .fill(Color.blue.opacity(0.3))
                    .frame(width: 2, height: 60)
            }
            .padding(.trailing, 15)
            
            // Content card
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        if isCompleted {
                            Image(systemName: "checkmark")
                                .font(.caption)
                                .foregroundColor(.blue)
                        }
                        
                        Text(event.title)
                            .font(.headline)
                            .fontWeight(.medium)
                            .multilineTextAlignment(.leading)
                    }
                    
                    Text(timeString)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    if let location = event.location, !location.isEmpty {
                        Text(location)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                
                Spacer()
                
                VStack {
                    Image(systemName: getEventIcon())
                        .font(.title2)
                        .foregroundColor(.primary)
                    
                    Spacer()
                    
                    Button(action: onDelete) {
                        Image(systemName: "trash")
                            .font(.caption)
                            .foregroundColor(.red)
                    }
                }
            }
            .padding(.all, 16)
            .background(backgroundColor)
            .cornerRadius(12)
        }
    }
    
    private func getEventIcon() -> String {
        let title = event.title.lowercased()
        if title.contains("meeting") || title.contains("call") {
            return "phone"
        } else if title.contains("lunch") || title.contains("dinner") {
            return "fork.knife"
        } else if title.contains("workout") || title.contains("gym") {
            return "figure.run"
        } else {
            return "calendar"
        }
    }
}

// MARK: - Supporting Views (same as before but with date selection)
struct FullCalendarView: View {
    @Binding var currentDate: Date
    @Binding var selectedDate: Date
    let onDateSelected: (Date) -> Void
    
    private let calendar = Calendar.current
    private let weekdays = ["SUN", "MON", "TUE", "WED", "THU", "FRI", "SAT"]
    
    var body: some View {
        VStack(spacing: 15) {
            HStack {
                ForEach(weekdays, id: \.self) { weekday in
                    Text(weekday)
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundColor(.secondary)
                        .frame(maxWidth: .infinity)
                }
            }
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 7), spacing: 8) {
                ForEach(getDatesForMonth(), id: \.self) { date in
                    CalendarDayView(
                        date: date,
                        currentDate: currentDate,
                        selectedDate: selectedDate,
                        onTap: {
                            selectedDate = date
                            onDateSelected(date)
                        }
                    )
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 20)
    }
    
    private func getDatesForMonth() -> [Date] {
        guard let monthRange = calendar.range(of: .day, in: .month, for: currentDate),
              let firstOfMonth = calendar.date(from: calendar.dateComponents([.year, .month], from: currentDate)) else {
            return []
        }
        
        let firstWeekday = calendar.component(.weekday, from: firstOfMonth) - 1
        var dates: [Date] = []
        
        for _ in 0..<firstWeekday {
            if let date = calendar.date(byAdding: .day, value: -(firstWeekday - dates.count), to: firstOfMonth) {
                dates.append(date)
            }
        }
        
        for day in monthRange {
            if let date = calendar.date(byAdding: .day, value: day - 1, to: firstOfMonth) {
                dates.append(date)
            }
        }
        
        let remainingDays = 42 - dates.count
        for i in 0..<remainingDays {
            if let lastDate = dates.last,
               let date = calendar.date(byAdding: .day, value: 1, to: lastDate) {
                dates.append(date)
            }
        }
        
        return dates
    }
}

struct CalendarDayView: View {
    let date: Date
    let currentDate: Date
    let selectedDate: Date
    let onTap: () -> Void
    
    private let calendar = Calendar.current
    
    var body: some View {
        let day = calendar.component(.day, from: date)
        let isToday = calendar.isDateInToday(date)
        let isSelected = calendar.isDate(date, inSameDayAs: selectedDate)
        let isCurrentMonth = calendar.isDate(date, equalTo: currentDate, toGranularity: .month)
        let isFirstOfMonth = day == 1 && isCurrentMonth
        
        Button(action: onTap) {
            ZStack {
                if isSelected && !isToday {
                    Circle()
                        .fill(Color.gray.opacity(0.3))
                        .frame(width: 35, height: 35)
                } else if isToday {
                    Circle()
                        .fill(Color.blue)
                        .frame(width: 35, height: 35)
                }
                
                Text("\(day)")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(
                        isToday ? .white :
                        isSelected ? .primary :
                        isFirstOfMonth ? .blue :
                        isCurrentMonth ? .primary : .secondary.opacity(0.5)
                    )
            }
            .frame(maxWidth: .infinity, minHeight: 40)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct CalendarWeekView: View {
    @Binding var currentDate: Date
    @Binding var selectedDate: Date
    let onDateSelected: (Date) -> Void
    
    private let calendar = Calendar.current
    private let weekdays = ["SUN", "MON", "TUE", "WED", "THU", "FRI", "SAT"]
    
    var body: some View {
        VStack(spacing: 10) {
            HStack {
                ForEach(weekdays, id: \.self) { weekday in
                    Text(weekday)
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundColor(.secondary)
                        .frame(maxWidth: .infinity)
                }
            }
            
            HStack {
                ForEach(getCurrentWeekDates(), id: \.self) { date in
                    CalendarDayView(
                        date: date,
                        currentDate: currentDate,
                        selectedDate: selectedDate,
                        onTap: {
                            selectedDate = date
                            onDateSelected(date)
                        }
                    )
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 20)
    }
    
    private func getCurrentWeekDates() -> [Date] {
        let today = Date()
        let startOfWeek = calendar.dateInterval(of: .weekOfYear, for: today)?.start ?? today
        
        var dates: [Date] = []
        for i in 0..<7 {
            if let date = calendar.date(byAdding: .day, value: i, to: startOfWeek) {
                dates.append(date)
            }
        }
        return dates
    }
}

struct FilterButtons: View {
    @State private var selectedFilter = "Today"
    
    var body: some View {
        HStack(spacing: 12) {
            Button(action: { selectedFilter = "Today" }) {
                Text("Today")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(selectedFilter == "Today" ? .white : .primary)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 10)
                    .background(selectedFilter == "Today" ? Color.blue : Color(.systemGray6))
                    .cornerRadius(20)
            }
            
            Button(action: { selectedFilter = "Big Task" }) {
                Text("Big Task")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(selectedFilter == "Big Task" ? .white : .primary)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 10)
                    .background(selectedFilter == "Big Task" ? Color.blue : Color(.systemGray6))
                    .cornerRadius(20)
            }
            
            Spacer()
        }
    }
}

// MARK: - Preview
struct ScheduleView_Previews: PreviewProvider {
    static var previews: some View {
        ScheduleView()
    }
}
