/// <summary>
/// [value-added-services]
/// Modules: 
/// </summary>
page 5594070 "BET FN Value Added Services"
{
    AccessByPermission = tabledata "BET FN Value Added Service" = r;
    Caption = 'Value Added Services';
    PageType = List;
    SourceTable = "BET FN Value Added Service";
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
                field(AppliesTo; Rec."Applies-To")
                {
                }
                field(Sequence; Rec.Sequence)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079207; Notes)
            {
            }
            systempart(Control5079208; Links)
            {
            }
        }
    }

    actions
    {
    }
}

