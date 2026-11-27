/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5079325 "BET FN Commission List"
{
    AccessByPermission = tabledata "BET FN Commission" = r;
    ObsoleteState = Pending;
    ObsoleteReason = '#36047. Pending removal - moved to separate app (will be removed in 31.0)';
    ObsoleteTag = '29.0';
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Commission List';
    PageType = List;
    SourceTable = "BET FN Commission";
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
                field(Type; Rec.Type)
                {
                }
                field(Description; Rec.Description)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079208; Links)
            {
                Visible = false;
            }
            systempart(Control5079205; Notes)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Commission)
            {
                Caption = 'Commission';
                action(Lines)
                {
                    Caption = 'Lines';
                    ToolTip = 'Lines';
                    Image = ViewDocumentLine;
                    RunObject = page "BET FN Commission Lines 2";
                    RunPageLink = "Commission Code" = field(Code);
                    RunPageMode = View;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Lines_Promoted; Lines)
                {
                }
            }
        }
    }
}

