// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

using Microsoft.Sales.History;

/// <summary>
/// TableExtensionShpfy Sales Shipment Header (ID 98006) extends Record Sales Shipment Header.
/// </summary>
tableextension 98006 "Shpfy Sales Shipment Header" extends "Sales Shipment Header"
{
    fields
    {
        field(98000; "EE Shopify Order Id"; BigInteger)
        {
            Caption = 'Shopify Order Id';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(98002; "EE Shopify Order No."; Code[50])
        {
            Caption = 'Shopify Order No.';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(98003; "EE Shopify Fulfillment Id"; BigInteger)
        {
            Caption = 'Shopify Fulfillment Id';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }
}

