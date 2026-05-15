import 'package:flutter/material.dart';

void main() {
  runApp(const BixAIApp());
}

class BixAIApp extends StatelessWidget {
  const BixAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BixAI Inventory Assistant',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF2563EB),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF4F7FB),
      ),
      home: const LoginPage(),
    );
  }
}

class Product {
  String name;
  String category;
  int stock;
  double price;

  Product({
    required this.name,
    required this.category,
    required this.stock,
    required this.price,
  });
}

class SoldProduct {
  String productName;
  int quantity;
  double total;

  SoldProduct({
    required this.productName,
    required this.quantity,
    required this.total,
  });
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(26),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.inventory_2_rounded,
                  size: 70,
                  color: Color(0xFF2563EB),
                ),
                const SizedBox(height: 12),
                const Text(
                  "BixAI Inventory Assistant",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Login to manage inventory, sales, and AI support",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 28),
                TextField(
                  controller: emailController,
                  decoration: const InputDecoration(
                    labelText: "Email",
                    prefixIcon: Icon(Icons.email_outlined),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: "Password",
                    prefixIcon: Icon(Icons.lock_outline),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 22),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: FilledButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const DashboardPage(),
                        ),
                      );
                    },
                    child: const Text("Login"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;

  final List<Product> products = [
    Product(name: "Coffee", category: "Drinks", stock: 35, price: 50),
    Product(name: "Milk Tea", category: "Drinks", stock: 18, price: 89),
    Product(name: "Burger", category: "Food", stock: 12, price: 99),
    Product(name: "Fries", category: "Food", stock: 8, price: 65),
  ];

  final List<SoldProduct> soldProducts = [];

  final TextEditingController chatController = TextEditingController();

  String aiReply =
      "Ask me about best seller, low stock, prices, products, or sales.";

  @override
  Widget build(BuildContext context) {
    final pages = [
      dashboardPage(),
      inventoryPage(),
      productsPage(),
      aiChatPage(),
      reportsPage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("BixAI Inventory Assistant"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
              );
            },
          ),
        ],
      ),
      body: pages[selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            label: "Dashboard",
          ),
          NavigationDestination(
            icon: Icon(Icons.inventory_2_outlined),
            label: "Inventory",
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_bag_outlined),
            label: "Products",
          ),
          NavigationDestination(
            icon: Icon(Icons.smart_toy_outlined),
            label: "AI Chat",
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            label: "Reports",
          ),
        ],
      ),
    );
  }

  Widget dashboardPage() {
    int totalProducts = products.length;
    int lowStock = products.where((p) => p.stock <= 10).length;
    int totalStock = products.fold(0, (sum, p) => sum + p.stock);
    double todaySales = soldProducts.fold(0, (sum, sale) => sum + sale.total);

    final lowItems = products.where((p) => p.stock <= 10).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF2563EB), Color(0xFF7C3AED)],
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Welcome back!",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  "Monitor inventory, sales, and AI insights.",
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            childAspectRatio: 1.15,
            children: [
              dashboardCard(
                "Today Sales",
                "₱${todaySales.toStringAsFixed(2)}",
                Icons.payments,
                Colors.purple,
              ),
              dashboardCard(
                "Products",
                "$totalProducts",
                Icons.shopping_bag,
                Colors.blue,
              ),
              dashboardCard(
                "Stocks",
                "$totalStock",
                Icons.inventory,
                Colors.green,
              ),
              dashboardCard(
                "Low Stock",
                "$lowStock",
                Icons.warning,
                Colors.orange,
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            "AI Inventory Manager",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          aiCard(
            "Automatic Stock Tracking",
            "Stocks are updated automatically when a product is bought.",
          ),
          aiCard(
            "Low Inventory Prediction",
            lowItems.isEmpty
                ? "All products have healthy stock levels today."
                : "Low stock products: ${lowItems.map((p) => p.name).join(', ')}.",
          ),
          aiCard(
            "AI Restock Suggestion",
            lowItems.isEmpty
                ? "No urgent restock is needed today."
                : "Recommended restock: ${lowItems.map((p) => p.name).join(', ')}.",
          ),
        ],
      ),
    );
  }

  Widget inventoryPage() {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text(
          "Inventory Monitoring",
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 14),
        ...products.map((p) {
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: cardStyle(),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: p.stock <= 10
                      ? Colors.orange.shade100
                      : Colors.blue.shade100,
                  child: Icon(
                    p.stock <= 10 ? Icons.warning : Icons.check,
                    color: p.stock <= 10 ? Colors.orange : Colors.blue,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        p.name,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text("Category: ${p.category}"),
                    ],
                  ),
                ),
                Text(
                  "${p.stock} left",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: p.stock <= 10 ? Colors.orange : Colors.green,
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget productsPage() {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Product List",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            FilledButton.icon(
              onPressed: showAddProductDialog,
              icon: const Icon(Icons.add),
              label: const Text("Add Product"),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ...products.map((p) {
          return Container(
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.all(16),
            decoration: cardStyle(),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.blue.shade50,
                  child: const Icon(Icons.fastfood, color: Colors.blue),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        p.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        p.category,
                        style: const TextStyle(color: Colors.grey),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Stock: ${p.stock}",
                        style: TextStyle(
                          color: p.stock <= 10 ? Colors.orange : Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "₱${p.price.toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                    const SizedBox(height: 10),
                    FilledButton.icon(
                      onPressed: () => showBuyProductDialog(p),
                      icon: const Icon(Icons.shopping_cart, size: 18),
                      label: const Text("Buy"),
                    ),
                    const SizedBox(height: 8),
                    OutlinedButton.icon(
                      onPressed: () => showAddStockDialog(p),
                      icon: const Icon(Icons.add_box, size: 18),
                      label: const Text("Stock"),
                    ),
                    IconButton(
                      onPressed: () => confirmDeleteProduct(p),
                      icon: const Icon(Icons.delete, color: Colors.red),
                    ),
                  ],
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget aiChatPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "AI Customer Support",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const Text(
            "User-friendly chatbot assistant",
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 22),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: cardStyle(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "AI Reply",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Text(aiReply),
              ],
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: chatController,
            decoration: const InputDecoration(
              labelText: "Enter customer question",
              hintText: "Example: What is the best seller?",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: FilledButton.icon(
              onPressed: generateAiReply,
              icon: const Icon(Icons.chat),
              label: const Text("Generate Reply"),
            ),
          ),
        ],
      ),
    );
  }

  Widget reportsPage() {
    double todaySales = soldProducts.fold(0, (sum, sale) => sum + sale.total);
    int totalItemsSold = soldProducts.fold(
      0,
      (sum, sale) => sum + sale.quantity,
    );

    return Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Sales Reports",
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 18),
          reportTile("Today's Sales", "₱${todaySales.toStringAsFixed(2)}"),
          reportTile("Items Sold", "$totalItemsSold"),
          reportTile("Transactions", "${soldProducts.length}"),
          const SizedBox(height: 24),
          const Text(
            "Recent Sales",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: soldProducts.isEmpty
                ? const Center(child: Text("No sales yet."))
                : ListView.builder(
                    itemCount: soldProducts.length,
                    itemBuilder: (context, index) {
                      final sale = soldProducts[index];

                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(16),
                        decoration: cardStyle(),
                        child: Row(
                          children: [
                            const CircleAvatar(child: Icon(Icons.receipt_long)),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    sale.productName,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text("Qty: ${sale.quantity}"),
                                ],
                              ),
                            ),
                            Text(
                              "₱${sale.total.toStringAsFixed(2)}",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  void generateAiReply() {
    String question = chatController.text.toLowerCase();

    Map<String, int> salesCount = {};

    for (var sale in soldProducts) {
      salesCount[sale.productName] =
          (salesCount[sale.productName] ?? 0) + sale.quantity;
    }

    String bestSellerText =
        "There is no best seller yet because no sales have been recorded.";

    if (salesCount.isNotEmpty) {
      final best = salesCount.entries.reduce(
        (a, b) => a.value >= b.value ? a : b,
      );

      bestSellerText =
          "Our best-selling product today is ${best.key}, with ${best.value} sold.";
    }

    final lowItems = products.where((p) => p.stock <= 10).toList();

    setState(() {
      if (question.contains("best seller") || question.contains("bestseller")) {
        aiReply = bestSellerText;
      } else if (question.contains("low stock") ||
          question.contains("restock")) {
        aiReply = lowItems.isEmpty
            ? "All products have enough stock. No restock is needed today."
            : "The products that need restocking are: ${lowItems.map((p) => p.name).join(', ')}.";
      } else if (question.contains("price")) {
        aiReply =
            "Product prices are: ${products.map((p) => '${p.name} ₱${p.price.toStringAsFixed(2)}').join(', ')}.";
      } else if (question.contains("product") ||
          question.contains("available")) {
        aiReply =
            "Available products are: ${products.map((p) => p.name).join(', ')}.";
      } else if (question.contains("sales")) {
        double todaySales = soldProducts.fold(
          0,
          (sum, sale) => sum + sale.total,
        );
        aiReply = "Today's total sales is ₱${todaySales.toStringAsFixed(2)}.";
      } else {
        aiReply =
            "I can answer questions about products, prices, sales, best seller, low stock, and restocking.";
      }

      chatController.clear();
    });
  }

  Widget dashboardCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: cardStyle(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 34),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Text(title, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget aiCard(String title, String body) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: cardStyle(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(body),
        ],
      ),
    );
  }

  Widget reportTile(String title, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: cardStyle(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  BoxDecoration cardStyle() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 12,
          offset: const Offset(0, 6),
        ),
      ],
    );
  }

  void showAddProductDialog() {
    final nameController = TextEditingController();
    final categoryController = TextEditingController();
    final stockController = TextEditingController();
    final priceController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Add Product"),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: "Product Name"),
                ),
                TextField(
                  controller: categoryController,
                  decoration: const InputDecoration(labelText: "Category"),
                ),
                TextField(
                  controller: stockController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "Stock"),
                ),
                TextField(
                  controller: priceController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "Price"),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            FilledButton(
              onPressed: () {
                setState(() {
                  products.add(
                    Product(
                      name: nameController.text.trim(),
                      category: categoryController.text.trim(),
                      stock: int.tryParse(stockController.text) ?? 0,
                      price: double.tryParse(priceController.text) ?? 0,
                    ),
                  );
                });

                Navigator.pop(context);
              },
              child: const Text("Save"),
            ),
          ],
        );
      },
    );
  }

  void showBuyProductDialog(Product product) {
    final quantityController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Text("Buy ${product.name}"),
          content: TextField(
            controller: quantityController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: "Quantity",
              helperText: "Available stock: ${product.stock}",
              border: const OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            FilledButton(
              onPressed: () {
                int qty = int.tryParse(quantityController.text) ?? 0;

                if (qty <= 0) return;

                if (qty > product.stock) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Not enough stock available."),
                    ),
                  );
                  return;
                }

                setState(() {
                  product.stock -= qty;
                  soldProducts.add(
                    SoldProduct(
                      productName: product.name,
                      quantity: qty,
                      total: qty * product.price,
                    ),
                  );
                });

                Navigator.pop(context);
              },
              child: const Text("Confirm Sale"),
            ),
          ],
        );
      },
    );
  }

  void showAddStockDialog(Product product) {
    final stockController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Text("Add Stock - ${product.name}"),
          content: TextField(
            controller: stockController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: "Additional Stock",
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            FilledButton(
              onPressed: () {
                int qty = int.tryParse(stockController.text) ?? 0;

                if (qty <= 0) return;

                setState(() {
                  product.stock += qty;
                });

                Navigator.pop(context);
              },
              child: const Text("Add Stock"),
            ),
          ],
        );
      },
    );
  }

  void confirmDeleteProduct(Product product) {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Delete Product"),
          content: Text("Are you sure you want to delete ${product.name}?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () {
                setState(() {
                  products.remove(product);
                });

                Navigator.pop(context);
              },
              child: const Text("Delete"),
            ),
          ],
        );
      },
    );
  }
}
