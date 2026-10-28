// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

using Microsoft.Sales.History;

/// <summary>
/// TableExtension Shpfy Sales Invoice Line (ID 98003) extends Record Sales Invoice Line.
/// </summary>
tableextension 98003 "Shpfy Sales Invoice Line" extends "Sales Invoice Line"
{
    fields
    {
        field(98000; "EE Shopify Order Line Id"; BigInteger)
        {
            Caption = 'Shopify Order Line Id';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(98001; "EE Shopify Order No."; Code[50])
        {
            Caption = 'Shopify Order No.';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }
}

