# 🧠 AutoModeler

**AutoModeler** is a Flutter application that allows users to **upload a dataset and automatically train multiple Machine Learning models.**

The system analyzes the dataset, applies **data preprocessing**, and evaluates several ML algorithms to determine the **best-performing model.**

The backend is powered by **FastAPI and Scikit-learn**, while the frontend provides an intuitive **Flutter interface** for dataset analysis.

---

## 🚀 Features

- 📂 **Upload CSV datasets**
- 🎯 **Select target variable**
- 🔢 **Automatic numeric preprocessing**
- 🧩 **Categorical encoding (Nominal / Ordinal)**
- 🧠 **Automatic Machine Learning model training**
- 📊 **Model comparison with performance scores**
- ⚡ **Fast predictions via FastAPI backend**
- 📱 **Clean Flutter UI**

---

## 📸 Screenshots

### 📂 Dataset Upload

<table>
  <tr>
    <td align="center">
      <img src="screenshots/upload.jpeg" height="420px"><br>
      <b>📂 Upload CSV Dataset</b>
    </td>
  </tr>
</table>

---

### 🎯 Feature Configuration

<table>
  <tr>
    <td align="center">
      <img src="screenshots/pipe1.jpeg" height="420px"><br>
      <b>🎯 Select Target Variable</b>
    </td>
    <td align="center">
      <img src="screenshots/pipe2.jpeg" height="420px"><br>
      <b>🧩 Encoding Configuration</b>
    </td>
  </tr>
</table>

---

### 🧠 Model Results

<table>
  <tr>
    <td align="center">
      <img src="screenshots/result.jpeg" height="420px"><br>
      <b>📊 Model Performance Leaderboard</b>
    </td>
  </tr>
</table>

---

## 🧠 Machine Learning Pipeline

The backend automatically performs:

### 📊 Data Processing

- Missing value imputation
- Numeric feature scaling
- Categorical encoding
- Feature filtering for high-cardinality columns

### 🔧 Preprocessing Tools

- **SimpleImputer**
- **StandardScaler**
- **OneHotEncoder**
- **OrdinalEncoder**

---

## 🤖 Models Used

### Classification

- **Logistic Regression**
- **Decision Tree Classifier**
- **Random Forest Classifier**
- **K-Nearest Neighbors**

### Regression

- **Linear Regression**
- **Decision Tree Regressor**
- **Random Forest Regressor**
- **K-Nearest Neighbors Regressor**

The system automatically detects whether the problem is **classification or regression** based on the target variable.

---

## 🛠 Tech Stack

### 📱 Frontend

- **Flutter**
- **Material UI**
- **HTTP package**

### 🧠 Backend

- **FastAPI**
- **Uvicorn**
- **Scikit-learn**
- **Pandas**
- **Numpy**

### ☁️ Deployment

- **Render (API hosting)**

---

## 📦 Flutter Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  file_picker: ^10.3.10
  http: ^1.6.0
  loading_animation_widget: ^1.3.0
  flutter_launcher_icons: ^0.14.4
```
--- 

## ⚙️ How It Works

1. User uploads a **CSV dataset**.
2. The system analyzes dataset structure.
3. User selects the **target variable**.
4. User configures **categorical encoding (nominal / ordinal)**.
5. The Flutter app sends the configuration to the **FastAPI backend**.
6. The backend builds a **machine learning pipeline**.
7. Multiple models are trained and evaluated.
8. The system returns **performance scores** for each model.

---

## 🌍 Use Case

This application can help:

- 👨‍🎓 Students learning Machine Learning
- 🧠 Researchers experimenting with datasets
- 📊 Quick ML benchmarking
- 📂 Exploratory data science projects
- 🚀 Rapid ML prototyping

---
## 📱 Download APK

👉 [Download the latest APK](https://github.com/Zuhayer-Tajbid/AutoModeler/releases/tag/v1.0.0)