// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

using Microsoft.Foundation.Shipping;

/// <summary>
/// TableExtension Shpfy Shipping Agent (ID 98005) extends Record Shipping Agent.
/// </summary>
tableextension 98005 "Shpfy Shipping Agent" extends "Shipping Agent"
{
    fields
    {
        field(98000; "EE Shopify Tracking Company"; Enum "Shpfy Tracking Companies")
        {
            Caption = 'Shopify Tracking Company';
            DataClassification = CustomerContent;
        }
    }
}