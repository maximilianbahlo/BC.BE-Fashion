/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407888 "BET FN Regd Whse Actl Lt Ext" extends "Registered Whse. Activity List"
{
    layout
    {
        addafter("No. Series")
        {
            field("BET FN Process Type"; Rec."BET FN Process Type")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Process Type.';
            }
            field("BET FN Registering Date"; Rec."Registering Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Registering Date.';
                Visible = false;
            }
            field("BET FN Registering Time"; Rec."BET FN Registering Time")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Registering Time.';
                Visible = false;
            }
            field("BET FN Registering By User"; Rec."BET FN Registering By User")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the user that has registered the document.';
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
