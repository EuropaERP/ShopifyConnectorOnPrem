// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

/// <summary>
/// Page Shpfy Shops (ID 98002).
/// </summary>
page 98002 "Shpfy Shops"
{
    ApplicationArea = All;
    Caption = 'EE Shopify Shops';
    CardPageId = "Shpfy Shop Card";
    PageType = List;
    SourceTable = "Shpfy Shop";
    UsageCategory = Administration;
    AdditionalSearchTerms = 'Shopify Setup';
    Editable = false;
    DeleteAllowed = true;
    InsertAllowed = true;
    AboutTitle = 'About Shops';
    AboutText = 'Set up the shops on Shopify that you want to connect to the *current* company in Business Central. These settings affect how the shops synchronize to and from Shopify.';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a code to identify this Shopify Shop.';
                }
                field(ShopifyURL; Rec."Shopify URL")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the URL of the Shopify Shop.';
                }
                field(LanguageCode; Rec."Language Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the language of the Shopify Shop.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ProvideFeedback)
            {
                ApplicationArea = All;
                Caption = 'Provide Feedback';
                ToolTip = 'Provide feedback on Shopify Connector.';
                Image = Comment;

                trigger OnAction()
                var
                    ShopMgt: Codeunit "Shpfy Shop Mgt.";
                begin
                    ShopMgt.RequestFeedback();
                end;
            }
        }
        area(Promoted)
        {
            actionref(ProvideFeedback_Promoted; ProvideFeedback)
            {
            }
        }
    }

    trigger OnOpenPage()
    var
        ShopMgt: Codeunit "Shpfy Shop Mgt.";
    begin
        ShopMgt.SendBelgianLocalizationNotification();
        ShopMgt.SendNorthAmericaLocalizationNotification();
    end;
}