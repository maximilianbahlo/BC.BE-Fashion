/// <summary>
/// 
/// Modules: [document-sending]
/// </summary>
page 5232690 "BET FN Type Of Send Documents"
{
    AccessByPermission = tabledata "BET FN Type Of Send Document" = r;
    ApplicationArea = All;
    Caption = 'Types of Document Sending';
    PageType = List;
    SourceTable = "BET FN Type Of Send Document";
    UsageCategory = Lists;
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
                field(Type; Rec.Type)
                {
                }
                field("In Package"; Rec."In Package")
                {
                }
                field(Letter; Rec.Letter)
                {
                }
                field("E-Mail"; Rec."E-Mail")
                {
                }
                field(EDI; Rec.EDI)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079208; Links)
            {
                Visible = true;
            }
            systempart(Control5079207; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

