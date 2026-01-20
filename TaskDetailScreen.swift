//
//  TaskDetailScreen.swift
//  BTVN-10
//
//  Created by Giang Võ Nguyễn Trường on 20/1/26.
//


import SwiftUI
import Combine
struct TaskDetailScreen: View {
    let taskId: String // Nhận ID từ màn hình Home truyền sang
    @StateObject private var vm = TaskDetailViewModel()
    
    // Biến môi trường để tự đóng màn hình (quay lại Home)
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            if vm.isLoading {
                ProgressView("Đang tải chi tiết...")
            } else if let task = vm.task {
                VStack(alignment: .leading, spacing: 20) {
                    // 1. Tiêu đề & Trạng thái
                    Text(task.title)
                        .font(.largeTitle).bold()
                    
                    HStack {
                        StatusBadge(text: task.priority, color: .red)
                        StatusBadge(text: task.status, color: .blue)
                        Spacer()
                    }
                    
                    Divider()
                    
                    // 2. Nội dung mô tả
                    Text("Description")
                        .font(.headline)
                    Text(task.description)
                        .font(.body)
                        .foregroundColor(.gray)
                    
                    Divider()
                    
                    // 3. Thông tin hạn chót
                    HStack {
                        Image(systemName: "calendar")
                        Text("Deadline: \(task.deadline)")
                    }
                    .foregroundColor(.orange)
                    
                    Spacer()
                }
                .padding()
            } else {
                Text("Không tìm thấy dữ liệu")
            }
        }
        .navigationTitle("Detail")
        .navigationBarTitleDisplayMode(.inline)
        // Nút Thùng rác (Xóa) ở góc trên phải
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: {
                    vm.deleteTask(id: taskId)
                }) {
                    Image(systemName: "trash")
                        .foregroundColor(.red)
                }
            }
        }
        .onAppear {
            // Gọi API lấy chi tiết ngay khi vào màn hình
            vm.fetchDetail(id: taskId)
        }
        // Lắng nghe sự kiện xoá thành công để quay về
        // Cách viết mới cho iOS 17+ (thêm tham số oldValue, newValue)
        .onChange(of: vm.isDeleted) { oldValue, newValue in
            if newValue {
                dismiss()
            }
        }
    }
}

// UI nhỏ cho Badge trạng thái
struct StatusBadge: View {
    let text: String
    let color: Color
    var body: some View {
        Text(text)
            .font(.caption).bold()
            .padding(8)
            .background(color.opacity(0.1))
            .foregroundColor(color)
            .cornerRadius(8)
    }
}
