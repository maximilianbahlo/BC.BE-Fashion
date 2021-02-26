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
            field("Location Code"; Rec."Location Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Location Code.';
                Editable = EditWhseMovRequests_G;
            }
        }

        modify("Breakbulk Filter")
        {
            Visible = false;
        }

        addafter("Sorting Method")
        {
            field("Process Type"; Rec."BET FN Process Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Process Type.';
                Editable = false;
            }
            field("Whse. Replenishment No."; Rec."BET FN Warehouse Rplnsht No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Whse. Replenishment No.';
                Editable = false;
            }
            field("Transport Medium"; Rec."BET FN Transport Medium")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transport Medium.';
            }
            field("Transport Medium Description"; Rec."BET FN Transport Medium Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transport Medium Description.';
            }
            field("Whse. Status"; Rec."BET FN Warehouse Status")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Whse. Status.';
            }
            group(User)
            {
                Caption = 'User';
            }
            field("Created Date"; Rec."BET FN Created Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the creation date.';
                Importance = Additional;
            }
            field("Created Time"; Rec."BET FN Created Time")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Creation Time.';
                Importance = Additional;
            }
            field("Created by user"; Rec."BET FN Created By User")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the creating user.';
                Importance = Additional;
            }
        }
    }

    actions
    {
        modify(List)
        {
            ShortCutKey = 'Shift+Ctrl+L';
        }
    }

    trigger OnAfterGetRecord()
    begin
        ShowWhseMovRequests_G := (Rec.Type = Rec.Type::Movement) and (Rec."BET FN Process Type" = Rec."BET FN Process Type"::"Whse. Replenishment");
        EditWhseMovRequests_G := ShowWhseMovRequests_G and (Rec."BET FN Warehouse Rplnsht No" = '');
        ShowWhsePickRequests_G := (Rec.Type = Rec.Type::Movement) and (Rec."BET FN Process Type" = Rec."BET FN Process Type"::Pick);
        CurrPage.Update(false);
    end;

    var
        ShowWhseMovRequests_G: Boolean;
        EditWhseMovRequests_G: Boolean;
        ShowWhsePickRequests_G: Boolean;
}
