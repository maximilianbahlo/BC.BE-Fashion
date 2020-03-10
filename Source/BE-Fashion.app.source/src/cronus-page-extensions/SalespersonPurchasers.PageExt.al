pageextension 5079201 "Salespersons/Purchasers" extends "Salespersons/Purchasers"
{
    actions
    {
        addafter("&Salesperson")
        {
            group(PDM)
            {
                Caption = 'PDM';
                action(Calendar)
                {
                    Caption = 'Calendar';
                    Image = Calendar;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page Calender;
                }
                action("Employees To-Do List")
                {
                    Caption = 'Employees To-Do List';
                    Image = Task;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "Employees To Do List";
                }
                action("Model Status Matrix")
                {
                    Caption = 'Model Status Matrix';
                    Image = Status;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "Model Status Matrix";
                }
            }
        }
    }
}
