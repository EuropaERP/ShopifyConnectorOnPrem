// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

/// <summary>
/// Page Shpfy Tags (ID 98004).
/// </summary>
page 98004 "Shpfy Tags"
{
    Caption = 'EE Shopify Tags';
    PageType = List;
    SourceTable = "Shpfy Tag";
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field(Tag; Rec.Tag)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the tags of a product that are used for filtering and search.';
                }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Evaluate(Rec."Parent Table No.", Rec.GetFilter("Parent Table No."));
        Evaluate(Rec."Parent Id", Rec.GetFilter("Parent Id"));
    end;
}