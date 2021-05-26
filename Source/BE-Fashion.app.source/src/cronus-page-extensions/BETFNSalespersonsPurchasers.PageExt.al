/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079201 "BET FN Salespersons Purchasers" extends "Salespersons/Purchasers"
{
    actions
    {
        addafter("&Salesperson")
        {
            group("BET FN PDM")
            {
                Caption = 'PDM';
                action("BET FN Calendar")
                {
                    ApplicationArea = All;
                    Caption = 'Calendar';
                    Tooltip = 'Calendar';
                    Image = Calendar;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "BET FN Calendar";
                }
                action("BET FN Employees To Do List")
                {
                    ApplicationArea = All;
                    Caption = 'Employees To-Do List';
                    Tooltip = 'Employees To-Do List';
                    Image = Task;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "BET FN Employees To Do List";
                }
                action("BET FN Model Status Matrix")
                {
                    ApplicationArea = All;
                    Caption = 'Model Status Matrix';
                    Tooltip = 'Model Status Matrix';
                    Image = Status;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "BET FN Model Status Matrix";
                }
            }
        }
    }
}
