# Task 6 – Subqueries and Nested Queries 

## 📌 Objective
Practice SQL subqueries (`SELECT`, `WHERE`, `FROM`) using the `ecommerce_db` schema.

## 🛠 Schema Used
- users(user_id, username, email, password_hash, created_at)
- products(product_id, name, price, stock_quantity, created_at)
- orders(order_id, user_id, total_amount, order_date, created_at)
- order_items(order_item_id, order_id, product_id, quantity, price, created_at)
- addresses(address_id, user_id, street, city, state, zip_code, country, created_at)

## 🚀 Queries Implemented
1. Users who placed at least one order.  
2. Products priced above average.  
3. Latest order details.  
4. Users who never placed an order.  
5. Most expensive product.  
6. Users who spent more than 5000.  
7. Products ordered above the average quantity.  

## ▶️ How to Run
1. Load the `ecommerce_db` schema.  
2. Run `task6_subqueries.sql` in MySQL Workbench.  
3. Verify results with sample data.  

## 📌 Outcome
This task improves **query logic** with scalar, correlated, and nested subqueries.
