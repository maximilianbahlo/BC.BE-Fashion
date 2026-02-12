namespace BeTerna.PDM.ProcessChain.Activitie;
using BeTerna.PDM.ProcessChain.Document;
page 5407818 "Process Chain Activitie"
{
    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "Process Chain Cue";
    Extensible = true;
    ApplicationArea = All;
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            group("User Settings")
            {
                Caption = 'User Settings';
                field("PC Responsibility Filter"; Rec.GetFilter("PC Responsibility Filter"))
                {
                    Caption = 'Process Chain - Responsibility Filter';
                    ToolTip = 'Process Chain - Responsibility Filter';
                }
                field("PC Responsibility Team Filter"; Rec.GetFilter("PC Responsibility Team Filter"))
                {
                    Caption = 'Process Chain - Team Filter';
                    ToolTip = 'Process Chain - Team Filter';
                }
                field("PC Overdue Date Filter"; Rec.GetFilter("PC Overdue Date Filter"))
                {
                    Caption = 'Process Chain - Overdue Date Filter';
                    ToolTip = 'Process Chain - Overdue Date Filter';
                }
            }

            cuegroup("Process Chain Item")
            {
                Caption = 'Process Chain Item';
                field("Item - All open PC Tasks"; Rec."Item - All open PC Tasks")
                {
                    DrillDownPageId = "Process Chain Ln List";
                    LookupPageId = "Process Chain Ln List";
                }
                field("Item - My open PC Tasks"; Rec."Item - My open PC Tasks")
                {
                    DrillDownPageId = "Process Chain Ln List";
                    LookupPageId = "Process Chain Ln List";
                }
                field("Item - My Team open PC Tasks"; Rec."Item - My Team open PC Tasks")
                {
                    DrillDownPageId = "Process Chain Ln List";
                    LookupPageId = "Process Chain Ln List";
                }
                field("Item - All overdue PC Tasks"; Rec."Item - All overdue PC Tasks")
                {
                    DrillDownPageId = "Process Chain Ln List";
                    LookupPageId = "Process Chain Ln List";
                }
            }
            cuegroup("Process Chain Purchase Order")
            {
                Caption = 'Process Chain Purchase Order';
                field("Pu Ord - All open PC Tasks"; Rec."Pu Ord - All open PC Tasks")
                {
                    DrillDownPageId = "Process Chain Ln List";
                    LookupPageId = "Process Chain Ln List";
                }
                field("Pur Ord - My open PC Tasks"; Rec."Pu Ord - My open PC Tasks")
                {
                    DrillDownPageId = "Process Chain Ln List";
                    LookupPageId = "Process Chain Ln List";
                }
                field("Pu Ord - My Team open PC Tasks"; Rec."Pu Ord - My Team open PC Tasks")
                {
                    DrillDownPageId = "Process Chain Ln List";
                    LookupPageId = "Process Chain Ln List";
                }
                field("Pu Ord - All ovrd PC Tasks"; Rec."Pu Ord - All ovrd PC Tasks")
                {
                    DrillDownPageId = "Process Chain Ln List";
                    LookupPageId = "Process Chain Ln List";
                }
            }

        }
    }
    trigger OnOpenPage()
    var
        ProcessChainCueMgt: Codeunit "Process Chain Cue Mgt";
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;

        ProcessChainCueMgt.SetProcessChainFilterOnPDMCue(Rec);
    end;
}

