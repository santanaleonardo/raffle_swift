import SwiftUI
import UIKit

public struct MainContainerView: View {
    @State private var selectedTab: AppTab = .home
    @State private var isDrawerOpen = false

    public enum AppTab {
        case home
        case account
    }

    public init() {}

    public var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                // Main content
                VStack(spacing: 0) {
                    switch selectedTab {
                    case .home:
                        HomeView(openDrawer: {
                            withAnimation(.spring()) {
                                isDrawerOpen = true
                            }
                        })
                    case .account:
                        AccountView(openDrawer: {
                            withAnimation(.spring()) {
                                isDrawerOpen = true
                            }
                        })
                    }
                }
                .disabled(isDrawerOpen)
                .blur(radius: isDrawerOpen ? 3 : 0)
                .overlay {
                    if isDrawerOpen {
                        Color.black.opacity(0.3)
                            .ignoresSafeArea()
                            .onTapGesture {
                                withAnimation(.spring()) {
                                    isDrawerOpen = false
                                }
                            }
                    }
                }

                // Drawer content
                if isDrawerOpen {
                    DrawerContentView(selectedTab: $selectedTab, isDrawerOpen: $isDrawerOpen)
                        .frame(width: geometry.size.width * 0.75)
                        .background(Color(.systemBackground))
                        .transition(.move(edge: .leading))
                        .zIndex(1)
                }
            }
        }
    }
}

struct DrawerContentView: View {
    @Binding var selectedTab: MainContainerView.AppTab
    @Binding var isDrawerOpen: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Header
            VStack(alignment: .leading, spacing: 12) {
                Spacer().frame(height: 60)
                Text("Raffle")
                    .font(.title)
                    .bold()
                Divider()
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 20)

            // Menu Items
            VStack(alignment: .leading, spacing: 8) {
                Button {
                    selectedTab = .home
                    withAnimation(.spring()) {
                        isDrawerOpen = false
                    }
                } label: {
                    HStack(spacing: 16) {
                        Image(systemName: "house.fill")
                            .font(.title3)
                        Text("Home")
                            .font(.headline)
                        Spacer()
                    }
                    .padding()
                    .background(selectedTab == .home ? Color.blue.opacity(0.15) : Color.clear)
                    .foregroundStyle(selectedTab == .home ? Color.blue : Color.primary)
                    .cornerRadius(10)
                }

                Button {
                    selectedTab = .account
                    withAnimation(.spring()) {
                        isDrawerOpen = false
                    }
                } label: {
                    HStack(spacing: 16) {
                        Image(systemName: "person.circle.fill")
                            .font(.title3)
                        Text("My Account")
                            .font(.headline)
                        Spacer()
                    }
                    .padding()
                    .background(selectedTab == .account ? Color.blue.opacity(0.15) : Color.clear)
                    .foregroundStyle(selectedTab == .account ? Color.blue : Color.primary)
                    .cornerRadius(10)
                }
            }
            .padding(.horizontal, 12)

            Spacer()
        }
        .frame(maxHeight: .infinity)
        .background(Color(.systemBackground))
        .edgesIgnoringSafeArea(.vertical)
    }
}
