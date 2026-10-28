// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

using Microsoft.Sales.Document;

/// <summary>
/// TableExtension Shpfy Sales Header (ID 98001) extends Record Sales Header.
/// </summary>
tableextension 98001 "Shpfy Sales Header" extends "Sales Header"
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

#if not CLEANSCHEMA28
        field(98002; "EE Shopify Risk Level"; Enum "Shpfy Risk Level")
        {
            Caption = 'Risk Level';
            FieldClass = FlowField;
            CalcFormula = lookup("Shpfy Order Header"."Risk Level" where("Shopify Order Id" = field("EE Shopify Order Id")));
            ObsoleteReason = 'This field is not imported.';
                            ObsoleteState = Removed;
                            ObsoleteTag = '28.0';
        }
#endif
        field(98003; "EE Shopify Refund Id"; BigInteger)
        {
            Caption = 'Shopify Refund Id';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }
}
