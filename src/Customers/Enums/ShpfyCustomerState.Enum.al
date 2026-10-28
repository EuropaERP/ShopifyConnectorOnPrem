// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

/// <summary>
/// Enum Shpfy Customer State (ID 98007).
/// </summary>
enum 98007 "Shpfy Customer State"
{
    Caption = 'Shopify Customer State';
    Extensible = false;

    value(0; Disabled)
    {
        Caption = 'Disabled';
    }

    value(1; Invited)
    {
        Caption = 'Invited';
    }

    value(2; Enabled)
    {
        Caption = 'Enabled';
    }

    value(3; Declined)
    {
        Caption = 'Declined';
    }
}