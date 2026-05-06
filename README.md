# Hospital Management Dataset

A comprehensive hospital management dataset with detailed information on doctors, patients, appointments, treatments, and billing. This dataset is designed for analyzing hospital operations, doctor performance, patient insights, and billing efficiency.

## 📋 Project Overview

This Hospital Management Dataset provides a complete view of hospital operations including:
- **Doctor Management**: Specialization, experience, performance metrics
- **Patient Management**: Demographics, insurance information, medical history
- **Appointment Management**: Scheduling, status tracking, and analysis
- **Treatment Records**: Treatment types, costs, and patient outcomes
- **Billing System**: Invoice tracking, payment methods, and financial records

## 📁 Folder Structure

```
Hospital Management Dataset/
├── csv/                          # CSV data files
│   ├── doctors.csv              # Doctor information and specialization
│   ├── patients.csv             # Patient demographics and insurance details
│   ├── appointments.csv         # Appointment scheduling records
│   ├── appointment_analysis.csv # Processed appointment metrics
│   ├── treatments.csv           # Treatment records and details
│   ├── treatments_insights.csv  # Treatment analysis and insights
│   ├── billing.csv              # Billing and payment information
│   ├── billing_efficiency.csv   # Billing efficiency metrics
│   ├── doctor_performance.csv   # Doctor performance metrics
│   └── patient_insights.csv     # Patient analysis and insights
├── sql/                          # SQL scripts for database setup
│   ├── 01_db_setup.sql          # Database and table creation
│   ├── 02_doctors_performance.sql
│   ├── 03_patients_insights.sql
│   ├── 04_appointment_analysis.sql
│   ├── 05_billing_efficiency.sql
│   └── 06_treatment_insights.sql
├── excel/                        # Excel workbook with all data
│   └── hospital_management.xlsx
├── power bi/                     # Power BI dashboards
│   └── hospital_management_reports.pbix
└── screenshots/                  # Dashboard and report screenshots
    ├── hospital performance executive dashboard.png
    ├── Hospital performance overview reports.png
    ├── Appointment analysis reports.png
    ├── Doctors performance reports.png
    └── Billing Insights report.png
```

## 📊 Data Tables

### Doctors Table
- **doctor_id**: Unique identifier for each doctor
- **first_name, last_name**: Doctor's name
- **specialization**: Medical specialization (e.g., Pediatrics, Dermatology, Oncology)
- **phone_number**: Contact number
- **years_experience**: Years of medical experience
- **hospital_branch**: Assigned hospital branch
- **email**: Professional email address

### Patients Table
- **patient_id**: Unique identifier for each patient
- **first_name, last_name**: Patient's name
- **gender**: Patient's gender
- **date_of_birth**: Date of birth
- **contact_number**: Phone number
- **address**: Residential address
- **registration_date**: Date of registration
- **insurance_provider**: Insurance company name
- **insurance_number**: Insurance policy number
- **email**: Email address

### Appointments Table
- **appointment_id**: Unique appointment identifier
- **patient_id**: Reference to patient
- **doctor_id**: Reference to doctor
- **appointment_date**: Date of appointment
- **appointment_time**: Time of appointment
- **reason_for_visit**: Medical reason
- **status**: Appointment status (Scheduled, Completed, Cancelled)

### Treatments Table
- **treatment_id**: Unique treatment identifier
- **patient_id**: Reference to patient
- **doctor_id**: Reference to doctor
- **treatment_type**: Type of treatment
- **treatment_date**: Date of treatment
- **cost**: Treatment cost
- **outcome**: Treatment outcome

### Billing Table
- **bill_id**: Unique billing identifier
- **patient_id**: Reference to patient
- **treatment_id**: Reference to treatment
- **bill_date**: Date of billing
- **amount**: Amount charged
- **payment_method**: Method of payment
- **payment_status**: Payment status (Paid, Pending, Failed)

## 📈 Dashboard & Reports

### 1. Hospital Performance Executive Dashboard
![Hospital Performance Executive Dashboard](screenshots/hospital%20performance%20executive%20dashboard.png)

High-level overview of hospital performance metrics and key indicators.

### 2. Hospital Performance Overview Reports
![Hospital Performance Overview Reports](screenshots/Hospital%20performance%20overview%20reports.png)

Comprehensive hospital operational metrics and performance indicators.

### 3. Appointment Analysis Reports
![Appointment Analysis Reports](screenshots/Appointment%20analysis%20reports.png)

Detailed analysis of appointment scheduling patterns, completion rates, and trends.

### 4. Doctors Performance Reports
![Doctors Performance Reports](screenshots/Doctors%20performance%20reports.png)

Individual and comparative doctor performance metrics including patient satisfaction and efficiency.

### 5. Billing Insights Report
![Billing Insights Report](screenshots/Billing%20Insights%20report.png)

Financial analysis including payment status, billing trends, and revenue metrics.

## 🔧 Getting Started

### Prerequisites
- MySQL/MariaDB for database setup
- Excel for spreadsheet analysis
- Power BI Desktop for dashboard visualization
- Python/SQL tools for data analysis

### Database Setup

1. Execute the SQL scripts in order:
```bash
01_db_setup.sql              # Create tables and load initial data
02_doctors_performance.sql   # Create doctor performance views
03_patients_insights.sql     # Create patient insights views
04_appointment_analysis.sql  # Create appointment analysis views
05_billing_efficiency.sql    # Create billing efficiency views
06_treatment_insights.sql    # Create treatment insights views
```

2. The CSV files will be automatically loaded into the database tables.

### Using Excel
- Open `hospital_management.xlsx` to view all data in a spreadsheet format
- Use built-in filters and pivot tables for ad-hoc analysis

### Power BI Dashboards
- Open `hospital_management_reports.pbix` in Power BI Desktop
- Connect to your database or use the embedded data
- Interact with visualizations and reports

## 📊 Key Insights

### Doctor Performance
- Track doctor efficiency and patient load
- Analyze specialization-wise performance
- Identify top-performing doctors and treatment outcomes

### Patient Analytics
- Monitor patient registration trends
- Analyze insurance distribution
- Track patient visit frequency and outcomes

### Appointment Management
- Identify peak appointment times
- Analyze no-show rates and cancellations
- Optimize scheduling efficiency

### Financial Analysis
- Track revenue and outstanding payments
- Analyze billing efficiency
- Monitor payment method preferences

## 🎯 Use Cases

1. **Hospital Administration**: Monitor overall hospital performance and operations
2. **Doctor Management**: Evaluate doctor performance and workload distribution
3. **Patient Care**: Track patient history and treatment outcomes
4. **Financial Planning**: Analyze billing trends and revenue forecasting
5. **Resource Planning**: Optimize appointment scheduling and resource allocation
6. **Quality Assurance**: Monitor treatment outcomes and patient satisfaction

## 📝 Data Quality

- All tables include primary and foreign key relationships
- Data is normalized and consistent
- Timestamps and dates are in standard format (YYYY-MM-DD)
- Contact information includes validation

## 🚀 Queries & Analysis

The SQL scripts include pre-built queries for:
- Doctor performance analysis
- Patient demographics and trends
- Appointment scheduling analytics
- Billing efficiency metrics
- Treatment outcomes and insights

## 📞 Support

For questions or issues with the dataset:
- Review the SQL scripts for schema details
- Check the Power BI dashboards for visual insights
- Refer to the CSV files for raw data exploration

## 📄 License

This dataset is provided for educational and analytical purposes.

## 👥 Contributors

Hospital Management System - Analytics & Database Design

---

**Last Updated**: May 2026

For more information about hospital management systems and healthcare analytics, please refer to the documentation and dashboards included in this repository.

