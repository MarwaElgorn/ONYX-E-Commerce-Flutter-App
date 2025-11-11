
---

# 🛍️ ONYX E-Commerce Flutter App

## 📱 Overview

ONYX is a modern Flutter e-commerce application that allows users to browse, search, and purchase products with an intuitive and responsive user interface.
It uses **Provider** for state management, **Dio** for API communication, and **Shared Preferences** for local storage.

---

## 🚀 Features

### 🧠 State Management

* Managed using **Provider**.
* Real-time UI updates for cart, favorites, and search results.

### 🌐 API Integration (Dio)

* Fetches product data from
  `https://ecommerce.routemisr.com/api/v1/products`
* Includes **LogInterceptor** for debugging and network tracking.

### 🛒 Shopping Cart

* Add, increase, decrease, and remove products.
* Total price is calculated dynamically.
* Cart is persisted locally using **SharedPreferences**.

### ❤️ Favorites

* Add or remove products from favorites list.
* Data is stored locally and restored on app restart.

### 🔍 Search & Filtering

* Instant product search by name.
* Category filters for better browsing.
* Search works dynamically within the selected category.

### 💾 Persistent Storage

* Uses **Shared Preferences** to store:

  * Favorite items
  * Cart data
  * Selected theme mode

### 💡 Dark Mode

* App supports light/dark theme switching with one click.

### 🎨 UI & UX

* Built with **Material Design** principles.
* Responsive layout with grid-based product display.
* Smooth animations using **flutter_animate**.
* Clean and minimal black theme for modern feel.

---

## 🧩 Project Structure

```
lib/
 ┣ data/
 ┃ ┗ products_provider.dart     → handles API, state, cart, favorites
 ┣ screens/
 ┃ ┣ home_screen.dart           → main navigation & search
 ┃ ┣ product_details_screen.dart → detailed product view
 ┃ ┣ favorites_screen.dart      → user’s favorite products
 ┃ ┣ cart_screen.dart           → cart management screen
 ┃ ┗ order_success_screen.dart  → confirmation page after order
 ┣ widgets/
 ┃ ┗ product_card.dart          → product card UI component
 ┗ main.dart                    → app entry point & theme handling
```

---

## ⚙️ Technologies Used

* **Flutter** (SDK ≥ 3.3.0)
* **Provider** (State Management)
* **Dio** (HTTP Client)
* **Shared Preferences** (Local Data)
* **Google Fonts**
* **Flutter Animate**

---

## 🧠 How It Works

1. When the app starts, `ProductsProvider` fetches data from the API.
2. Products are displayed in a grid layout.
3. The user can:

   * Search products dynamically.
   * Add or remove from favorites.
   * Add items to cart and adjust quantities.
4. All actions update the UI instantly and persist locally.
5. The user can view:

   * Favorites in **Favorites Screen**
   * Cart items and total in **Cart Screen**
   * Full product info in **Product Details Screen**

---

## 🧑‍💻 Installation & Run

1. Clone the project

   ```bash
   git clone <repository_url>
   cd onyx
   ```
2. Get dependencies

   ```bash
   flutter pub get
   ```
3. Run the app

   ```bash
   flutter run
   ```

---

## 🧾 Example API Response

```json
{
  "status": "success",
  "data": [
    {
      "_id": "63c67a9f...",
      "title": "Samsung Galaxy S23",
      "price": 21000,
      "imageCover": "https://example.com/image.jpg",
      "description": "High-performance smartphone with AMOLED display."
    }
  ]
}
```

---

## 🧑‍🎓 Developer

**Marwa [Marwa AbdelAal Mohamed Elgorn]**
Frontend Flutter Developer
ITI Project — E-Commerce App (ONYX)

---

