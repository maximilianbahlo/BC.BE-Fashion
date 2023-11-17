/// <summary>
/// [value-added-services]
/// Modules: 
/// </summary>
page 5594072 "BET FN Value Added Serv. Group"
{
    // version FN,VAS

    // beterna FD 02.11.2021  - #16223 Value Added Services

    Caption = 'Value Added Service Groups';
    PageType = List;
    SourceTable = "BET FN Value Added Serv. Group";
    UsageCategory = Administration;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079201; Notes)
            {
            }
            systempart(Control5079200; Links)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(Services)
            {
                Caption = 'Services';
                ToolTip = 'Services.';
                Image = ServiceAgreement;
                RunObject = page "BET FN Value Added Serv.GrServ";
                RunPageLink = "VAS Group Code" = field(Code);
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Services_Promoted; Services)
                {
                }
            }
        }
    }
}

