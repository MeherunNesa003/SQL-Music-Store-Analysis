## 🎶 SQL Project: Music Store Data Analysis

### 📊 Overview

This project is a complete **SQL data analysis case study** based on a **music store database**. The dataset simulates a digital music store with tables for customers, invoices, tracks, artists, albums, genres, and more.

The goal of this project is to write and execute SQL queries to analyze business performance, customer behavior, and music trends — from simple lookups to complex analytical queries involving joins, grouping, and subqueries.

---

## 📁 Database Schema

The database contains the following main tables:

* **Employee** – Information about staff members.
* **Customer** – Customer details including contact info.
* **Invoice** – Purchase information and total amounts.
* **InvoiceLine** – Details of each purchased track.
* **Track** – Information about individual tracks.
* **Album** – Albums that tracks belong to.
* **Artist** – Artists who created the albums.
* **Genre** – Music genre information.
* **Playlist & PlaylistTrack** – Playlist data.

---

## 📊 Analysis Questions & Solutions

### ✅ Question Set 1 – Easy

1. Who is the senior most employee based on job title?
2. Which countries have the most invoices?
3. What are the top 3 values of total invoice amounts?
4. Which city has the best customers (highest total revenue)?
5. Who is the best customer (spent the most money)?

---

### ⚙️ Question Set 2 – Moderate

1. Return the email, first name, last name, and genre of all Rock music listeners.
2. Top 10 artists who have written the most Rock tracks.
3. All tracks longer than the average track length.

---

### 🧠 Question Set 3 – Advanced

1. How much has each customer spent on each artist? (Return customer name, artist name, and total spent)
2. Most popular music genre for each country based on total purchases.
3. Top customer for each country based on spending.

---

## 🛠️ Tech Stack

* **Database:** MySQL
* **Tool:** MySQL Workbench
* **Language:** SQL

---

## 📌 Key Concepts Used

* SQL **JOINs** (INNER, LEFT)
* **GROUP BY** and **Aggregate Functions** (`SUM`, `COUNT`, `AVG`)
* **Subqueries** and **Nested SELECT**
* **CASE** and **Conditional Logic**
* **ORDER BY**, **LIMIT**, **DISTINCT**
* **CTE / Temporary Tables** for complex queries

---

## 📈 Insights from Analysis

* Identified the **senior-most employee** and **best customers**.
* Discovered **countries and cities** contributing the most revenue.
* Analyzed **customer preferences** based on genre and track length.
* Measured **artist revenue contributions** and most popular genres globally.

---

## 🚀 How to Run the Project

1. Install and open **MySQL Workbench**.
2. Create a new database:

   ```sql
   CREATE DATABASE music_store;
   USE music_store;
   ```
3. Import the `music_store.sql` file.
4. Run each query from `queries_easy.sql`, `queries_moderate.sql`, and `queries_advanced.sql`.
5. Explore the results directly in the Workbench.

---

## 📚 Learning Outcomes

* Understanding of **real-world business queries**.
* Practical experience with **data analysis using SQL**.
* Skills in writing optimized queries for **data-driven decision making**.


