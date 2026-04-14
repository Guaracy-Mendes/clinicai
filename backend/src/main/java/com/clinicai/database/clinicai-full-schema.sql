– ClinicAI Unified Database Schema

CREATE TABLE patient ( id UUID PRIMARY KEY, tenant_id UUID NOT NULL,
first_name TEXT NOT NULL, last_name TEXT NOT NULL, date_of_birth DATE,
created_at TIMESTAMP NOT NULL );

CREATE TABLE appointment ( id UUID PRIMARY KEY, tenant_id UUID NOT NULL,
patient_id UUID NOT NULL, scheduled_at TIMESTAMP NOT NULL, status TEXT
NOT NULL, created_at TIMESTAMP NOT NULL );

CREATE TABLE provider ( id UUID PRIMARY KEY, tenant_id UUID NOT NULL,
name TEXT NOT NULL, specialty TEXT, created_at TIMESTAMP NOT NULL );

CREATE TABLE inventory_product ( id UUID PRIMARY KEY, tenant_id UUID NOT
NULL, product_name TEXT NOT NULL, sku TEXT NOT NULL, created_at
TIMESTAMP NOT NULL );

CREATE TABLE invoice ( id UUID PRIMARY KEY, tenant_id UUID NOT NULL,
patient_id UUID NOT NULL, total_amount NUMERIC(12,2), status TEXT NOT
NULL, created_at TIMESTAMP NOT NULL );

CREATE TABLE audit_log ( id UUID PRIMARY KEY, tenant_id UUID NOT NULL,
entity_name TEXT NOT NULL, action TEXT NOT NULL, performed_by UUID,
performed_at TIMESTAMP NOT NULL );
