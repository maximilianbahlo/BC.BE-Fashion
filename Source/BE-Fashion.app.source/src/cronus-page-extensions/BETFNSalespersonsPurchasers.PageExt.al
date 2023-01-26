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
                    RunObject = Page "BET FN Calendar";
                }
                action("BET FN Employees To Do List")
                {
                    ApplicationArea = All;
                    Caption = 'Employees To-Do List';
                    Tooltip = 'Employees To-Do List';
                    Image = Task;
                    RunObject = Page "BET FN Employees To Do List";
                }
                action("BET FN Model Status Matrix")
                {
                    ApplicationArea = All;
                    Caption = 'Model Status Matrix';
                    Tooltip = 'Model Status Matrix';
                    Image = Status;
                    RunObject = Page "BET FN Model Status Matrix";
                }
            }
        }
        addlast(Category_Category4)
        {
            actionref("BET FN Calendar_Promoted"; "BET FN Calendar")
            {
            }
            actionref("BET FN Employees To Do List_Promoted"; "BET FN Employees To Do List")
            {
            }
            actionref("BET FN Model Status Matrix_Promoted"; "BET FN Model Status Matrix")
            {
            }
        }
    }
}
