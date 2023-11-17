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
                ToolTip = 'Specifies the Process Type.';
            }
            field("BET FN Created Date"; Rec."BET FN Created Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the creation date.';
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#15009 Pending removal - field will be replaced with System field';
                ObsoleteTag = '22.4';
            }
            field("BET FN Created Time"; Rec."BET FN Created Time")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Creation Time.';
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#15009 Pending removal - field will be replaced with System field';
                ObsoleteTag = '22.4';
            }
            field("BET FN Created By User"; Rec."BET FN Created By User")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the creating user.';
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
                ToolTip = 'Specifies the Transport Medium.';
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                ObsoleteTag = '21.1';
            }
            field("BET FN Transport Medium Desc"; Rec."BET FN Transport Medium Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Transport Medium Description.';
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                ObsoleteTag = '21.1';
            }
        }
    }
}
