// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

using Microsoft.Sales.Document;

/// <summary>
/// TableExtension Shpfy Sales Line (ID 98004) extends Record Sales Line.
/// </summary>
tableextension 98004 "Shpfy Sales Line" extends "Sales Line"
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
        field(98003; "EE Shopify Refund Id"; BigInteger)
        {
            Caption = 'Shopify Refund Id';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(98004; "EE Shopify Refund Line Id"; BigInteger)
        {
            Caption = 'Shopify Refund Line Id';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(98005; "EE Shopify Refund Shp Line Id"; BigInteger)
        {
            Caption = 'Shopify Refund Shipping Line Id';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }
}

