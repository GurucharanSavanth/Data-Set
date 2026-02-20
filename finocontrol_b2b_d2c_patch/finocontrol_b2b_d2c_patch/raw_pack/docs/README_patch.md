# B2B vs D2C Patch Files (Synthetic, NDA-safe)

This patch adds explicit separation between B2B and D2C learners.

## Missing files added
- core_csv_pack/accounts.csv
- core_csv_pack/account_memberships.csv

## Updated file
- core_csv_pack/learners.csv
  - Added columns: customer_motion (B2B/D2C), account_id (nullable; populated for B2B)

## Join keys
- accounts.account_id = learners.account_id (only when learners.customer_motion == 'B2B')
- accounts.account_id = account_memberships.account_id
- learners.learner_id = account_memberships.learner_id

## Determinism
- Generated with fixed seed 42069.
- Timestamps use ISO 8601 UTC with 'Z' designator (e.g., 2026-02-19T23:59:59Z).
