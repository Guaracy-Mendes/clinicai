#!/usr/bin/env bash

set -e

echo "======================================="
echo "ClinicAI Monorepo Bootstrap Script"
echo "======================================="

ROOT="clinicai"

mkdir -p $ROOT
cd $ROOT

echo "Creating repository structure..."

########################################
# ROOT FILES
########################################

touch README.md
touch LICENSE
touch .gitignore

########################################
# BACKEND
########################################

mkdir -p backend

cd backend

touch pom.xml
touch Dockerfile
touch application.yaml
touch application-prod.yaml
touch logback.xml

########################################
# DOMAIN LAYERS
########################################

mkdir -p src/main/java/com/clinicai

cd src/main/java/com/clinicai

########################################
# CORE
########################################

mkdir -p core

touch core/TenantContext.java
touch core/BaseEntity.java
touch core/AuditEntity.java

########################################
# DEMOGRAPHIC DOMAIN
########################################

mkdir -p demographic

touch demographic/Patient.java
touch demographic/Guardian.java
touch demographic/Address.java
touch demographic/Phone.java
touch demographic/Email.java
touch demographic/EmergencyContact.java

########################################
# CLINICAL DOMAIN
########################################

mkdir -p clinical

touch clinical/Appointment.java
touch clinical/Encounter.java
touch clinical/Provider.java
touch clinical/Observation.java
touch clinical/Diagnosis.java
touch clinical/Procedure.java
touch clinical/Medication.java
touch clinical/Allergy.java
touch clinical/Immunization.java
touch clinical/CarePlan.java
touch clinical/ClinicalDocument.java

########################################
# FINANCIAL DOMAIN
########################################

mkdir -p financial

touch financial/Billing.java
touch financial/Invoice.java
touch financial/Payment.java
touch financial/InsuranceClaim.java
touch financial/Coverage.java
touch financial/Authorization.java
touch financial/Eligibility.java
touch financial/RevenueCycle.java
touch financial/Ledger.java
touch financial/Refund.java
touch financial/Adjustment.java

########################################
# INVENTORY DOMAIN
########################################

mkdir -p inventory

touch inventory/InventoryProduct.java
touch inventory/InventoryBatch.java
touch inventory/StockMovement.java
touch inventory/Supplier.java
touch inventory/ProcurementOrder.java
touch inventory/PurchaseOrder.java
touch inventory/Receiving.java
touch inventory/ColdChainMonitoring.java
touch inventory/WarehouseLocation.java
touch inventory/InventoryAdjustment.java
touch inventory/StockTransfer.java

########################################
# PLATFORM GOVERNANCE
########################################

mkdir -p platform

touch platform/Tenant.java
touch platform/User.java
touch platform/Role.java
touch platform/Permission.java
touch platform/Organization.java
touch platform/Facility.java
touch platform/Department.java
touch platform/AuditLog.java
touch platform/Backup.java
touch platform/Recovery.java
touch platform/Release.java
touch platform/Configuration.java
touch platform/SystemHealth.java
touch platform/Monitoring.java

########################################
# SECURITY
########################################

mkdir -p security

touch security/OAuthService.java
touch security/MFAService.java
touch security/ConsentService.java
touch security/EncryptionService.java
touch security/KeyManagementService.java
touch security/PIIProtectionService.java

########################################
# CONTROLLERS
########################################

mkdir -p controllers

touch controllers/PatientController.java
touch controllers/AppointmentController.java
touch controllers/InvoiceController.java
touch controllers/InventoryController.java
touch controllers/AuthController.java
touch controllers/AdminController.java

########################################
# SERVICES
########################################

mkdir -p services

touch services/PatientService.java
touch services/AppointmentService.java
touch services/BillingService.java
touch services/InventoryService.java
touch services/WorkflowService.java

########################################
# REPOSITORIES
########################################

mkdir -p repositories

touch repositories/PatientRepository.java
touch repositories/AppointmentRepository.java
touch repositories/InvoiceRepository.java
touch repositories/InventoryRepository.java

########################################
# CONFIGURATION
########################################

mkdir -p config

touch config/SecurityConfig.java
touch config/DatabaseConfig.java
touch config/CacheConfig.java
touch config/KafkaConfig.java
touch config/OpenTelemetryConfig.java

########################################
# DATABASE
########################################

mkdir -p database

touch database/schema.sql
touch database/migrations.sql
touch database/seed.sql

########################################
# API
########################################

mkdir -p api

touch api/openapi.yaml

########################################
# MESSAGING
########################################

mkdir -p messaging

touch messaging/KafkaProducer.java
touch messaging/KafkaConsumer.java

########################################
# SEARCH
########################################

mkdir -p search

touch search/ElasticConfig.java

########################################
# TESTS
########################################

mkdir -p src/test/java

touch src/test/java/IntegrationTest.java
touch src/test/java/SecurityTest.java

cd ../../../../../

########################################
# FRONTEND
########################################

mkdir -p frontend

cd frontend

touch angular.json
touch package.json
touch tsconfig.json

########################################
# APP
########################################

mkdir -p src/app

touch src/app/app.module.ts
touch src/app/app.component.ts

########################################
# CORE
########################################

mkdir -p src/app/core

touch src/app/core/api-client.ts
touch src/app/core/auth.service.ts
touch src/app/core/tenant.service.ts
touch src/app/core/audit.interceptor.ts
touch src/app/core/error-handler.ts

########################################
# SHARED
########################################

mkdir -p src/app/shared

touch src/app/shared/data-grid.component.ts
touch src/app/shared/form-engine.component.ts
touch src/app/shared/dashboard-widget.component.ts
touch src/app/shared/document-viewer.component.ts
touch src/app/shared/signature.component.ts
touch src/app/shared/calendar.component.ts

########################################
# FEATURE MODULES
########################################

mkdir -p src/app/features

touch src/app/features/patient.module.ts
touch src/app/features/appointment.module.ts
touch src/app/features/inventory.module.ts
touch src/app/features/billing.module.ts
touch src/app/features/admin.module.ts

########################################
# UI SYSTEMS
########################################

mkdir -p src/app/ui

touch src/app/ui/theme.service.ts
touch src/app/ui/layout.component.ts
touch src/app/ui/accessibility.service.ts
touch src/app/ui/i18n.service.ts

########################################
# OFFLINE
########################################

mkdir -p src/app/offline

touch src/app/offline/sync-engine.ts
touch src/app/offline/conflict-resolution.ts
touch src/app/offline/indexeddb.ts

########################################
# REALTIME
########################################

mkdir -p src/app/realtime

touch src/app/realtime/websocket-client.ts
touch src/app/realtime/notification.service.ts

cd ../../

########################################
# INFRASTRUCTURE
########################################

mkdir -p infrastructure

########################################
# KUBERNETES
########################################

mkdir -p infrastructure/kubernetes

touch infrastructure/kubernetes/deployment.yaml
touch infrastructure/kubernetes/service.yaml
touch infrastructure/kubernetes/hpa.yaml
touch infrastructure/kubernetes/ingress.yaml

########################################
# HELM
########################################

mkdir -p infrastructure/helm

touch infrastructure/helm/Chart.yaml
touch infrastructure/helm/values.yaml

########################################
# TERRAFORM
########################################

mkdir -p infrastructure/terraform

touch infrastructure/terraform/main.tf
touch infrastructure/terraform/variables.tf

########################################
# OBSERVABILITY
########################################

mkdir -p observability

touch observability/prometheus.yaml
touch observability/grafana.yaml
touch observability/loki.yaml
touch observability/alertmanager.yaml

########################################
# SECURITY
########################################

mkdir -p security

touch security/penetration-test.sh
touch security/vulnerability-scan.sh

########################################
# SCRIPTS
########################################

mkdir -p scripts

touch scripts/bootstrap.sh
touch scripts/deploy.sh
touch scripts/backup.sh
touch scripts/recovery.sh
touch scripts/load-test.sh

########################################
# RUNBOOKS
########################################

mkdir -p runbooks

touch runbooks/incident-response.md
touch runbooks/disaster-recovery.md
touch runbooks/deployment.md

########################################
# CI/CD
########################################

mkdir -p .github/workflows

touch .github/workflows/build.yml
touch .github/workflows/deploy.yml
touch .github/workflows/security-scan.yml

########################################

echo "======================================="
echo "ClinicAI repository structure created"
echo "======================================="
