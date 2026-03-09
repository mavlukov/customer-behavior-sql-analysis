# FastKitchen Customer Behavior Analysis

## Project Overview

This project analyzes customer ordering behavior for a fictional fast-food restaurant.

The goal is to understand purchasing patterns, customer segmentation, and opportunities to improve customer retention.

Note: This project uses a simulated dataset representing a fictional restaurant used for SQL analysis practice.

## Dataset

Two tables were analyzed:

orders
- order_id
- timestamp
- user_id
- order_type
- subtotal
- tip
- total

users
- user_id
- reg_timestamp
- city
- state
- zip

The dataset models restaurant ordering behavior for both registered and guest customers.

## Tools Used

- SQL
- Aggregations
- INNER JOIN
- Customer segmentation

## Key Analysis

### Average Order Value

Average total order value:

$22.22

### Order Type Comparison

Order behavior was compared across:

- onsite orders
- carryout
- delivery

Differences in spending and tips between order types were relatively small.

### Customer Segmentation

Guest customers placed more orders than registered users.

## Key Insights

- Guest checkout likely increases ordering frequency due to convenience.
- Registered users provide more customer data for long-term engagement.

## Business Recommendation

FastKitchen could increase account registrations by introducing:

- loyalty rewards programs
- discounts for registered users
- faster repeat ordering for account holders
