# Assignment 8 — Building a Family Tree in Prolog

**Name:** Shrisan Kapali  
**Student ID:** 005032249

---

## 📌 Overview

This project demonstrates **logical inference** and **recursive queries** in **Prolog** by implementing a **family tree system**.  
It enables queries to determine relationships such as parents, grandparents, siblings, and more.

---

## 📂 Repository Structure

```
.
├── family_tree.pl   # Prolog program defining family relationships
└── README.md        # Project documentation
└── Assignment_8.pdf # Project documentation
```

---

## 🚀 Quick Start

### **Option 1 — Using Prolog Command Line**

1. **Install SWI-Prolog**  
   Download from: [https://www.swi-prolog.org/](https://www.swi-prolog.org/)

2. **Load the program**

   ```prolog
   ?- [family_tree].
   ```

3. **Run queries**
   ```prolog
   ?- father(X, michael).
   ```

---

## 👥 Family Data

The system models a **4-generation family tree** with **19 members**.

### **Generation 1 — Grandparents**

- **Thomas** & **Karen** → Parents of Robert & Lisa

### **Generation 2 — Parents**

- **Robert** & **Susan** → Parents of Michael, Sarah, David
- **Lisa** & **Mark** → Parents of Emily, James

### **Generation 3 — Children**

- **Michael** → Father of Anna
- **Sarah** → Mother of John, Mary
- **David** → Father of Peter, Kate
- **Emily** → Mother of Alex
- **James** → Father of Sophia

### **Generation 4 — Grandchildren**

- Anna, John, Mary, Peter, Kate, Alex, Sophia

---

## 🧠 Example Queries

```prolog
% Who is the father of Michael?
?- father(X, michael).

% Who are the children of Sarah?
?- child(Y, sarah).

% Who are the cousins of Michael?
?- cousins_of(michael, X).
```

---

## 🌳 Family Tree Diagram (ASCII)

```
Thomas ── Karen
   │
   ├── Robert ── Susan
   │      ├── Michael ── ? → Anna
   │      ├── Sarah ── ? → John, Mary
   │      └── David ── ? → Peter, Kate
   │
   └── Lisa ── Mark
          ├── Emily ── ? → Alex
          └── James ── ? → Sophia
```

---
