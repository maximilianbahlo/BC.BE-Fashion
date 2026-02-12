
namespace BeTerna.PDM.ProcessChain.Template;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
page 5407651 "Process Chain Templ Cdr"
{
    ApplicationArea = All;
    Caption = 'Process Chain Template';
    PageType = Card;
    SourceTable = "Process Chain Templ Hdr";
    UsageCategory = None;
    Extensible = true;
    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Code"; Rec."Code")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Process Chain Type"; Rec."Process Chain Type")
                {
                }
            }

            part(Control1117300008; "Process Chain Templ Ln Sub")
            {
                SubPageLink = "Code" = field("Code");
                SubPageView = sorting("Code", "Line No.");
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }
}
