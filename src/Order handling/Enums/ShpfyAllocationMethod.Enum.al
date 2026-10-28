// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

/// <summary>
/// Enum Shpfy Allocation Method (ID 98015).
/// </summary>
enum 98015 "Shpfy Allocation Method"
{
    Access = Internal;
    Caption = 'Shopify Allocation Method';

    value(0; across)
    {
        Caption = 'Across';
    }
    value(1; each)
    {
        Caption = 'Each';
    }
    value(2; one)
    {
        Caption = 'One';
    }
    value(99; Unknown)
    {
        Caption = 'Unknown';
    }
}
