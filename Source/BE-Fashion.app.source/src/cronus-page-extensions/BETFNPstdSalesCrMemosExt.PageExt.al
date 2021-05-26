/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407813 "BET FN Pstd Sales Cr Memos Ext" extends "Posted Sales Credit Memos"
{
    layout
    {
        addafter("Applies-to Doc. Type")
        {
            field("BET FN External Document No."; Rec."External Document No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the External Document No.';
            }
            field("BET FN Shipment Method Code"; Rec."Shipment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Code.';
            }
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
            }
            field("BET FN Payment Method Code"; Rec."Payment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Code.';
            }
            field("BET FN Payment Method Desc"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Description.';
            }
            field("BET FN Payment Terms Code"; Rec."Payment Terms Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Code.';
            }
            field("BET FN Payment Terms Desc"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Description.';
            }
        }
    }
}
