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
            field("BET FN Created Date"; Rec."BET FN Created Date")
            {
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#15009 Pending removal - field will be replaced with System field';
                ObsoleteTag = '22.4';
            }
            field("BET FN Created Time"; Rec."BET FN Created Time")
            {
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#15009 Pending removal - field will be replaced with System field';
                ObsoleteTag = '22.4';
            }
            field("BET FN Created By User"; Rec."BET FN Created By User")
            {
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#15009 Pending removal - field will be replaced with System field';
                ObsoleteTag = '22.4';
            }
            field("BET FN System Created At"; Rec.SystemCreatedAt)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Created at date and time.';
                Importance = Additional;
                Visible = false;
            }
            field("BET FN System Created By User"; Rec.SystemCreatedBy)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Created by user.';
                Importance = Additional;
                Visible = false;
            }
        }
    }
}
