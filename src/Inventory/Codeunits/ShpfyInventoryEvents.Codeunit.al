// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

using Microsoft.Inventory.Item;

/// <summary>
/// Codeunit Shpfy Inventory Events (ID 98096).
/// </summary>
codeunit 98096 "Shpfy Inventory Events"
{
    [IntegrationEvent(false, false)]
    /// <summary> 
    /// Raised After Calculation Stock.
    /// </summary>
    /// <param name="Item">Parameter of type Record Item.</param>
    /// <param name="ShopifyShop">Parameter of type Record "Shopify Shop".</param>
    /// <param name="LocationFilter">Parameter of type Text.</param>
    /// <param name="StockResult">Parameter of type Decimal.</param>
    internal procedure OnAfterCalculationStock(Item: Record Item; ShopifyShop: Record "Shpfy Shop"; LocationFilter: Text; var StockResult: Decimal)
    begin
    end;
}