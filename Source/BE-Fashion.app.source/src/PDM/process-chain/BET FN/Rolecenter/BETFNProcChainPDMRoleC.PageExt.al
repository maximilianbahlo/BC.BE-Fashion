/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
pageextension 5079284 "BET FN Proc. Chain PDM Role C." extends "BET FN PDM Role Center"
{
    layout
    {
        addafter(Control5079210)
        {
            part("BET FN Process Chain Activitie"; "Process Chain Activitie")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        // PDM Setup
        addafter("Sample Types")
        {
            group("BET FN Process Chain Setup")
            {
                Caption = 'Process Chain';
                ToolTip = 'Process Chain';

                action("BET FN Responsibilities")
                {
                    ApplicationArea = All;
                    Caption = 'Responsibilities';
                    ToolTip = 'Process Chain Responsibilities';
                    Image = Setup;
                    RunObject = page "Salespersons/Purchasers";
                    RunPageView = where("BET FN Process Chain Person" = const(true));
                }
                action("BET FN Process Chain Teams")
                {
                    ApplicationArea = All;
                    Caption = 'Teams';
                    ToolTip = 'Process Chain Teams';
                    Image = Setup;
                    RunObject = page "Process Chain Teams";
                }
                action("BET FN Process Chain Tasks")
                {
                    ApplicationArea = All;
                    Caption = 'Tasks';
                    RunObject = page "Process Chain Tasks";
                    ToolTip = 'Property Text';
                }
                action("BET FN Process Chain Templates")
                {
                    ApplicationArea = All;
                    Caption = 'Templates';
                    ToolTip = 'Process Chain Templates';
                    Image = Setup;
                    RunObject = page "Process Chain Templ Hdr";
                }
            }
        }


        // PDM Modells / Processing
        addafter("Routing List")
        {
            group("BET FN Process Chain")
            {
                Caption = 'Process Chain';
                ToolTip = 'Process Chain';
                action("BET FN Prcess Chain Task Matrix")
                {
                    ApplicationArea = All;
                    Caption = 'Tasks by Responsible Person';
                    ToolTip = 'Process Chain Tasks by Responsible Person';
                    RunObject = page "Proc Chain Tsks by SlsPr Crd";
                    Image = Task;
                }
                action("BET FN Prcess Chain Task by Date")
                {
                    ApplicationArea = All;
                    Caption = 'Tasks by Date';
                    ToolTip = 'Process Chain Tasks by Date';
                    RunObject = page "Process Chain Cal Task Card";
                    Image = DueDate;
                }
                action("BET FN Prcess Chain Task by Item")
                {
                    ApplicationArea = All;
                    Caption = 'Tasks by Item';
                    ToolTip = 'Process Chain Tasks by Item';
                    RunObject = page "Proc Chain Tasks by Item Crd";
                    Image = DueDate;
                }
            }
        }
    }
}
