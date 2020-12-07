/// <summary>
/// [planning]
/// Modules: 
/// </summary>
page 5138649 "BET FN Planning Type"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Planning Type';
    PageType = List;
    SourceTable = "BET FN Planning Type";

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
                field("Write Planning Entries"; "Write Planning Entries")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Write Planning Entries.';
                }
                field("Layout Template"; "Layout Template")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Layout Template.';
                }
                field("Company Plan"; "Company Plan")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Company Plan.';
                }
                field("Purchase Plan"; "Purchase Plan")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Plan.';
                }
                field(Level1; Level1)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Level1.';
                }
                field(Level2; Level2)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Level2.';
                }
                field(Level3; Level3)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Level3.';
                }
                field(Level4; Level4)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Level4.';
                }
                field(Level5; Level5)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Level5.';
                }
                field(Level6; Level6)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Level6.';
                }
                field("Use Date Level"; "Use Date Level")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Use Date Level.';
                }
                field("Starting Level"; "Starting Level")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Starting Level.';
                }
                field("Auto Filter On Level Changing"; "Auto Filter On Level Changing")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Auto Filter On Level Changing.';
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        CurrPage.Editable(not CurrPage.LookupMode());
    end;
}

