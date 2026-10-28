// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

using Microsoft.Inventory.Item.Attribute;

pageextension 98027 "Shpfy Item Attributes" extends "Item Attributes"
{
    layout
    {
        addlast(Control1)
        {
            field("EE Shopify Incl. Product Sync"; Rec."EE Shopify Incl. Product Sync")
            {
                ApplicationArea = All;
                Visible = ShopifyEnabled;
            }
        }
    }

    var
        ShopifyEnabled: Boolean;

    trigger OnOpenPage()
    var
        ShopMgt: Codeunit "Shpfy Shop Mgt.";
    begin
        ShopifyEnabled := ShopMgt.IsEnabled();
    end;
}
