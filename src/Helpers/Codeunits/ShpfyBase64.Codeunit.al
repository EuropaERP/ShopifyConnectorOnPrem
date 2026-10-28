// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

using System.Utilities;

/// <summary>
/// Codeunit Shpfy Base64 (ID 98055).
/// </summary>
codeunit 98055 "Shpfy Base64"
{
    Access = Internal;

    internal procedure IsBase64String(Data: Text): Boolean
    var
        RegEx: Codeunit Regex;
    begin
        exit(RegEx.IsMatch(Data, '^([A-Za-z0-9+/]{4})*([A-Za-z0-9+/]{3}=|[A-Za-z0-9+/]{2}==)$'));
    end;
}