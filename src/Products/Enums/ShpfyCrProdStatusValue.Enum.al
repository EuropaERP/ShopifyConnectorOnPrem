// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

/// <summary>
/// Enum Shpfy Create Product Status Value (ID 98029) implements Interface Shpfy ICreateProductStatusValue.
/// </summary>
enum 98029 "Shpfy Cr. Prod. Status Value" implements "Shpfy ICreateProductStatusValue"
{
    Caption = 'Shopify Create Product Status Value';
    Extensible = false;

    value(0; Active)
    {
        Caption = 'Active';
        Implementation = "Shpfy ICreateProductStatusValue" = "Shpfy CreateProdStatusActive";

    }
    value(1; Draft)
    {
        Caption = 'Draft';
        Implementation = "Shpfy ICreateProductStatusValue" = "Shpfy CreateProdStatusDraft";
    }
    value(2; Unlisted)
    {
        Caption = 'Unlisted';
        Implementation = "Shpfy ICreateProductStatusValue" = "Shpfy CreateProdStatusUnlisted";
    }
}
