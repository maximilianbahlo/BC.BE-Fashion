namespace BeTerna.PDM.ProcessChain.Task;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
page 5407646 "Process Chain Tasks"
{
    AccessByPermission = tabledata "Process Chain Task" = r;
    ApplicationArea = All;
    Caption = 'Process Chain Tasks';
    PageType = List;
    SourceTable = "Process Chain Task";
    UsageCategory = Administration;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Description 2"; Rec."Description 2")
                {
                    Visible = false;
                }
                field(Responsibility; Rec.Responsibility)
                {
                }
                field(Team; Rec.Team)
                {
                }

                field("Duration"; Rec.Duration)
                {
                }
                field("Update Due Date Direction"; Rec."Update Due Date Direction")
                {
                }
                field("Receiver Type"; Rec."Receiver Type")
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

    actions
    {
    }
}

