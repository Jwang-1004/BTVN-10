import SwiftUI

struct EmptyStateView: View {
    var message: String = "No Data Available"
    var onRetry: (() -> Void)? = nil
    
    var body: some View {
        VStack(spacing: 20) {
            Spacer()
            Image(systemName: "tray.fill")
                .font(.system(size: 80))
                .foregroundColor(.gray.opacity(0.5))
            
            Text(message)
                .font(.headline)
                .foregroundColor(.gray)
            
            if let retry = onRetry {
                Button(action: retry) {
                    Text("Reload Data")
                        .bold()
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
            }
            Spacer()
        }
    }
}
