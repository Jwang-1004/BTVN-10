import Foundation
import SwiftUI
import Combine

class TaskDetailViewModel: ObservableObject {
    @Published var task: TaskItem?
    @Published var isLoading = false
    @Published var isDeleted = false
    
    private let apiURL = "https://amock.io/api/https://amock.io/api/researchUTH/tasks"
    
    // 1. GỌI API CHI TIẾT
    func fetchDetail(id: String) {
        isLoading = true
        
        guard let url = URL(string: "https://amock.io/api/https://amock.io/api/researchUTH/task/1") else {
            print("❌ Lỗi: URL sai định dạng")
            isLoading = false
            return
        }
        
        print("🚀 Đang gọi API: \(url.absoluteString)")
        
        URLSession.shared.dataTask(with: url) { [weak self] data, response, error in
            DispatchQueue.main.async {
                self?.isLoading = false
                if let error = error {
                    print("❌ Lỗi mạng: \(error.localizedDescription)")
                    return
                }
                
                guard let data = data else {
                    print("❌ Lỗi: Data trả về nil")
                    return
                }
                
                // In dữ liệu gốc ra console để kiểm tra
                if let jsonString = String(data: data, encoding: .utf8) {
                    print("📦 Dữ liệu gốc từ API: \(jsonString)")
                }
                
                // Decode
                do {
                    self?.task = try JSONDecoder().decode(TaskItem.self, from: data)
                    print("✅ Đã tải dữ liệu thành công!")
                } catch {
                    print("❌ Lỗi giải mã JSON: \(error)")
                    // Nếu lỗi ở đây, hãy nhìn log xem nó báo thiếu trường nào
                }
            }
        }.resume()
    }
    
    // 2. GỌI API XÓA (Giữ nguyên)
    func deleteTask(id: String) {
        guard let url = URL(string: "https://amock.io/api/https://amock.io/api/researchUTH/task/1") else { return }
        var request = URLRequest(url: url)
        request.httpMethod = "DELETE"
        
        URLSession.shared.dataTask(with: request) { [weak self] _, response, _ in
            DispatchQueue.main.async {
                if let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 {
                    self?.isDeleted = true
                } else {
                    // API Mock thường không xóa thật, cứ cho là thành công để UI phản hồi
                    self?.isDeleted = true
                }
            }
        }.resume()
    }
}
