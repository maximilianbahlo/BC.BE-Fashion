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
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field("In Package"; Rec."In Package")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document should be included in the package.';
                }
                field(Letter; Rec.Letter)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document should be sent as a letter.';
                }
                field("E-Mail"; Rec."E-Mail")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document should be sent as an Email.';
                }
                field(EDI; Rec.EDI)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document should be sent as a EDI-Document.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079208; Links)
            {
                ApplicationArea = All;
                Visible = true;
            }
            systempart(Control5079207; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

