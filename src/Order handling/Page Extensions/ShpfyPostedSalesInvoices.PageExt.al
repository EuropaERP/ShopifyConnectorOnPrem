// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

using Microsoft.Sales.History;

/// <summary>
/// PageExtension Shpfy Posted Sales Invoices (ID 98007) extends Record Posted Sales Invoices.
/// </summary>
pageextension 98007 "Shpfy Posted Sales Invoices" extends "Posted Sales Invoices"
{
    layout
    {
        addafter("Order No.")
        {
            field(ShpfyOrderNo; Rec."EE Shopify Order No.")
            {
                ApplicationArea = All;
                DrillDown = true;
                ToolTip = 'Specifies the order number from Shopify';
                Visible = false;

                trigger OnDrillDown()
                var
                    ShopifyOrderMgt: Codeunit "Shpfy Order Mgt.";
                    VariantRec: Variant;
                begin
                    VariantRec := Rec;
                    ShopifyOrderMgt.ShowShopifyOrder(VariantRec);
                end;
            }
        }
    }

    views
    {
        addlast
        {
            view(FromShopify)
            {
                Caption = 'From Shopify';
                Filters = where("EE Shopify Order Id" = filter(<> 0));
            }
        }
    }
}