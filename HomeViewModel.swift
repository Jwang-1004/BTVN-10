//
//  HomeViewModel.swift
//  BTVN-10
//
//  Created by Giang Võ Nguyễn Trường on 19/1/26.
//

import Foundation
import Combine

class HomeViewModel: ObservableObject {
    @Published var tasks: [TaskItem] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    
    // API URL từ đề bài
    private let urlString = "https://amock.io/api/researchUTH/tasks"
    
    func fetchTasks() {
        guard let url = URL(string: urlString) else { return }
        
        isLoading = true
        errorMessage = nil
        
        print("🚀 Đang gọi API List: \(urlString)") // Log để kiểm tra
        
        URLSession.shared.dataTask(with: url) { [weak self] data, response, error in
            DispatchQueue.main.async {
                self?.isLoading = false
                
                // 1. Kiểm tra lỗi mạng
                if let error = error {
                    print("❌ Lỗi mạng: \(error.localizedDescription)")
                    self?.errorMessage = "Lỗi kết nối: \(error.localizedDescription)"
                    return
                }
                
                guard let data = data else { return }
                
                // In ra xem API trả về cái gì (để debug nếu decode lỗi)
                if let jsonString = String(data: data, encoding: .utf8) {
                    print("📦 API List Response: \(jsonString)")
                }
                
                do {
                    // 2. Giải mã JSON thật từ Server
                    let decodedTasks = try JSONDecoder().decode([TaskItem].self, from: data)
                    self?.tasks = decodedTasks
                    print("✅ Tải thành công \(decodedTasks.count) tasks")
                } catch {
                    // 3. Nếu lỗi Decode -> Báo lỗi thật, KHÔNG dùng data giả nữa
                    print("❌ Lỗi Decode JSON: \(error)")
                    self?.errorMessage = "Dữ liệu không hợp lệ"
                    self?.tasks = [] // Đảm bảo danh sách rỗng nếu lỗi
                }
            }
        }.resume()
    }
}
