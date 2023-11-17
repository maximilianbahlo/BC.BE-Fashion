/// <summary>
/// 
/// Modules: [document-sending]
/// </summary>
page 5232690 "BET FN Type Of Send Documents"
{
    ApplicationArea = All;
    Caption = 'Types of Document Sending';
    PageType = List;
    SourceTable = "BET FN Type Of Send Document";
    UsageCategory = Lists;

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
                field(Type; Rec.Type)
                {
                    ToolTip = 'Specifies the Type.';
                }
                field("In Package"; Rec."In Package")
                {
                    ToolTip = 'Specifies if the document should be included in the package.';
                }
                field(Letter; Rec.Letter)
                {
                    ToolTip = 'Specifies if the document should be sent as a letter.';
                }
                field("E-Mail"; Rec."E-Mail")
                {
                    ToolTip = 'Specifies if the document should be sent as an Email.';
                }
                field(EDI; Rec.EDI)
                {
                    ToolTip = 'Specifies if the document should be sent as a EDI-Document.';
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

