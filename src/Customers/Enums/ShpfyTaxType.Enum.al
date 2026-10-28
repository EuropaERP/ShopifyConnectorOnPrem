// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

/// <summary>
/// Enum Shpfy Tax Type (ID 98010).
/// </summary>
enum 98010 "Shpfy Tax Type"
{
    Access = Internal;
    Caption = 'Shopify Tax Type';
    Extensible = true;

    value(0; None)
    {
        Caption = 'None';
    }
    value(1; Normal)
    {
        Caption = 'Normal';
    }
    value(2; Harmonized)
    {
        Caption = 'Harmonized';
    }

}
