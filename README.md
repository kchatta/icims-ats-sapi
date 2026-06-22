# iCIMS ATS SAPI

A MuleSoft API application that provides integration with iCIMS Applicant Tracking System (ATS). This API enables management of candidate profiles, jobs, and applicant workflows.

## 📋 Table of Contents

- [Overview](#overview)
- [Features](#features)
- [API Endpoints](#api-endpoints)
- [Prerequisites](#prerequisites)
- [Configuration](#configuration)
- [Building and Running](#building-and-running)
- [Testing](#testing)
- [Project Structure](#project-structure)
- [Authentication](#authentication)

## 🎯 Overview

This MuleSoft application serves as a RESTful API layer for interacting with the iCIMS ATS system. It handles OAuth authentication, data transformation, and provides a standardized interface for managing candidate profiles, job postings, and applicant workflows.

## ✨ Features

- **Profile Management**: Create, retrieve, update, and search candidate profiles
- **Job Management**: Retrieve job details with custom field support
- **Applicant Workflow Management**: Create and retrieve applicant workflows
- **OAuth Integration**: Secure authentication with iCIMS using OAuth 2.0
- **Token Caching**: Efficient OAuth token caching to reduce API calls
- **Error Handling**: Comprehensive error handling with detailed error responses
- **Logging**: Request/response logging with correlation IDs

## 🔌 API Endpoints

### Health Check
- **GET** `/health-check` - Check API health status

### Profile Management
- **GET** `/cpt/profile` - Search profiles by query parameters
- **GET** `/cpt/profile/{personId}` - Get profile by person ID
- **POST** `/cpt/profile` - Create a new profile
- **PATCH** `/cpt/profile/{personId}` - Update an existing profile

### Job Management
- **GET** `/cpt/job/{jobId}` - Get job details by job ID
  - Optional query parameter: `fields` - Comma-separated list of fields to return

### Applicant Workflow Management
- **GET** `/cpt/applicantworkflows/{workflowId}` - Get applicant workflow by workflow ID
  - Optional query parameter: `fields` - Comma-separated list of fields to return
- **POST** `/cpt/applicantworkflows` - Create a new applicant workflow
  - Automatically searches for existing workflow ID if creation fails with duplicate error

## 📦 Prerequisites

- **Mule Runtime**: 4.6+ (Java 8+)
- **Maven**: 3.6+
- **Anypoint Studio**: 7.x+ (for development)
- **Java**: JDK 8 or higher

## ⚙️ Configuration

### Environment Configuration Files

Configuration files are located in `src/main/resources/config/`:

- `configuration-common.yaml` - Common configuration settings
- `configuration-dev.yaml` - Development environment settings
- `configuration-prod.yaml` - Production environment settings

## 📁 Project Structure

```
icims-ats-sapi/
├── src/
│   ├── main/
│   │   ├── mule/
│   │   │   ├── api.xml                    # API routing configuration
│   │   │   ├── global-configurations.xml  # Global configs (HTTP, OAuth, etc.)
│   │   │   ├── implementations/          # Implementation flows for each endpoint
│   │   │   ├── framework/                # Common processing flows
│   │   │   └── subflows/                 # Reusable subflows
│   │   └── resources/
│   │       ├── config/                    # Configuration YAML files
│   │       ├── dwl/                      # DataWeave transformation files
│   │       └── log4j2.xml                # Logging configuration
│   └── test/
│       ├── munit/                        # MUnit test files
│       └── resources/                    # Test data files
├── pom.xml                               # Maven project configuration
└── README.md                             # This file
```

### Key Directories

- **`implementations/`**: Contains the main business logic flows for each endpoint
- **`dwl/`**: DataWeave transformation scripts for request/response mapping
- **`config/`**: Environment-specific configuration files
- **`framework/`**: Common processing flows (inbound/outbound processing, error handling)

## 🔐 Authentication

The API uses OAuth 2.0 Client Credentials flow to authenticate with iCIMS:

1. OAuth token is automatically obtained using client credentials
2. Token is cached in memory to reduce API calls
3. Token is refreshed automatically when expired
4. All requests to iCIMS include the Bearer token in the Authorization header