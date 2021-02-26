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
            field("Whse. Replenishment from Zone"; Rec."BET FN Whse Rplnsht Frm Zn")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "Whse. Replenishment from Zone".';
            }
        }

        addafter("Assignment Date")
        {
            field("Process Type"; Rec."BET FN Process Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Process Type.';
            }
            field("Whse. Replenishment No."; Rec."BET FN Warehouse Rplnsht No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Whse. Replenishment No.';
            }
            field("Created Date"; Rec."BET FN Created Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the creation date.';
                Visible = false;
            }
            field("Created Time"; Rec."BET FN Created Time")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Creation Time.';
                Visible = false;
            }
            field("Created by user"; Rec."BET FN Created By User")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the creating user.';
                Visible = false;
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
                Editable = false;
            }
            field("No. of Whse. Activity Requests"; Rec."BET FN No Of Whse Activ Rqsts")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of Whse. Activity Requests.';
            }
            field("Qty. of Whse. Activity Req."; Rec."BET FN Qty Of Whse Activ Rqsts")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "Qty. of Whse. Activity Req.".';
            }
        }
    }
}
