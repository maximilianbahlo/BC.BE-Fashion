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
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Description.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079200; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action(Services)
            {
                Caption = 'Services';
                ToolTip = 'Services.';
                Image = ServiceAgreement;
                RunObject = Page "BET FN Value Added Serv.GrServ";
                RunPageLink = "VAS Group Code" = field(Code);
                ApplicationArea = All;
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

