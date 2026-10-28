// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

using Microsoft.Sales.Archive;

/// <summary>
/// TableExtension Shpfy Sales Line Archive (ID 98104) extends Record Sales Line Archive.
/// </summary>
tableextension 98104 "Shpfy Sales Line Archive" extends "Sales Line Archive"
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