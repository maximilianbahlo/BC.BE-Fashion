/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232677 "BET FN Ship To Address Ext" extends "Ship-to Address"
{
    // [customer-structure]
    // 

    fields
    {
        #region [customer-structure]
        field(5079200; "BET FN Distribution Center"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Distribution Center';
            ToolTip = 'Specifies the Distribution Center.';
            trigger OnValidate()
            var
                ShipToAddressFuncs_LC: Codeunit "BET FN Ship To Address Funcs";
            begin
                ShipToAddressFuncs_LC.UpdateDistributionCenter_FN(Rec);
            end;
        }
        field(5079201; "BET FN Src Shp To Addr Cust No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Ship-to-Addr. Cust. No.';
            TableRelation = "Ship-to Address"."Customer No.";
            ToolTip = 'Specifies the Source Ship-to-Address Customer No.';
        }
        field(5079202; "BET FN Source Ship To Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Ship-to Code';
            TableRelation = "Ship-to Address".Code where("Customer No." = field("Customer No."));
            ToolTip = 'Specifies the Source Ship-to Code.';
        }
        #endregion [customer-structure]
    }
}
