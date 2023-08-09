/// <summary>
/// [planning]
/// Modules: 
/// </summary>
page 5138648 "BET FN Financial Year"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Financial Year';
    PageType = List;
    SourceTable = "BET FN Financial Year";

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
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Start Date.';
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the End Date.';
                }
                field("Reference Period"; Rec."Reference Period")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reference Period.';
                }
            }
        }
    }

    actions
    {
    }
}

