// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

using Microsoft.Sales.History;

codeunit 98158 "Shpfy Open SalesShipment" implements "Shpfy IOpenBCDocument"
{

    procedure OpenDocument(DocumentNo: Code[20])
    var
        SalesShipmentHeader: Record "Sales Shipment Header";
    begin
        if SalesShipmentHeader.Get(DocumentNo) then begin
            SalesShipmentHeader.SetRecFilter();
            Page.Run(Page::"Posted Sales Shipment", SalesShipmentHeader);
        end;
    end;

}