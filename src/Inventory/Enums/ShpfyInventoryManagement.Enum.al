// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

/// <summary>
/// Enum Shpfy Inventory Management (ID 98024).
/// </summary>
enum 98024 "Shpfy Inventory Management"
{
    Access = Internal;
    Caption = 'Shopify Inventory Management';
    Extensible = true;

    value(0; SHOPIFY)
    {
        Caption = 'Shopify';
    }
    value(1; NOT_MANAGED)
    {
        Caption = 'Not Managed';
    }
    value(2; FULFILLMENT_SERVICE)
    {
        Caption = 'Fulfillment Service';
    }

}
