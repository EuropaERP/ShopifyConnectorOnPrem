// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

using Microsoft.Sales.Document;
using Microsoft.Utilities;

codeunit 98308 "Shpfy Copy Sales Document"
{
    Access = Internal;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", 'OnAfterCopySalesHeaderArchive', '', false, false)]
    local procedure OnAfterCopySalesHeaderArchive(var ToSalesHeader: Record "Sales Header")
    begin
        if (ToSalesHeader."EE Shopify Order Id" = 0) and (ToSalesHeader."EE Shopify Order No." = '') then
            exit;

        Clear(ToSalesHeader."EE Shopify Order Id");
        Clear(ToSalesHeader."EE Shopify Order No.");
        ToSalesHeader.Modify();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", 'OnAfterCopySalesDocSalesLineArchive', '', false, false)]
    local procedure OnAfterCopySalesDocSalesLineArchive(ToSalesLine: Record "Sales Line")
    begin
        if (ToSalesLine."EE Shopify Order Line Id" = 0) and (ToSalesLine."EE Shopify Order No." = '') then
            exit;

        Clear(ToSalesLine."EE Shopify Order Line Id");
        Clear(ToSalesLine."EE Shopify Order No.");
        ToSalesLine.Modify();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", 'OnAfterCopySalesDocument', '', false, false)]
    local procedure LinkExchangeInvoiceToShopifyOrder(FromDocumentType: Option; FromDocumentNo: Code[20]; var ToSalesHeader: Record "Sales Header"; FromDocOccurenceNo: Integer; FromDocVersionNo: Integer; IncludeHeader: Boolean; RecalculateLines: Boolean; MoveNegLines: Boolean)
    var
        DocumentLinkMgt: Codeunit "Shpfy Document Link Mgt.";
        DocumentConvert: Codeunit "Shpfy BC Document Type Convert";
    begin
        if not MoveNegLines then
            exit;
        if (ToSalesHeader."EE Shopify Order Id" = 0) or (ToSalesHeader."EE Shopify Refund Id" = 0) then
            exit;

        DocumentLinkMgt.CreateNewDocumentLink("Shpfy Shop Document Type"::"Shopify Shop Order", ToSalesHeader."EE Shopify Order Id", DocumentConvert.Convert(ToSalesHeader."Document Type"), ToSalesHeader."No.");
    end;
}