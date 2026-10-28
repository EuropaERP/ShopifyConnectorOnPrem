// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

using Microsoft.Inventory.Item.Attribute;

pageextension 98028 "Shpfy Item Attribute Card" extends "Item Attribute"
{
    layout
    {
        addlast(content)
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
