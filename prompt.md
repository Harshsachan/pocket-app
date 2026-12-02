# Prompts – Pocket (E-commerce App)

All the prompts I gave the LLM while building the app, in order.

---

## 1. Setting the ground rules

You are my junior developer, and we are building an e-commerce app.

Keep these things in context:

* No code until I approve a plan
* Always tell me the plan first
* Work on one thing at a time
* Always ask questions before making a decision

Coding standards:

* Follow SOLID principles
* Follow Clean Architecture / clean code principles
* Use Bloc / Cubit for state management
* Dispose of every controller, timer and subscription
* No business logic in the UI layer
* Immutable state with copyWith or Equatable props
* Follow a Design Language System
* Don't hardcode any values

---

## 2. Answers to setup questions

1. I'll let you know. For now, don't think about coding features.
2. Data comes from a server API.
3. Android only.
4. Go feature-first: `features/cart/{data,domain,presentation}`. Each feature gets its own folder inside `features`.
5. Just `get_it` is fine.
6. Either works.
7. Navigator 2.0, but it should be controlled from a single file, as the single source of truth.
8. Create a normal DLS.
9. Just light mode for now, but keep support for dark mode.
10. No need for localization.

---

## 3. Answers to package questions

1. fpdart
2. dio, as it has more functionality than http
3. Skip test packages
4. No
5. No

> Approved, start Step 1

> Yes, plan Step 2

---

## 4. Answers to DLS questions

1. material_ui
2. Indigo
3. Roboto
4. Always create reusable components
5. Later
6. No

> Approved, start 2a

> Yes, plan Step 2b

> Approved, use defaults

> Yes, plan Batch 2

---

## 5. Answers to DLS Batch 2 questions

1. Shadow version
2. Flutter's automatic back button
3. Title only
4. Keep it exported, since it's our single source of truth

Then drop Batch 3 and 4, we don't need them.

> Approved, start Batch 2

---

## 6. Home Screen requirements

We're starting on the app itself now.
It has 3 screens: Home Screen, Product Detail and Cart Screen.

We're starting with the Home Screen for now; we'll pick up the rest later.

When the app loads, the first screen is the Home Screen. It starts with a Loading state, then shows a Success state.

`https://dummyjson.com/products` is the API call we make from the data layer of the Home feature. It should flow only through `core/network/`, which is the only place where we write Dio code (do not make direct calls). Use `https://dummyjson.com/` as the base URL for the app.

The Home Screen has the following content:

* A search bar at the top (just the UI for now)
* Then a product list (reusable component)
* Each product item shows an image, description, price and an Add to Cart button (no need to implement the button's functionality yet)

Use `ListView.builder` to render all the products.

---

## 7. Answers to Home Screen questions

1. Yes, finish Part A
2. Yes, single source of truth is important
3. DLS component
4. Yes
5. USD
6. Image.network
7. Error message with a Retry button
8. Just 30 for now
9. Go with separate sealed classes
10. One AppStrings file
11. AppTextField
12. No

> Approved, use defaults

> Yes, plan A2

> Approved, use defaults

> Yes, plan A3

---

## 8. Answers to navigation questions

1. Three files
2. No. Don't think about extra features until I ask; handle test cases and edge cases instead.
3. context.read
4. Yes
5. Yes

> Approved, start A3

> Yes, plan A4

> Approved, use defaults

---

## 9. Time constraint

Let's move as fast as possible, we're under a time constraint.

> Approved, build Part B

---

## 10. Search, Product Detail, Cart and Add to Cart requirements

**Home Screen**

* Add a cart icon at the top to navigate to the Cart Screen (don't wire up the navigation yet).
* The search bar should do a local search, with Loading, Error and Success states. Remember to handle debouncing.
* We'll do the Add to Cart functionality later, when we build the Cart Screen.

**Product Detail Page**

* Tapping a product in the list on the Home Screen opens the Product Detail Page. Show every field that comes from the API.
* Pressing back from the Product Detail Page should take you back to the Home Screen.
* The Add to Cart button sits at the bottom of the page (leave the functionality for now).
* The Product Detail Page should have a cart icon that navigates to the Cart Screen.

**Cart Screen**

* Shows a list of all items in the cart, with − and + buttons to control the quantity. If the quantity drops to 0, the product disappears from the cart.
* Pressing back on the Cart Screen goes back to whichever screen you came from.

**Add to Cart functionality (whole app)**

* If the item isn't in the cart, the Add to Cart button is shown. When it's tapped, the count goes to 1 and it turns into − and + buttons to change the count.
* When the count goes back to 0, the Add to Cart text comes back.
* This behaviour is the same on every screen (Home Screen, Product Detail Screen, Cart Screen).

> Approved, use defaults
