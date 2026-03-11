/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079231 "BET FN Warehouse Movements Ext" extends "Warehouse Movements"
{
    layout
    {
        addafter("Location Code")
        {
            field("BET FN Whse Rplnsht Frm Zn"; Rec."BET FN Whse Rplnsht Frm Zn")
            {
                ApplicationArea = All;
            }
        }

        addafter("Assignment Date")
        {
            field("BET FN Process Type"; Rec."BET FN Process Type")
            {
                ApplicationArea = All;
            }
            field("BET FN Warehouse Rplnsht No"; Rec."BET FN Warehouse Rplnsht No")
            {
                ApplicationArea = All;
            }
            field("BET FN System Created At"; Rec.SystemCreatedAt)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Created at date and time.';
                Importance = Additional;
                Visible = false;
            }
            field("BET FN System Created By User"; FNHelperFuncs.GetUserNameFromSecurityId(Rec.SystemCreatedBy))
            {
                ApplicationArea = All;
                Caption = 'Created by User';
                ToolTip = 'Specifies the Created by user.';
                Importance = Additional;
                Visible = false;
            }
        }
    }

    var
        FNHelperFuncs: Codeunit "BET FN Helpers General";
}
