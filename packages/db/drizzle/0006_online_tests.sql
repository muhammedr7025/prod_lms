CREATE TABLE "online_test" (
	"id" uuid PRIMARY KEY NOT NULL,
	"batch_id" uuid NOT NULL,
	"branch_id" uuid NOT NULL,
	"teacher_user_id" uuid NOT NULL,
	"title" text NOT NULL,
	"instructions" text,
	"opens_at" timestamp with time zone NOT NULL,
	"closes_at" timestamp with time zone NOT NULL,
	"duration_min" integer NOT NULL,
	"shuffle_questions" boolean DEFAULT true NOT NULL,
	"shuffle_options" boolean DEFAULT true NOT NULL,
	"negative_mark" numeric DEFAULT 0 NOT NULL,
	"result_mode" text DEFAULT 'on_release' NOT NULL,
	"status" text DEFAULT 'draft' NOT NULL,
	"published_at" timestamp with time zone,
	"results_released_at" timestamp with time zone,
	"exam_id" uuid,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "online_test_attempt" (
	"id" uuid PRIMARY KEY NOT NULL,
	"test_id" uuid NOT NULL,
	"enrollment_id" uuid NOT NULL,
	"started_at" timestamp with time zone DEFAULT now() NOT NULL,
	"deadline_at" timestamp with time zone NOT NULL,
	"submitted_at" timestamp with time zone,
	"auto_submitted" boolean DEFAULT false NOT NULL,
	"question_order" jsonb NOT NULL,
	"option_orders" jsonb NOT NULL,
	"answers" jsonb DEFAULT '{}'::jsonb NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "online_test_question" (
	"id" uuid PRIMARY KEY NOT NULL,
	"test_id" uuid NOT NULL,
	"position" integer NOT NULL,
	"prompt" text NOT NULL,
	"options" jsonb NOT NULL,
	"correct_index" integer NOT NULL,
	"marks" integer DEFAULT 1 NOT NULL,
	"explanation" text
);
--> statement-breakpoint
ALTER TABLE "online_test_question" ADD CONSTRAINT "online_test_question_test_id_online_test_id_fk" FOREIGN KEY ("test_id") REFERENCES "public"."online_test"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
CREATE INDEX "online_test_batch_id_index" ON "online_test" USING btree ("batch_id");--> statement-breakpoint
CREATE INDEX "online_test_branch_id_status_index" ON "online_test" USING btree ("branch_id","status");--> statement-breakpoint
CREATE UNIQUE INDEX "online_test_attempt_test_id_enrollment_id_index" ON "online_test_attempt" USING btree ("test_id","enrollment_id");--> statement-breakpoint
CREATE INDEX "online_test_attempt_enrollment_id_index" ON "online_test_attempt" USING btree ("enrollment_id");--> statement-breakpoint
CREATE INDEX "online_test_question_test_id_position_index" ON "online_test_question" USING btree ("test_id","position");