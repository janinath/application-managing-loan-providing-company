# Django Project Setup and Usage Guide

## 📁 Project Overview
This document provides a complete guide for setting up and using the Django project hosted in this repository. It includes environment configuration, database setup, and essential commands for running and managing the application.

## 🧩 Project Structure

thanal/
├── bankaccounts/
├── transactions/
├── loan/
├── users/
├── manage.py
├── requirements.txt
├── .env        ← Not committed to Git
├── templates/
└── static/

## 🔧 Prerequisites

Python 3.x
pip (Python package manager)
PostgreSQL/MySQL/SQLite (based on your project)
Git

## 🛠️ Installation Steps
### 1.Clone the Repository

git clone https:/your-company-repo-urlproject-name.git
cd project-name

### 2.Set Up Virtual Environment
python -m venv env
source env/bin/activate  # Windows: env\Scripts\activate

### 3.Install Required Packages
pip install -r requirements.txt

## 🔐 Environment Variables (.env)
Create a .env file in the root of the project to securely manage environment-specific variables. Below is a sample .env structure:

       _ # Django Settings
        DEBUG=True
        SECRET_KEY=your-secret-key
        ALLOWED_HOSTS=127.0.0.1,localhost

        # Database Configuration
        DB_ENGINE=django.db.backends.postgresql
        DB_NAME=your_database_name
        DB_USER=your_username
        DB_PASSWORD=your_password
        DB_HOST=localhost
        DB_PORT=5432 _

## 🚀 Running the Application
### 1.Apply Migrations
python manage.py migrate

### 2.Create Superuser (Admin Panel Access)
python manage.py createsuperuser

### 3.Run the Development Server
python manage.py runserver

