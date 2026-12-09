-- CreateTable
CREATE TABLE "users" (
    "id" BIGSERIAL NOT NULL,
    "full_name" VARCHAR(150) NOT NULL,
    "username" VARCHAR(80),
    "email" VARCHAR(255),
    "password_hash" TEXT NOT NULL,
    "role" VARCHAR(20) NOT NULL,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "users_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "citizens" (
    "id" BIGSERIAL NOT NULL,
    "citizen_reference_no" VARCHAR(40),
    "full_name" VARCHAR(150) NOT NULL,
    "mobile_number" VARCHAR(20),
    "email" VARCHAR(255),
    "address" TEXT,
    "village" VARCHAR(100),
    "mandal" VARCHAR(100),
    "district" VARCHAR(100),
    "pin_code" VARCHAR(10),
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "citizens_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "complaints" (
    "id" BIGSERIAL NOT NULL,
    "citizen_id" BIGINT NOT NULL,
    "registered_by" BIGINT NOT NULL,
    "complaint_description" TEXT,
    "input_type" VARCHAR(10) NOT NULL,
    "language" VARCHAR(10),
    "transcribed_text" TEXT,
    "extracted_entities" JSONB,
    "classification_confidence" DECIMAL(5,4),
    "category_id" BIGINT,
    "recommended_department_id" BIGINT,
    "grievance_village" VARCHAR(100),
    "grievance_mandal" VARCHAR(100),
    "grievance_district" VARCHAR(100),
    "processing_status" VARCHAR(20) NOT NULL DEFAULT 'PENDING',
    "processing_error" TEXT,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "complaints_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "grievance_categories" (
    "id" BIGSERIAL NOT NULL,
    "category_code" VARCHAR(50) NOT NULL,
    "category_name" VARCHAR(150) NOT NULL,
    "description" TEXT,
    "is_active" BOOLEAN NOT NULL DEFAULT true,

    CONSTRAINT "grievance_categories_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "departments" (
    "id" BIGSERIAL NOT NULL,
    "department_name" VARCHAR(180) NOT NULL,
    "department_code" VARCHAR(50),
    "description" TEXT,
    "is_active" BOOLEAN NOT NULL DEFAULT true,

    CONSTRAINT "departments_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "department_mappings" (
    "id" BIGSERIAL NOT NULL,
    "category_id" BIGINT NOT NULL,
    "department_id" BIGINT NOT NULL,
    "is_primary" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,

    CONSTRAINT "department_mappings_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "generated_letters" (
    "id" BIGSERIAL NOT NULL,
    "complaint_id" BIGINT NOT NULL,
    "approval_id" BIGINT NOT NULL,
    "language" VARCHAR(10) NOT NULL,
    "subject" VARCHAR(300) NOT NULL,
    "recipient" TEXT,
    "letter_body" TEXT NOT NULL,
    "generated_content" JSONB,
    "generated_by" VARCHAR(20) NOT NULL,
    "pdf_storage_key" TEXT,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "generated_letters_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "approvals" (
    "id" BIGSERIAL NOT NULL,
    "complaint_id" BIGINT NOT NULL,
    "officer_user_id" BIGINT NOT NULL,
    "decision" VARCHAR(30) NOT NULL,
    "comments" TEXT,
    "reviewed_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "approvals_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "audit_logs" (
    "id" BIGSERIAL NOT NULL,
    "user_id" BIGINT,
    "action" VARCHAR(100) NOT NULL,
    "entity_type" VARCHAR(50) NOT NULL,
    "entity_id" VARCHAR(80) NOT NULL,
    "details" JSONB,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "audit_logs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "complaint_processing_logs" (
    "id" BIGSERIAL NOT NULL,
    "complaint_id" BIGINT NOT NULL,
    "processing_stage" VARCHAR(50) NOT NULL,
    "status" VARCHAR(20) NOT NULL,
    "error_message" TEXT,
    "processing_details" JSONB,
    "started_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "completed_at" TIMESTAMPTZ(6),

    CONSTRAINT "complaint_processing_logs_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "citizens_citizen_reference_no_key" ON "citizens"("citizen_reference_no");

-- CreateIndex
CREATE INDEX "complaints_citizen_id_idx" ON "complaints"("citizen_id");

-- CreateIndex
CREATE INDEX "complaints_registered_by_idx" ON "complaints"("registered_by");

-- CreateIndex
CREATE INDEX "complaints_category_id_idx" ON "complaints"("category_id");

-- CreateIndex
CREATE INDEX "complaints_recommended_department_id_idx" ON "complaints"("recommended_department_id");

-- CreateIndex
CREATE INDEX "complaints_processing_status_idx" ON "complaints"("processing_status");

-- CreateIndex
CREATE UNIQUE INDEX "grievance_categories_category_code_key" ON "grievance_categories"("category_code");

-- CreateIndex
CREATE INDEX "department_mappings_department_id_idx" ON "department_mappings"("department_id");

-- CreateIndex
CREATE UNIQUE INDEX "department_mappings_category_id_department_id_key" ON "department_mappings"("category_id", "department_id");

-- CreateIndex
CREATE UNIQUE INDEX "generated_letters_complaint_id_key" ON "generated_letters"("complaint_id");

-- CreateIndex
CREATE INDEX "approvals_complaint_id_idx" ON "approvals"("complaint_id");

-- CreateIndex
CREATE INDEX "approvals_officer_user_id_idx" ON "approvals"("officer_user_id");

-- CreateIndex
CREATE UNIQUE INDEX "approvals_id_complaint_id_key" ON "approvals"("id", "complaint_id");

-- CreateIndex
CREATE INDEX "audit_logs_user_id_idx" ON "audit_logs"("user_id");

-- CreateIndex
CREATE INDEX "audit_logs_entity_type_entity_id_idx" ON "audit_logs"("entity_type", "entity_id");

-- CreateIndex
CREATE INDEX "complaint_processing_logs_complaint_id_idx" ON "complaint_processing_logs"("complaint_id");

-- CreateIndex
CREATE INDEX "complaint_processing_logs_processing_stage_idx" ON "complaint_processing_logs"("processing_stage");

-- AddForeignKey
ALTER TABLE "complaints" ADD CONSTRAINT "complaints_citizen_id_fkey" FOREIGN KEY ("citizen_id") REFERENCES "citizens"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "complaints" ADD CONSTRAINT "complaints_registered_by_fkey" FOREIGN KEY ("registered_by") REFERENCES "users"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "complaints" ADD CONSTRAINT "complaints_category_id_fkey" FOREIGN KEY ("category_id") REFERENCES "grievance_categories"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "complaints" ADD CONSTRAINT "complaints_recommended_department_id_fkey" FOREIGN KEY ("recommended_department_id") REFERENCES "departments"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "department_mappings" ADD CONSTRAINT "department_mappings_category_id_fkey" FOREIGN KEY ("category_id") REFERENCES "grievance_categories"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "department_mappings" ADD CONSTRAINT "department_mappings_department_id_fkey" FOREIGN KEY ("department_id") REFERENCES "departments"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "generated_letters" ADD CONSTRAINT "generated_letters_complaint_id_fkey" FOREIGN KEY ("complaint_id") REFERENCES "complaints"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "generated_letters" ADD CONSTRAINT "generated_letters_approval_id_complaint_id_fkey" FOREIGN KEY ("approval_id", "complaint_id") REFERENCES "approvals"("id", "complaint_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "approvals" ADD CONSTRAINT "approvals_complaint_id_fkey" FOREIGN KEY ("complaint_id") REFERENCES "complaints"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "approvals" ADD CONSTRAINT "approvals_officer_user_id_fkey" FOREIGN KEY ("officer_user_id") REFERENCES "users"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "audit_logs" ADD CONSTRAINT "audit_logs_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "complaint_processing_logs" ADD CONSTRAINT "complaint_processing_logs_complaint_id_fkey" FOREIGN KEY ("complaint_id") REFERENCES "complaints"("id") ON DELETE RESTRICT ON UPDATE CASCADE;


-- ============================================
-- ADDITIONAL SMART GRIEVANCE INTEGRITY RULES
-- ============================================

-- USERS: At least one login identifier is required.
ALTER TABLE "users"
ADD CONSTRAINT "users_login_identifier_check"
CHECK (
    (
        "username" IS NOT NULL
        AND LENGTH(TRIM("username")) > 0
    )
    OR
    (
        "email" IS NOT NULL
        AND LENGTH(TRIM("email")) > 0
    )
);

-- USERS: Case-insensitive uniqueness.
CREATE UNIQUE INDEX "users_username_lower_unique"
ON "users" (LOWER("username"))
WHERE "username" IS NOT NULL;

CREATE UNIQUE INDEX "users_email_lower_unique"
ON "users" (LOWER("email"))
WHERE "email" IS NOT NULL;

-- USERS: Valid roles only.
ALTER TABLE "users"
ADD CONSTRAINT "users_role_check"
CHECK ("role" IN ('ADMIN', 'OFFICER'));

-- COMPLAINTS: Valid input types.
ALTER TABLE "complaints"
ADD CONSTRAINT "complaints_input_type_check"
CHECK ("input_type" IN ('TEXT', 'VOICE'));

-- COMPLAINTS: Valid processing statuses.
ALTER TABLE "complaints"
ADD CONSTRAINT "complaints_processing_status_check"
CHECK (
    "processing_status" IN (
        'PENDING',
        'PROCESSING',
        'COMPLETED',
        'FAILED'
    )
);

-- COMPLAINTS: Typed complaints require a description.
ALTER TABLE "complaints"
ADD CONSTRAINT "complaints_description_check"
CHECK (
    "input_type" <> 'TEXT'
    OR "complaint_description" IS NOT NULL
);

-- COMPLAINTS: Confidence must be between 0 and 1.
ALTER TABLE "complaints"
ADD CONSTRAINT "complaints_confidence_check"
CHECK (
    "classification_confidence" IS NULL
    OR (
        "classification_confidence" >= 0
        AND "classification_confidence" <= 1
    )
);

-- DEPARTMENT MAPPINGS: Only one active primary
-- department is allowed per category.
CREATE UNIQUE INDEX "department_mappings_one_active_primary"
ON "department_mappings" ("category_id")
WHERE "is_primary" = TRUE
AND "is_active" = TRUE;

-- APPROVALS: Only agreed decisions are allowed.
ALTER TABLE "approvals"
ADD CONSTRAINT "approvals_decision_check"
CHECK (
    "decision" IN ('NEEDS_CORRECTION', 'APPROVED')
);

-- PROCESSING LOGS: Valid attempt statuses.
ALTER TABLE "complaint_processing_logs"
ADD CONSTRAINT "processing_logs_status_check"
CHECK (
    "status" IN ('STARTED', 'COMPLETED', 'FAILED')
);
