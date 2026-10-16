# Legacy Feature Mapping (ShopifySealConcept -> OnPrem Hybrid)

This list helps decide what to reimplement from ShopifySealConcept after switching to the Microsoft-based hybrid connector.

## Keep From Microsoft Core

- Shopify GraphQL/REST communication and throttling
- Standard product/customer/order synchronization model
- Webhook-based order creation flow
- Token storage and refresh pipeline
- Shop setup, mappings, and job queue orchestration

## Candidate Legacy Features To Reimplement

1. Legacy item selection rules tied to specific catalogs
- Source: SEA Webshop Events, SEA Job Queue Webshop, SEA Transfer Item Webshop
- Why: Custom catalog-dependent item publishing behavior

2. Legacy customer staging table and transfer flags
- Source: table SEA Webshop Customer + related actions
- Why: Manual queueing and transfer audit statuses

3. Legacy order status callback and tracking URL update logic
- Source: SEA Job Queue Webshop.CompletelyShipped + SEA Webshop Order Status
- Why: Custom shipped/delivered callback behavior

4. Legacy ship-to address API relay
- Source: SEA Ship to Addresses API + transfer helpers
- Why: If external Shopify middleware still depends on these endpoints

5. Legacy mass transfer sessions
- Source: SEA Webshop Transfer Session and related routines
- Why: If bulk sync observability is required exactly as before

## Recommended Implementation Strategy

1. Start with only auth compatibility (already done).
2. Pilot one shop on the hybrid connector.
3. Add legacy features as separate extension objects where possible.
4. Avoid editing Microsoft-origin files for business behavior unless strictly necessary.
5. Validate each feature migration with test scripts and known order samples.
