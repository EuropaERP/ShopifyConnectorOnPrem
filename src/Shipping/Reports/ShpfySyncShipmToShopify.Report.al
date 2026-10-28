// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

using Microsoft.Sales.History;

/// <summary>
/// Report Shpfy Sync Shipm. to Shopify (ID 98009).
/// </summary>
report 98009 "Shpfy Sync Shipm. to Shopify"
{
    ApplicationArea = All;
    Caption = 'Sync Shipments To Shopify';
    ProcessingOnly = true;
    UsageCategory = Tasks;
    Permissions = tabledata "Sales Shipment Line" = r,
                  tabledata "Sales Shipment Header" = m;

    dataset
    {
        dataitem("Sales Shipment Header"; "Sales Shipment Header")
        {
            RequestFilterFields = "No.", "Sell-to Customer No.", "Posting Date";

            trigger OnPreDataItem();
            begin
                SetFilter("EE Shopify Order Id", '<>%1', 0);
                SetRange("EE Shopify Fulfillment Id", 0);
            end;

            trigger OnAfterGetRecord();
            var
                ShopifyOrderHeader: Record "Shpfy Order Header";
                ShipmentLine: Record "Sales Shipment Line";
                Shop: Record "Shpfy Shop";
                SkippedRecord: Codeunit "Shpfy Skipped Record";
            begin
                ShipmentLine.SetRange("Document No.", "No.");
                ShipmentLine.SetRange(Type, ShipmentLine.Type::"Item");
                ShipmentLine.SetFilter(Quantity, '>0');
                if ShipmentLine.IsEmpty() then begin
                    SkippedRecord.                    LogSkippedRecord("Sales Shipment Header"."EE Shopify Order Id", "Sales Shipment Header".RecordId, NoLinesApplicableLbl, Shop);
                                        "EE Shopify Fulfillment Id" := -2;
                    Modify();
                end else
                    if ShopifyOrderHeader.Get("Sales Shipment Header"."EE Shopify Order Id") then begin
                        Shop.Get(ShopifyOrderHeader."Shop Code");

                        // Get assigned fulfillment orders if not already retrieved for this shop
                        if not QueriedShopCodes.Contains(Shop.Code) then begin
                            FulfillmentOrdersAPI.GetAssignedFulfillmentOrders(Shop, AssignedFulfillmentOrderIds);
                            QueriedShopCodes.Add(Shop.Code);
                        end;

                        FulfillmentOrdersAPI.GetShopifyFulfillmentOrdersFromShopifyOrder(Shop, "Sales Shipment Header"."EE Shopify Order Id");
                        ExportShipments.CreateShopifyFulfillment("Sales Shipment Header", AssignedFulfillmentOrderIds);
                    end else
                        SkippedRecord.LogSkippedRecord("Sales Shipment Header"."EE Shopify Order Id", "Sales Shipment Header".RecordId, StrSubstNo(ShopifyOrderNotExistsLbl, "Sales Shipment Header"."EE Shopify Order Id"), Shop);
            end;
        }
    }

    var
        ExportShipments: Codeunit "Shpfy Export Shipments";
        FulfillmentOrdersAPI: Codeunit "Shpfy Fulfillment Orders API";
        AssignedFulfillmentOrderIds: Dictionary of [BigInteger, Code[20]];
        QueriedShopCodes: List of [Code[20]];
        NoLinesApplicableLbl: Label 'No lines applicable for fulfillment.';
        ShopifyOrderNotExistsLbl: Label 'Shopify order %1 does not exist.', Comment = '%1 = Shopify Order Id';
}