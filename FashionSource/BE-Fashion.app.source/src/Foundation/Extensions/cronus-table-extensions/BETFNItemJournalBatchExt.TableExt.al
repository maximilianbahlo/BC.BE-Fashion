/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407861 "BET FN Item Journal Batch Ext" extends "Item Journal Batch"
{
    fields
    {
        field(5079200; "BET FN Stockout Warning"; Boolean)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#34747 Feature is not used in projects and therefore not longer maintained.';
            ObsoleteTag = '25.1';
            DataClassification = CustomerContent;
            Caption = 'Stockout Warning';
            InitValue = true;
            ToolTip = 'Specifies if the Stockout Warning is active.';
        }
        field(5232650; "BET FN Location Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location.Code where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the Location Code.';
            trigger OnValidate()
            var
                ItemJnlLineFuncs: Codeunit "BET FN Item Jnl Line Funcs";
            begin
                ItemJnlLineFuncs.ValidateLocationCode_FN(Rec);
            end;
        }
        field(5232651; "BET FN Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
            ToolTip = 'Specifies the Posting Date.';
        }
        field(5232652; "BET FN Inventory To Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory To Date';
            ToolTip = 'Specifies the "Inventory To Date".';
        }
        field(5232653; "BET FN Document No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            ToolTip = 'Specifies the Document No.';
        }
    }
}
