// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

codeunit 98175 "Shpfy Can Not Have Stock" implements "Shpfy IStock Available"
{
    procedure CanHaveStock(): Boolean
    begin
        exit(false);
    end;
}