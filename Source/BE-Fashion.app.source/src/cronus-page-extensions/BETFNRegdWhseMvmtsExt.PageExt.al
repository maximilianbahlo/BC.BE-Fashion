/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407889 "BET FN Regd Whse Mvmts Ext" extends "Registered Whse. Movements"
{
    layout
    {
        addafter("No. Series")
        {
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
            field("BET FN Warehouse Status"; Rec."BET FN Warehouse Status")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Whse. Status.';
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                ObsoleteTag = '21.1';
                Editable = false;
            }
            field("BET FN Registering By User"; Rec."BET FN Registering By User")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the user that has registered the document.';
            }
        }

        addafter("Assignment Date")
        {
            field("BET FN No Of Whse Activ Rqsts"; Rec."BET FN No Of Whse Activ Rqsts")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the number of Whse. Activity Requests.';
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                ObsoleteTag = '21.1';
            }
        }
    }
}
