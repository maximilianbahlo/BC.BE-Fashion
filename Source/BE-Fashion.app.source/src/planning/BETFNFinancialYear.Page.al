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
                field("Start Date"; Rec."Start Date")
                {
                    ToolTip = 'Specifies the Start Date.';
                }
                field("End Date"; Rec."End Date")
                {
                    ToolTip = 'Specifies the End Date.';
                }
                field("Reference Period"; Rec."Reference Period")
                {
                    ToolTip = 'Specifies the Reference Period.';
                }
            }
        }
    }

    actions
    {
    }
}

