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
                Tooltip = 'Specifies the "Whse. Replenishment from Zone".';
            }
        }

        addafter("Assignment Date")
        {
            field("BET FN Process Type"; Rec."BET FN Process Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Process Type.';
            }
            field("BET FN Warehouse Rplnsht No"; Rec."BET FN Warehouse Rplnsht No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Whse. Replenishment No.';
            }
            field("BET FN Created Date"; Rec."BET FN Created Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the creation date.';
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#15009 Pending removal - field will be replaced with System field';
                ObsoleteTag = '22.4';
            }
            field("BET FN Created Time"; Rec."BET FN Created Time")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Creation Time.';
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#15009 Pending removal - field will be replaced with System field';
                ObsoleteTag = '22.4';
            }
            field("BET FN Created By User"; Rec."BET FN Created By User")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the creating user.';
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
            field("BET FN Transport Medium"; Rec."BET FN Transport Medium")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transport Medium.';
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                ObsoleteTag = '21.1';
            }
            field("BET FN Transport Medium Desc"; Rec."BET FN Transport Medium Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transport Medium Description.';
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                ObsoleteTag = '21.1';
            }
            field("BET FN Warehouse Status"; Rec."BET FN Warehouse Status")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Whse. Status.';
                Editable = false;
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                ObsoleteTag = '21.1';
            }
            field("BET FN No Of Whse Activ Rqsts"; Rec."BET FN No Of Whse Activ Rqsts")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of Whse. Activity Requests.';
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                ObsoleteTag = '21.1';
            }
            field("BET FN Qty Of Whse Activ Rqsts"; Rec."BET FN Qty Of Whse Activ Rqsts")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "Qty. of Whse. Activity Req.".';
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                ObsoleteTag = '21.1';
            }
        }
    }
}
