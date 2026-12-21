# Mini Katalog | Flutter shopping cart

A Flutter demo for browsing 12 products, viewing product details and managing a shopping cart. The catalog and images ship with the app, so you can explore the full flow without a backend.

## Try the shipping calculation

1. Search for `Roman` and open **Roman: Suç ve Ceza**. Search matches both product names and categories.
2. Tap **Sepete Ekle** to add the book, then open the cart.
3. Increase the quantity from one to two. The subtotal crosses the free shipping threshold of 150 TL.

| Books | Subtotal | Shipping | Total |
| ---: | ---: | ---: | ---: |
| 1 | 89.99 TL | 15.00 TL | 104.99 TL |
| 2 | 179.98 TL | Free | 179.98 TL |

Confirming an order clears the cart. Checkout is simulated, and restarting the app resets the in-memory state.

## Run locally

Use a Flutter SDK with Dart 3.11 or a compatible later 3.x release. Start an emulator or connect a device, then run these commands from the repository root.

```sh
flutter pub get
flutter devices
flutter run
```

## How it works

- [Catalog data](lib/data/product_data.dart) pairs each product with a local image, category, price and description.
- [Home screen](lib/screens/home_screen.dart) filters the catalog as you type and opens the [product details](lib/screens/product_detail_screen.dart).
- [CartManager](lib/models/cart_manager.dart) shares cart state across screens. Adding the same product twice increments its quantity in a single row.
- [Cart screen](lib/screens/cart_screen.dart) updates quantities, removes items and calculates shipping before showing the order confirmation.
