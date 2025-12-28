// ContentView.swift
import SwiftUI


struct Fruit: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let price: Double
    let emoji: String
}

struct ContentView: View {

    @StateObject var router = Router()

    let fruits = [
        Fruit(name: "Apple", price: 1.99, emoji: "🍎"),
        Fruit(name: "Banana", price: 2.99, emoji: "🍌"),
        Fruit(name: "Orange", price: 3.99, emoji: "🍊"),
        Fruit(name: "Mango", price: 4.99, emoji: "🥭")
    ]

    // [FruitDetailView, cartView, checkout] // under the hood, swiftUI automatically do it for you
    var body: some View {
        //1- lazy loading
        NavigationStack(path: $router.path) {
            List {
                Section("Fruits") {
                    ForEach(fruits) { fruit in
                        //2- use NavigationLink with value
                        // Router did not get caled
                        NavigationLink(value: Route.fruitDetail(fruit)) {
                            HStack {
                                Text(fruit.emoji)
                                    .font(.largeTitle)
                                VStack(alignment: .leading) {
                                    Text(fruit.name)
                                        .font(.headline)
                                    Text("$\(fruit.price, specifier: "%.2f")")
                                        .foregroundColor(.gray)
                                }
                            }
                        }
                        
//                        NavigationLink {
//                            FruitDetailView(fruit: fruit) // init before calling
//                        } label: {
//                            HStack {
//                                Text(fruit.emoji)
//                                    .font(.largeTitle)
//                                VStack(alignment: .leading) {
//                                    Text(fruit.name)
//                                        .font(.headline)
//                                    Text("$\(fruit.price, specifier: "%.2f")")
//                                        .foregroundColor(.gray)
//                                }
//                            }
//                        }

                    }
                }

                Section {
                    NavigationLink(value: Route.cart) {
                        Label("View Cart", systemImage: "cart")
                    }

                }

                Section("Account") {
                    NavigationLink(value: AccountRoute.profile(userId: 1234)) {
                        Label("Profile", systemImage: "person.circle")
                    }


                    NavigationLink(value: AccountRoute.settings) {
                        Label("Settings", systemImage: "gear")
                    }
                }
            }
            .navigationTitle("Fruit Shop")
            // 3- use navigationDestination and switch over values
            .navigationDestination(for: Route.self) { route in // this is the value passed by Nvigationlink(value:
                switch route {
                case let .fruitDetail(fruit):
                    FruitDetailView(fruit: fruit)
                case .cart:
                    CartView()
                case .checkout:
                    CheckoutView()
                case let .orderConfirmation(orderId: id):
                    OrderConfirmationView(orderId: id)
                }
            }
            .navigationDestination(for: AccountRoute.self) { value in
                switch value {
                case .settings:
                    SettingsView()
                case let .profile(id):
                    ProfileView(userId: id)
                }
            }
        }
        .environmentObject(router)
    }
}

struct FruitDetailView: View {
    let fruit: Fruit

    init(fruit: Fruit) {
        self.fruit = fruit
        print("INIT: \(fruit)")
    }

    var body: some View {
        VStack(spacing: 20) {
            Text(fruit.emoji)
                .font(.system(size: 100))

            Text(fruit.name)
                .font(.largeTitle.bold())

            Text("$\(fruit.price, specifier: "%.2f")")
                .font(.title)
                .foregroundColor(.green)

            Spacer()


            NavigationLink(value: Route.cart) {
                Label("Add to Cart", systemImage: "cart.badge.plus")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                    .padding(30)
            }

        }
        .navigationTitle(fruit.name)
    }
}

struct CartView: View {

    @EnvironmentObject var router: Router

    var body: some View {
        VStack(spacing: 20) {
            Text("🛒")
                .font(.system(size: 80))

            Text("Your Cart")
                .font(.title)

            Text("3 items")
                .foregroundColor(.gray)

            Spacer()

            Button(action: { // there is no value
                // call navigation
                // access path

                router.navigate(.checkout)
            }, label: {
                Text("Proceed to Checkout")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                    .padding(30)
            })


        }
        .navigationTitle("Cart")
    }
}

struct CheckoutView: View {

    @EnvironmentObject var router: Router

    var body: some View {
        VStack(spacing: 20) {
            Text("💳")
                .font(.system(size: 80))

            Text("Checkout")
                .font(.title)

            Spacer()

            Button {
                router.navigate(.orderConfirmation(orderId: "12233"))
            } label: {
                Text("Proceed to Checkout")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                    .padding(30)
            }
        }
        .navigationTitle("Checkout")
    }
}

struct OrderConfirmationView: View {
    let orderId: String
    @EnvironmentObject var router: Router
    var body: some View {
        VStack(spacing: 20) {
            Text("✅")
                .font(.system(size: 80))

            Text("Order Confirmed!")
                .font(.title.bold())

            Text("Order ID: \(orderId)")
                .foregroundColor(.gray)

            Spacer()


            Button {
                router.popToHome()
            } label: {
                Text("Back to Home")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                    .padding(30)
            }


        }
        .navigationTitle("Confirmation")
        .navigationBarBackButtonHidden(true)
    }
}

struct SettingsView: View {
    var body: some View {
        List {
            Text("Notifications")
            Text("Privacy")
            Text("About")
        }
        .navigationTitle("Settings")
    }
}

struct ProfileView: View {
    let userId: Int

    var body: some View {
        VStack {
            Text("👤")
                .font(.system(size: 80))
            Text("User ID: \(userId)")
        }
        .navigationTitle("Profile")
    }
}

#Preview("Contentview") {
    ContentView()
}

#Preview("FruitDetailView") {
    FruitDetailView(fruit: .init(name: "Apple", price: 1.99, emoji: "🍏"))
}

#Preview("CartView") {
    CartView()
}

#Preview("CheckoutView") {
    CheckoutView()
}

#Preview("OrderConfirmationView") {
    OrderConfirmationView(orderId: "123456")
}

#Preview("Settings") {
    SettingsView()
}

#Preview("Profile") {
    ProfileView(userId: 123456)
}
