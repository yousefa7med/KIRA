
 
<p align="center">
  <img width="1280"  alt="KIRA README Banner" src="https://github.com/user-attachments/assets/91f05afa-7e58-4cee-b233-3aa9ad88e8f5" />
</p>
 
<h3 align="center">Unlock the Power of Your Data.</h3>
 
<p align="center">
  <img src="https://img.shields.io/badge/Status-In%20Development-orange" alt="Status" />
  <img src="https://img.shields.io/badge/Project-Graduation%20Project-blue" alt="Graduation Project" />
  <img src="https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/.NET-512BD4?logo=dotnet&logoColor=white" alt=".NET" />
</p>
 
---
 
## 📖 Description
 
> **Every business already holds the data it needs to decide what to do next. KIRA makes that data usable.**
 
**KIRA** is an AI-powered business intelligence and decision-support platform. It converts Excel and CSV files into complete analytical reports, including dashboards, KPIs, insights, and actionable recommendations. Users can then query their report through an interactive AI assistant to explore the results in depth.
 
KIRA removes the need for a dedicated data analyst, a complex BI tool, or technical expertise. Business owners upload their data and receive the analysis required to make informed decisions.
 
The platform is designed **Arabic-first** for businesses in **Egypt and the Gulf region**, and is being developed as a graduation project.
 
---
 
## 📑 Table of Contents
 
- [Screenshots / Demo](#-screenshots--demo)
- [Product Overview](#-product-overview)
- [Key Features](#-key-features)
- [Tech Stack](#-tech-stack)
- [Architecture Overview](#-architecture-overview)
- [Getting Started](#-getting-started)
- [Contact](#-contact)
 
---
 
## 📸 Screenshots 
 

 
<p align="center">
<img width="250" alt="login" src="https://github.com/user-attachments/assets/7ddf6426-ea24-4029-9adf-dacfc85da274" />
<img width="250" alt="upload" src="https://github.com/user-attachments/assets/066c587d-f5b3-4420-86f6-b0d3d12c07cc" />
<img width="250" alt="dashboard" src="https://github.com/user-attachments/assets/c6f5631c-14ea-41b3-a148-d84d61e3c035" />
</p>
<p align="center">
<img width="250" alt="insights" src="https://github.com/user-attachments/assets/bf0c852a-cc81-45ee-b07c-77e99379c28c" />
<img width="250" alt="chat" src="https://github.com/user-attachments/assets/0b6fc7bd-5734-45cd-89ba-31272d01ce9d" />
<img width="250" alt="history" src="https://github.com/user-attachments/assets/2c784063-1dc4-4650-91bf-33eeeb0f60c3" />
</p>
  
---
 
## 📌 Product Overview
 
### The Problem: Abundant Data, Limited Decision Support
 
Businesses generate and store large volumes of data, including sales records, customer lists, inventory files, and expense reports. However, most owners and managers lack the means to convert that data into decisions. Four barriers stand in the way:
 
- **Limited technical expertise.** Extracting meaningful insight from raw data requires analytical skills that most business owners do not have.
- **Complex BI tools.** Traditional Business Intelligence platforms are powerful, but they are designed for analysts rather than for the people who run the business.
- **Underutilized data.** Valuable information remains in spreadsheets and never becomes an actionable insight.
- **High analysis costs.** Hiring specialized analysts or investing in enterprise BI solutions is a significant cost, particularly for small and medium-sized businesses.
 
As a result, the organizations that would benefit most from data-driven decisions are the least equipped to make them.
 
### Target Audience
 
**Primary users**
- Small and medium-sized business owners (SMEs)
- CEOs and general managers
- Business development, sales, and operations managers
 
**Future users**
- Large enterprises and corporate departments seeking internal business intelligence and decision-support solutions
 
### Our Solution: From Raw Data to Informed Decisions
 
KIRA closes the gap between business data and business decisions. The workflow is simple:
 
1. **Upload.** The user submits an Excel or CSV file.
2. **Process.** The data is cleaned, transformed, and analyzed automatically.
3. **Review.** A report is generated with dashboards and KPIs.
4. **Act.** AI-generated insights and recommendations support the next decision.
5. **Explore.** The user asks follow-up questions and discusses the report with an AI assistant.
 
Users do not need to learn data analysis. KIRA delivers the analysis directly to them.
 
### Why KIRA
 
| Differentiator | Description |
|----------------|-------------|
| **Regional focus** | Designed with the characteristics of Egyptian and Gulf business data in mind |
| **Privacy-minded design** | Designed so that customer data is not used to train models |
| **Interactive reports** | Allows users to question and discuss their results, not only read them |
| **Faster analysis** | Aims to deliver reports faster than relying on freelance data analysts |
| **Proactive AI** | Provides insights and recommendations without requiring the user to ask first |
| **Arabic-first experience** | A product designed around the language and working habits of its target users |
 
> These are product goals for the current stage of development, not verified guarantees.
 
### Project Goals
 
- Simplify business data analysis for non-technical users
- Reduce the effort required to understand business data
- Transform raw data into actionable insights
- Support better and faster business decision-making
- Make Arabic-first business analytics accessible across the MENA region
 
---
 
## ✨ Key Features
 
### Data Ingestion and Processing
Users upload Excel and CSV files, and KIRA prepares them for analysis through automated cleaning and transformation. No manual data preparation is required.
 
### Automated Analysis and KPI Extraction
The platform analyzes the uploaded data automatically and extracts the key performance indicators relevant to the business, without requiring the user to define them.
 
### Dashboards and Analytical Reports
Each upload produces a complete analytical report with dashboards and KPIs, presenting the data as a clear view of business performance.
 
### AI-Generated Insights and Recommendations
Beyond charts and figures, the AI explains what the data means and recommends actions, proactively and without prompting.
 
### Interactive AI Report Assistant
Users can ask questions about their report in natural language and receive answers based on their own data, enabling deeper exploration of the results.
 
### Arabic-First Experience
An interface and product experience designed for Arabic-speaking business owners, with Egyptian and Gulf businesses as the primary market.
 
### Secure Session Management
JWT access tokens with refresh token rotation, stored in secure platform storage. Token refresh and request retry are handled automatically, so users remain securely authenticated without interruption.
 
---
 
## 🛠 Tech Stack
 
### Mobile Application
 
<p>
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/Cubit-flutter__bloc-1E88E5?style=for-the-badge" alt="Cubit / flutter_bloc" />
  <img src="https://img.shields.io/badge/Dio-Networking-FF6F00?style=for-the-badge" alt="Dio" />
  <img src="https://img.shields.io/badge/GoRouter-Navigation-00897B?style=for-the-badge" alt="GoRouter" />
  <img src="https://img.shields.io/badge/GetIt-Dependency%20Injection-8E24AA?style=for-the-badge" alt="GetIt" />
  <img src="https://img.shields.io/badge/ObjectBox-Local%20DB-0EA5E9?style=for-the-badge" alt="ObjectBox" />
  <img src="https://img.shields.io/badge/Flutter%20Secure%20Storage-Tokens-E53935?style=for-the-badge" alt="Flutter Secure Storage" />
</p>
 
### Backend
 
<p>
  <img src="https://img.shields.io/badge/ASP.NET%20Core-REST%20API-512BD4?style=for-the-badge&logo=dotnet&logoColor=white" alt="ASP.NET Core" />
  <img src="https://img.shields.io/badge/SQL%20Server-Database-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white" alt="SQL Server" />
</p>
 
### AI Service
 
A dedicated service responsible for analyzing uploaded data, generating insights and recommendations, and answering questions about generated reports. <!-- TODO: add AI stack badges once confirmed -->
 
---
 
## 🏗 Architecture Overview
 
### System Architecture
 
The mobile application does not communicate with the AI service directly. All AI requests are routed through the backend.
 
[![](https://mermaid.ink/img/pako:eNpdkc1qwkAURl9luKsWEsmPmZgsColasLSlqFCo42KaXE0wzqQzk2qrvntJVJAuL4dz7uI7QCZzhBhWldxlBVeGPE-ZYoIQQpIFg8eqMQYVSeqawZLY9sORwXQ8mxMucvL0PmdwJOmCQTJ7672O52QoFZKUZxsUOYPltZVe1ETw6keXutMV1lIZ8tWgNqUUum0N29aEzFB9lxneFIaXwkTocl2Yc4ELvUPVien_V1PUtRQaW5jcQpuMFncMRtzwT97y-yVYsFZlDrFRDVqwRbXl7QmHVmNgCtwig5gwUJg3ezvnamNnspKKARMnsKDm4kPK7TWhZLMuIF7xSmMHIT7AHuJB0ItCh7puEPk-pf3Qgh-IPZf2_MD1_EFIvaDv9cOTBb9dzunRiA58GkROSGnk0NACzEsj1ct5um7B0x-UNouJ?type=png)](https://mermaid.live/edit#pako:eNpdkc1qwkAURl9luKsWouTHTEwWhUQtWNpSVCjUcTFNriY0mUlnJlWrvntJVJAuL4dz7uI7QCozhAjWpdymOVeGPM-YYoIQQuIlg8eyMQYVieuawYr0eg9HBrPJfEG4yMjT-4LBkSRLBvH8rf86WZCRVEgSnn6hyBisrq3kosaCl3td6E5XWEtlyHeD2hRS6LY1altTMkf1U6R4UxhdClOhi01uzgUu9BZVJyb_X81Q11JobGF8C3tkvLxjMOaGf_KW36_Ago0qMoiMatCCClXF2xMOrcbA5Fghg4gwUJg1u14qS6kYMHECC2ouPqSsrraSzSaHaM1LjR2E6AA7iIZ-Pwxs6jh-6HmUDgIL9hC5Du17vuN6w4C6_sAdBCcLfruc3achHXrUD-2A0tCmgQWYFUaql_Nq3XinP6X2ibo)
 
| Component | Responsibility |
|-----------|----------------|
| **Flutter App** | User interface, local state, secure token storage, and communication with the backend only |
| **Backend** | Business logic, data flow, and the integration layer between the app and the AI service |
| **AI Service** | Data analysis, insights and recommendations, and report question answering |
 
### Mobile Architecture: Feature-Based Clean Architecture
 
Each feature is self-contained and divided into three layers:
 
```

lib/
└── features/
    └── <feature_name>/
        ├── controller/      # Cubits and states
        ├── data/            # Data sources, models
        ├── presentation/    # Views, widgets
        └── repository/      # Repository abstractions and implementations

```
 
- **Separation of concerns:** user interface, business logic, and data access are isolated in separate layers.
- **Repository pattern:** the domain layer depends on abstractions rather than on networking or storage details.
- **State and dependencies:** Cubit manages state per feature, and GetIt manages dependency injection.
- **Feature-based organization:** keeps the codebase maintainable and scalable as new features are added.
 
### Authentication and Token Management
 
The app uses JWT access tokens and rotating refresh tokens, stored in Flutter Secure Storage. A Dio interceptor refreshes expired tokens and retries the original request automatically.
 
[![](https://mermaid.ink/img/pako:eNp1kk1rwkAQhv_KMOco0SSm2YNgKQUPLVLppeSyJGOyaHa3s7v4hf-9JK2lBT3OzPN-HOaMlakJBTr6DKQrelKyYdmVXGoAACvZq0pZqT0srAXp4HkXvCfux5vUatlTj7Lakq4H4ootrB3N54vVUsBbH-c87JVvQVYVOQfebEn_sqvlqIetFZDGE3jXMvjWsDpRfdNvw-Ra4L--_LO8a_xK-3_hIHUNmvZ3lN9xvXDtDdNADoQDpcFRFZjAecOyoZsdPR_BsGqUlrtr1Vu91mEotQk95azRjjDChlWNwnOgCDviTvYjnnt5ib6ljkoUUCJTHQ6jWvJ2VJmd4RJLfcEIrdQfxnRXCzahaVFs5M7RcERxxgOKSRKP04dZMUlmaVzk6SzCI4rptBhPkrwo4myaFvk0Sy8Rnga7eJxlaZEWeZ7NkizO8iRCqpU3_PL9W8OLXb4ARpzILg?type=png)](https://mermaid.live/edit#pako:eNp1kk1Lw0AQhv_KMOe0JDGJyR6Eigg9KEXxIrksyTRZ2uyus7u0tfS_S6IVhfY4M8_7cZgjNqYlFOjoI5Bu6EHJjuVQc60BAKxkrxplpfawsBakg8dt8J54HC9Sq-VI3ctmQ7qdiDO2sHZ2d7dYLQW8jHHOw075HmTTkHPgzYb0L7tazkbYWgFZnMCblsH3htUntRf91kyuB_7ryz_Lq8bPtPsXDlK3oGl3RfkdNwpfvWGayIlwoDQ4agITOG9YdnSxo-cDGFad0nJ7rnqp12uYSq3DSDlrtCOMsGPVovAcKMKBeJDjiMdRXqPvaaAaBdTI1Ib9rJW8mTVma7jGWp8wQiv1uzHD2YJN6HoUa7l1NB1RHHGPIkmyeVIVWVmkN1lRFXEe4QFFmubzOCurNC-Km-S2LE4Rfk528Tyvyts4K7M4Taq0zKsIqVXe8NP3b00vdvoCRV_IKQ)
 
---
 
## 🚀 Getting Started
 
### Prerequisites
 
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (stable channel)
- Dart (included with Flutter)
- Android Studio or VS Code with the Flutter extension
- A running instance of the KIRA backend <!-- TODO: add backend setup link or instructions -->
 
### Installation
 
```bash
# 1. Clone the repository
git clone https://github.com/yousefa7med/KIRA.git
cd KIRA
 
# 2. Install dependencies
flutter pub get
 
# 3. Run the application
flutter run
```
 
---
 
## 📬 Contact
 
<!-- TODO: add your real links -->
 
- **LinkedIn:** [1youssef-ahmed](https://www.linkedin.com/in/1youssef-ahmed/)
- **Email:** [youssefahmedserag@gmail.com](mailto:youssefahmedserag@gmail.com)
- **GitHub:** [@yousefa7med](https://github.com/yousefa7med)
 
---
 
 
