// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

using Microsoft.Sales.Document;

codeunit 98154 "Shpfy Open SalesOrder" implements "Shpfy IOpenBCDocument"
{

    procedure OpenDocument(DocumentNo: Code[20])
    var
        SalesHeader: Record "Sales Header";
    begin
        if SalesHeader.Get(SalesHeader."Document Type"::Order, DocumentNo) then begin
            SalesHeader.SetRecFilter();
            Page.Run(Page::"Sales Order", SalesHeader);
        end;
    end;

}