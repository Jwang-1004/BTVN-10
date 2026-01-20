import SwiftUI
import Combine
struct HomeScreen: View {
    @StateObject private var vm = HomeViewModel()
    
    var body: some View {
        NavigationStack {
            ZStack {
                                
                if vm.isLoading {
                    ProgressView()
                } else if vm.tasks.isEmpty {
                    // --- Empty View (Theo yêu cầu) ---
                    VStack(spacing: 16) {
                        Image(systemName: "clipboard")
                            .font(.system(size: 60))
                            .foregroundColor(.gray.opacity(0.5))
                        Text("No Tasks Yet!")
                            .font(.headline)
                        Text("Stay productive — add something to do")
                            .font(.subheadline).foregroundColor(.gray)
                    }
                } else {
                    ScrollView {
                        LazyVStack(spacing: 16) {
                            ForEach(vm.tasks) { task in
                                NavigationLink(destination: TaskDetailScreen(taskId: task.id)) {
                                    TaskCardView(task: task)
                                }
                            }
                        }
                        .padding()
                    }
                    .refreshable { vm.fetchTasks() }
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    HStack {
                        Image(systemName: "checkmark.circle.fill").foregroundColor(.blue)
                        Text("UTH SmartTasks").font(.headline)
                    }
                }
            }
            .onAppear { vm.fetchTasks() }
        }
    }
}

// --- UI COMPONENT: Thẻ Task (Card) ---
struct TaskCardView: View {
    let task: TaskItem
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top, spacing: 12) {
                // Icon checkmark vuông
                Image(systemName: task.status == "Done" ? "checkmark.square.fill" : "square")
                    .foregroundColor(task.status == "Done" ? .blue : .gray)
                    .font(.title2)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(task.title)
                        .font(.headline)
                        .foregroundColor(.black)
                    
                    Text(task.description)
                        .font(.caption)
                        .foregroundColor(.gray)
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)
                }
                Spacer()
            }
            
            Divider()
            
            // Footer: Status & Deadline
            HStack {
                Text("Status: \(task.status)")
                    .font(.caption).bold()
                    .foregroundColor(task.textColor)
                
                Spacer()
                
                Text(task.deadline) // Giả sử deadline format là "14:00 25-03-26"
                    .font(.caption)
                    .foregroundColor(.gray)
                    .padding(4)
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(4)
            }
        }
        .padding()
        .background(task.backgroundColor) // Màu nền thay đổi theo status
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}
