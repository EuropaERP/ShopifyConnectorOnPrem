// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

using Microsoft.Sales.Archive;

/// <summary>
/// TableExtension Shpfy Sales Header Archive (ID 98103) extends Record Sales Header Archive.
/// </summary>
tableextension 98103 "Shpfy Sales Header Archive" extends "Sales Header Archive"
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
}