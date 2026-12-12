# Reviewed implementation mapping

The original report and EER image describe the conceptual two-fact, six-dimension model. The optional implementation adds source identifiers rental_id and payment_id with UNIQUE constraints, and a nullable return_date_key referencing dim_date. Rental date is named rental_date_key rather than date_key. Both facts share the six dimensions; payment film_key can be NULL for payments without a rental.

- Date: generated from rental, return and payment dates. Implemented column names quarter, day_name, is_weekend.
- Location: district from address, city from city, country from country; grouped by city and district. Both facts use customer geography.
- Customer: customer_id, full_name, email, active and create_date.
- Film: film, language, category, film_category; deterministic primary category for each film (a bridge would be appropriate if multi-category analysis is required).
- Store: store, manager from staff, and address.
- Staff: staff_id, full_name, email, active and store_id.
- Rental: one row per rental_id; rental_count = 1, completed elapsed whole days and nonnegative late days. Open rentals have NULL duration and return date.
- Payment: one row per payment_id; payment_count = 1 and payment_amount; film/store traced through rental, with staff store fallback when rental is absent.

The ETL checks required and optional foreign keys, natural-key uniqueness, source counts, negative amounts and invalid durations. It loads dimensions before facts using append into existing tables, preserving constraints. It deletes facts before dimensions on each full refresh. This is a Type 1 snapshot; a historical warehouse would require persistent key mappings and Type 2 effective dates. This implementation is a review revision, not a verified MySQL run.
