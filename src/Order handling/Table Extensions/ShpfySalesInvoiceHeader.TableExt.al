// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

using Microsoft.Sales.History;

/// <summary>
/// TableExtension Shpfy Sales Invoice Header (ID 98002) extends Record Sales Invoice Header.
/// </summary>
tableextension 98002 "Shpfy Sales Invoice Header" extends "Sales Invoice Header"
{
    fields
    {
        field(98000; "EE Shopify Order Id"; BigInteger)
        {
            Caption = 'Shopify Order Id';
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

    keys
    {
        key(ShpfyKey; "EE Shopify Order Id")
        {
        }
    }
}

