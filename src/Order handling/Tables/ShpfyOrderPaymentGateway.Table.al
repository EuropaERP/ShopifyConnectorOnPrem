// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace EuropaERP.Integration.Shopify;

/// <summary>
/// Table Shpfy Order Payment Gateway (ID 98020).
/// </summary>
table 98020 "Shpfy Order Payment Gateway"
{
    Access = Internal;
    Caption = 'Shopify Order Payment Gateway';
    DataClassification = SystemMetadata;
    fields
    {
        field(1; "Order Id"; BigInteger)
        {
            Caption = 'Order Id';
            DataClassification = SystemMetadata;
        }
        field(2; Name; Code[50])
        {
            Caption = 'Name';
            DataClassification = SystemMetadata;
        }
    }
    keys
    {
        key(PK; "Order Id", Name)
        {
            Clustered = true;
        }
    }

}
