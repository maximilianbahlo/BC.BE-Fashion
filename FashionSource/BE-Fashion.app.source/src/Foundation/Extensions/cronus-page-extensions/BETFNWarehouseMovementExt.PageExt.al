/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079230 "BET FN Warehouse Movement Ext" extends "Warehouse Movement"
{
    layout
    {
        addafter("No.")
        {
            field("BET FN Location Code"; Rec."Location Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Location Code.';
                Editable = EditWhseMovRequests_G;
            }
        }

        modify("Breakbulk Filter")
        {
            Visible = false;
        }

        addafter("Sorting Method")
        {
            field("BET FN Process Type"; Rec."BET FN Process Type")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Warehouse Rplnsht No"; Rec."BET FN Warehouse Rplnsht No")
            {
                ApplicationArea = All;
                Editable = false;
            }
            group("BET FN User")
            {
                Caption = 'User';
            }
            field("BET FN System Created At"; Rec.SystemCreatedAt)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Created at date and time.';
                Importance = Additional;
            }
            field("BET FN System Created By User"; FNHelperFuncs.GetUserNameFromSecurityId(Rec.SystemCreatedBy))
            {
                ApplicationArea = All;
                Caption = 'Created by User';
                ToolTip = 'Specifies the Created by user.';
                Importance = Additional;
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        ShowWhseMovRequests_G := (Rec.Type = Rec.Type::Movement) and (Rec."BET FN Process Type" = Rec."BET FN Process Type"::"Whse. Replenishment");
        EditWhseMovRequests_G := ShowWhseMovRequests_G and (Rec."BET FN Warehouse Rplnsht No" = '');
        CurrPage.Update(false);
    end;

    var
        FNHelperFuncs: Codeunit "BET FN Helpers General";
        EditWhseMovRequests_G: Boolean;
        ShowWhseMovRequests_G: Boolean;
}
