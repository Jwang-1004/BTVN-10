import Foundation
import SwiftUI

struct TaskItem: Identifiable, Codable {
    let id: String
    let title: String
    let description: String
    let status: String
    let deadline: String
    let priority: String
    
    // 1. CodingKeys: Dùng để ánh xạ tên biến.
    // Nếu API trả về tên khác, bạn sửa ở dòng bên phải dấu bằng.
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case description = "content"
        case status
        case deadline
        case priority
    }
    
    // 2. Hàm khởi tạo thủ công (Quan trọng nhất)
    // Giúp xử lý các trường hợp dữ liệu bị sai kiểu hoặc bị thiếu
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        // --- XỬ LÝ ID (Tránh lỗi: Số vs Chuỗi) ---
        // Thử đọc ID là Int trước, nếu được thì đổi sang String. Nếu không thì đọc là String.
        if let idInt = try? container.decode(Int.self, forKey: .id) {
            self.id = String(idInt)
        } else if let idString = try? container.decode(String.self, forKey: .id) {
            self.id = idString
        } else {
            self.id = UUID().uuidString // Đường cùng: Tự tạo ID ngẫu nhiên để không crash
        }
        
        // --- XỬ LÝ CÁC TRƯỜNG KHÁC (Tránh lỗi: Thiếu dữ liệu/Null) ---
        // Dùng decodeIfPresent(...) ?? "Giá trị mặc định"
        
        self.title = try container.decodeIfPresent(String.self, forKey: .title) ?? "Không có tiêu đề"
        
        self.description = try container.decodeIfPresent(String.self, forKey: .description) ?? ""
        
        self.status = try container.decodeIfPresent(String.self, forKey: .status) ?? "Pending"
        
        self.deadline = try container.decodeIfPresent(String.self, forKey: .deadline) ?? "Chưa có hạn"
        
        self.priority = try container.decodeIfPresent(String.self, forKey: .priority) ?? "Medium"
    }
    
    // --- MÀU SẮC GIAO DIỆN (Giữ nguyên) ---
    var textColor: Color {
        switch status {
        case "In Progress": return .blue
        case "Pending": return .orange
        case "Done": return .green
        default: return .gray
        }
    }
    
    var backgroundColor: Color {
        switch status {
        case "In Progress": return Color.blue.opacity(0.1)
        case "Pending": return Color.orange.opacity(0.1)
        case "Done": return Color.green.opacity(0.1)
        default: return Color.gray.opacity(0.1)
        }
    }
}
