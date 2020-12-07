/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5232690 "BET FN Type Of Send Documents"
{
    ApplicationArea = All;
    Caption = 'Type of Send Doucments';
    PageType = List;
    SourceTable = "BET FN Type Of Send Document";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Type; Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field("In Package"; "In Package")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document should be included in the package.';
                }
                field(Letter; Letter)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document should be sent as a letter.';
                }
                field("E-Mail"; "E-Mail")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document should be sent as an E-Mail.';
                }
                field(EDI; EDI)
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

