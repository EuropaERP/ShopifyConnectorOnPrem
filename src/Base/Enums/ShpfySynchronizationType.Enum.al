// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

/// <summary>
/// Enum Shopify Synchronization Type (ID 98003).
/// </summary>
enum 98003 "Shpfy Synchronization Type"
{
    Access = Internal;
    Caption = 'Shopify Synchronization Type';

    value(0; Undefined)
    {
        Caption = ' ';
    }
    value(1; Products)
    {
        Caption = 'Products';
    }
    value(2; Orders)
    {
        Caption = 'Orders';
    }
    value(3; Customers)
    {
        Caption = 'Customers';
    }
    value(4; Companies)
    {
        Caption = 'Companies';
    }
}
