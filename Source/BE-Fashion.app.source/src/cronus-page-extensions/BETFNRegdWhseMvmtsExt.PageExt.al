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
            field("Registering by User"; Rec."BET FN Registering By User")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the user that has registered the document.';
            }
        }

        addafter("Assignment Date")
        {
            field("No. of Whse. Activity Requests"; Rec."BET FN No Of Whse Activ Rqsts")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of Whse. Activity Requests.';
            }
        }
    }
}
