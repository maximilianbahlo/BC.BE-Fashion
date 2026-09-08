/// <summary>
/// [value-added-services]
/// Modules: 
/// </summary>
page 5594072 "BET FN Value Added Serv. Group"
{
    AccessByPermission = tabledata "BET FN Value Added Service" = r;
    Caption = 'Value Added Service Groups';
    PageType = List;
    SourceTable = "BET FN Value Added Serv. Group";
    UsageCategory = Administration;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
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

