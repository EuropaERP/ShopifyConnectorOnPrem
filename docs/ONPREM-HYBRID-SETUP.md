# Shopify Connector OnPrem Hybrid Setup

This app is a fork of Microsoft Shopify Connector (W1 App) with minimal changes for OnPrem OAuth credentials.

## What Changed

- App identity changed to a separate extension:
  - Name: Shopify Connector OnPrem Hybrid
  - Publisher: Seal Concept
  - App ID: 1183f03c-b767-4219-bed8-62e44e23bb34
- Shop setup fields added on table and card page:
  - OnPrem API Key
  - OnPrem API Secret
- Authentication management updated:
  - SaaS keeps using Azure Key Vault behavior.
  - OnPrem uses API key/secret from the Shopify Shop Card for OAuth token exchange and token refresh.

## How To Configure

1. Publish this extension to your OnPrem Business Central environment.
2. Open Shopify Shop Card.
3. Fill required fields:
   - Code
   - Shopify URL
   - OnPrem API Key
   - OnPrem API Secret
4. Enable the shop.
5. Complete Shopify OAuth consent flow.

## Notes

- Shopify URL must be the internal myshopify URL, not storefront domain.
- API key/secret must come from your Shopify custom app configuration.
- If token refresh fails after long inactivity, reconnect the shop.
- The OnPrem API key and secret fields use Shop field IDs 98000 and 98001,
  respectively, to separate them from upstream fields. This does not guarantee
  that future upstream changes cannot use the same IDs.
- These fields previously used IDs 210 and 211. No credential migration is
  provided: existing installations must be reinstalled and their shops
  reconfigured. Reinstallation may remove app data. Do not use this change as
  a data-preserving upgrade; back up any data that must be retained.

## Publisher Links Before Marketplace Submission

The following optional `app.json` properties were removed because the publisher
does not yet have suitable URLs. Add valid URLs before Marketplace submission:

- `privacyStatement`: the app's privacy statement.
- `EULA`: the app's license terms.
- `help`: app help and troubleshooting.
- `url`: the publisher or product website.
- `contextSensitiveHelpUrl`: the base URL for context-sensitive app help.

Until the help URLs are configured, users cannot rely on the app's former
Microsoft help links for app-specific guidance. See Microsoft's
[app.json property reference](https://learn.microsoft.com/en-us/dynamics365/business-central/dev-itpro/developer/devenv-json-files)
for the Marketplace requirements and context-sensitive help URL format.

## Migration From Legacy Seal Connector

Recommended migration order:

1. Keep existing Seal connector running for existing order flow.
2. Deploy this hybrid connector in a sandbox copy of production.
3. Configure one pilot Shopify shop and validate:
  - Product sync
  - Customer sync
   - Order import/posting
4. Compare outcomes with existing legacy pages/tables.
5. Cut over per shop after validation.

If specific legacy behaviors are required (for example custom status callbacks, custom item selection rules, or ship-to endpoint sync), implement those as extension points around the hybrid connector instead of replacing core connector logic.
