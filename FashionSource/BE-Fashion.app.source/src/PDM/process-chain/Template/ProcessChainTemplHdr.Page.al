namespace BeTerna.PDM.ProcessChain.Template;
using BeTerna.PDM.ProcessChain.Document;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
page 5407648 "Process Chain Templ Hdr"
{
    AccessByPermission = tabledata "Process Chain Hdr" = R;
    ApplicationArea = All;
    Caption = 'Process Chain Templates';
    PageType = List;
    SourceTable = "Process Chain Templ Hdr";
    UsageCategory = Lists;
    Editable = false;
    CardPageId = "Process Chain Templ Cdr";
    Extensible = true;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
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

