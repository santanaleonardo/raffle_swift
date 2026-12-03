import SwiftUI

public struct AccountView: View {
    @State private var viewModel = AccountViewModel()
    var openDrawer: (() -> Void)? = nil

    public init(openDrawer: (() -> Void)? = nil) {
        self.openDrawer = openDrawer
    }

    public var body: some View {
        NavigationStack {
            ZStack {
                if viewModel.isLoading {
                    ProgressView("Carregando...")
                } else if let user = viewModel.currentUser, user.isLogged {
                    // Logged In Profile View
                    List {
                        Section {
                            HStack(spacing: 16) {
                                Image(systemName: "person.circle.fill")
                                    .font(.system(size: 60))
                                    .foregroundStyle(.blue)

                                VStack(alignment: .leading, spacing: 4) {
                                    Text(user.nome)
                                        .font(.headline)
                                    Text(user.email)
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                    if let phone = user.phoneNumber, !phone.isEmpty {
                                        Text(phone)
                                            .font(.caption)
                                            .foregroundStyle(.tertiary)
                                    }
                                }
                            }
                            .padding(.vertical, 8)

                            Button {
                                viewModel.editName = user.nome
                                viewModel.editEmail = user.email
                                viewModel.editPhone = user.phoneNumber ?? ""
                                viewModel.showEditProfileSheet = true
                            } label: {
                                Label("Editar Perfil", systemImage: "pencil")
                            }
                        }

                        Section("Opções") {
                            Button {
                                // Action / Navigation
                            } label: {
                                Label("Minhas Rifas", systemImage: "ticket")
                            }
                            Button {
                                // Action / Navigation
                            } label: {
                                Label("Configurações", systemImage: "gear")
                            }
                        }

                        Section {
                            Button(role: .destructive) {
                                viewModel.logout()
                            } label: {
                                Label("Sair da Conta", systemImage: "arrow.right.square")
                            }
                        }
                    }
                } else {
                    // Login Form View
                    ScrollView {
                        VStack(spacing: 20) {
                            Image(systemName: "ticket.fill")
                                .font(.system(size: 70))
                                .foregroundStyle(.blue)
                                .padding(.top, 40)

                            Text("Bem-vindo ao Raffle")
                                .font(.title2)
                                .bold()

                            VStack(spacing: 16) {
                                TextField("E-mail", text: $viewModel.email)
                                    .keyboardType(.emailAddress)
                                    .autocapitalization(.none)
                                    .padding()
                                    .background(Color(.systemGray6))
                                    .cornerRadius(10)
                                if let err = viewModel.errorEmail {
                                    Text(err).font(.caption).foregroundStyle(.red)
                                }

                                SecureField("Senha", text: $viewModel.password)
                                    .padding()
                                    .background(Color(.systemGray6))
                                    .cornerRadius(10)
                                if let err = viewModel.errorPassword {
                                    Text(err).font(.caption).foregroundStyle(.red)
                                }

                                if let err = viewModel.errorMessage {
                                    Text(err)
                                        .font(.subheadline)
                                        .foregroundStyle(.red)
                                        .multilineTextAlignment(.center)
                                }

                                if let msg = viewModel.successMessage {
                                    Text(msg)
                                        .font(.subheadline)
                                        .foregroundStyle(.green)
                                        .multilineTextAlignment(.center)
                                }

                                Button {
                                    Task {
                                        await viewModel.login()
                                    }
                                } label: {
                                    Text("Entrar")
                                        .font(.headline)
                                        .frame(maxWidth: .infinity)
                                        .padding()
                                        .background(Color.blue)
                                        .foregroundStyle(.white)
                                        .cornerRadius(10)
                                }
                                .padding(.top, 8)

                                Button {
                                    viewModel.showRegisterSheet = true
                                } label: {
                                    Text("Não tem uma conta? **Cadastre-se**")
                                        .font(.subheadline)
                                        .foregroundStyle(.blue)
                                }
                                .padding(.top, 8)

                                Button {
                                    viewModel.recoverPassword()
                                } label: {
                                    Text("Esqueceu a senha?")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                            }
                            .padding(.horizontal, 24)
                        }
                    }
                }
            }
            .navigationTitle("Minha Conta")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        openDrawer?()
                    } label: {
                        Image(systemName: "line.3.horizontal")
                            .font(.title3)
                    }
                }
            }
            .sheet(isPresented: $viewModel.showRegisterSheet) {
                NavigationStack {
                    RegisterView(viewModel: viewModel)
                }
            }
            .sheet(isPresented: $viewModel.showEditProfileSheet) {
                NavigationStack {
                    EditProfileView(viewModel: viewModel)
                }
            }
            .task {
                await viewModel.loadData()
            }
        }
    }
}

struct RegisterView: View {
    @Bindable var viewModel: AccountViewModel
    @Environment(\.dismiss) var dismiss

    var body: some View {
        Form {
            Section("Informações Pessoais") {
                TextField("Nome Completo", text: $viewModel.name)
                if let err = viewModel.errorName {
                    Text(err).font(.caption).foregroundStyle(.red)
                }

                TextField("E-mail", text: $viewModel.regEmail)
                    .keyboardType(.emailAddress)
                    .autocapitalization(.none)
                if let err = viewModel.errorRegEmail {
                    Text(err).font(.caption).foregroundStyle(.red)
                }

                SecureField("Senha (mín. 6 caracteres)", text: $viewModel.regPassword)
                if let err = viewModel.errorRegPassword {
                    Text(err).font(.caption).foregroundStyle(.red)
                }

                TextField("Telefone / WhatsApp", text: $viewModel.phoneNumber)
                    .keyboardType(.phonePad)
            }

            Section {
                Button {
                    Task {
                        await viewModel.createAccount()
                    }
                } label: {
                    Text("Criar Conta")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 4)
                }
            }
        }
        .navigationTitle("Criar Conta")
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancelar") {
                    dismiss()
                }
            }
        }
    }
}

struct EditProfileView: View {
    @Bindable var viewModel: AccountViewModel
    @Environment(\.dismiss) var dismiss

    var body: some View {
        Form {
            Section("Atualizar Dados") {
                TextField("Nome", text: $viewModel.editName)
                TextField("E-mail", text: $viewModel.editEmail)
                    .keyboardType(.emailAddress)
                    .autocapitalization(.none)
                TextField("Telefone", text: $viewModel.editPhone)
                    .keyboardType(.phonePad)
                SecureField("Nova Senha (opcional)", text: $viewModel.newPassword)
            }

            Section {
                Button {
                    Task {
                        await viewModel.updateAccount()
                    }
                } label: {
                    Text("Salvar Alterações")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 4)
                }
            }
        }
        .navigationTitle("Editar Perfil")
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancelar") {
                    dismiss()
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        AccountView()
    }
}
