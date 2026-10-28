// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

/// <summary>
/// Page Shpfy Transaction Gateways (ID 98033).
/// </summary>
page 98033 "Shpfy Transaction Gateways"
{

    Caption = 'EE Shopify Transaction Gateways';
    PageType = List;
    SourceTable = "Shpfy Transaction Gateway";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the gateway the transaction was issued through.';
                }
            }
        }
    }

}
