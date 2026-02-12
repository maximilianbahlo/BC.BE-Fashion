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
#pragma warning disable AW0014
                Visible = false;
#pragma warning restore AW0014
                ObsoleteState = Pending;
                ObsoleteReason = '#37157 Pending - Moved to Process Chain Update';
                ObsoleteTag = '26.0';
                action("BET FN Calendar")
                {
                    ApplicationArea = All;
                    Caption = 'Calendar';
                    ToolTip = 'Calendar';
                    Image = Calendar;
                    RunObject = page "BET FN Calendar";
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37157 Pending - Moved to Process Chain Update';
                    ObsoleteTag = '26.0';

                }
                action("BET FN Employees To Do List")
                {
                    ApplicationArea = All;
                    Caption = 'Employees To-Do List';
                    ToolTip = 'Employees To-Do List';
                    Image = Task;
                    RunObject = page "BET FN Employees To Do List";
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37157 Pending - Moved to Process Chain Update';
                    ObsoleteTag = '26.0';

                }
                action("BET FN Model Status Matrix")
                {
                    ApplicationArea = All;
                    Caption = 'Model Status Matrix';
                    ToolTip = 'Model Status Matrix';
                    Image = Status;
                    RunObject = page "BET FN Model Status Matrix";
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37157 Pending - Moved to Process Chain Update';
                    ObsoleteTag = '26.0';
                }
            }
        }
        addlast(Category_Category4)
        {
#pragma warning disable AL0432
            actionref("BET FN Calendar_Promoted"; "BET FN Calendar")
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#37157 Pending - Moved to Process Chain Update';
                ObsoleteTag = '26.0';

            }
            actionref("BET FN Employees To Do List_Promoted"; "BET FN Employees To Do List")
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#37157 Pending - Moved to Process Chain Update';
                ObsoleteTag = '26.0';

            }
            actionref("BET FN Model Status Matrix_Promoted"; "BET FN Model Status Matrix")
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#37157 Pending - Moved to Process Chain Update';
                ObsoleteTag = '26.0';

            }
#pragma warning restore AL0432
        }
    }
}
