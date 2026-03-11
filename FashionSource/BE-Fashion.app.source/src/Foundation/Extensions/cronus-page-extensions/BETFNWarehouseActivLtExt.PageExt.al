/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079226 "BET FN Warehouse Activ Lt Ext" extends "Warehouse Activity List"
{
    layout
    {
        addafter("Sorting Method")
        {
            field("BET FN Process Type"; Rec."BET FN Process Type")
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
