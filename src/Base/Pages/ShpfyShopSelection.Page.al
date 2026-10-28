// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

page 98042 "Shpfy Shop Selection"
{
    PageType = List;
    SourceTable = "Shpfy Shop";
    Editable = false;
    Caption = 'EE Select a Shopify shop';

    layout
    {
        area(Content)
        {
            repeater(Control)
            {
                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Shopify shop code.';
                    Editable = false;
                }
                field("Shopify URL"; Rec."Shopify URL")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the URL of the Shopify shop.';
                    Editable = false;
                }
            }
        }
    }
}