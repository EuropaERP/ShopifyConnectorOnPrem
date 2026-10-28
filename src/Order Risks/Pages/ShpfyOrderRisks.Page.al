// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

/// <summary>
/// Page Shpfy Order Risks (ID 98023).
/// </summary>
page 98023 "Shpfy Order Risks"
{
    Caption = 'EE Shopify Order Risks';
    PageType = List;
    SourceTable = "Shpfy Order Risk";
    UsageCategory = None;
    Editable = false;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Provider"; Rec.Provider)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the provider of the Shopify Order Risk.';
                }
                field(Level; Rec.Level)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the level of the Shopify Order Risk.';
                }
                field("Message"; Rec.Message)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the message that''s displayed to the merchant to indicate the results of the fraud check.';
                }
                field(Sentiment; Rec.Sentiment)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the sentiment of the Shopify Order Risk.';
                }
            }
        }
    }

}
