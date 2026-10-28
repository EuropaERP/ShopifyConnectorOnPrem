// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

using Microsoft.Sales.History;

pageextension 98023 "Shpfy Sales Shipment Update" extends "Posted Sales Shipment - Update"
{
    layout
    {
        addlast(content)
        {
            group(Shopify)
            {
                Visible = ShopifyTabVisible;
                field("EE Shopify Fulfillment Id"; Rec."EE Shopify Fulfillment Id")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Shopify Fulfillment Id';
                                    Editable = (Rec."EE Shopify Fulfillment Id" = 0) or (Rec."EE Shopify Fulfillment Id" = -1) or (Rec."EE Shopify Fulfillment Id" = -2);
                    ToolTip = 'Specifies the Shopify Fulfillment ID. Helps track the status of shipments within Shopify, with 0 indicating readiness to synchronize, -1 indicating an error, and -2 indicating that the shipment is skipped.';

                    trigger OnValidate()
                    begin
                        if not (Rec."EE Shopify Fulfillment Id" in [0, -1, -2]) then
                            Error(ValueNotAllowedErr);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        ShopifyTabVisible := Rec."EE Shopify Order Id" <> 0;
    end;

    var
        ShopifyTabVisible: Boolean;
        ValueNotAllowedErr: Label 'Allowed values are 0, -1 or -2. 0 indicates readiness to synchronize, -1 indicates an error, and -2 indicates that the shipment is skipped.';
}