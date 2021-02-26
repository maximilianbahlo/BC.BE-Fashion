/// <summary>
/// [planning]
/// Modules: 
/// </summary>
page 5138649 "BET FN Planning Type"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Planning Type';
    PageType = List;
    SourceTable = "BET FN Planning Type";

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
                field("Write Planning Entries"; Rec."Write Planning Entries")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Write Planning Entries.';
                }
                field("Layout Template"; Rec."Layout Template")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Layout Template.';
                }
                field("Company Plan"; Rec."Company Plan")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Company Plan.';
                }
                field("Purchase Plan"; Rec."Purchase Plan")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Plan.';
                }
                field(Level1; Rec.Level1)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Level1.';
                }
                field(Level2; Rec.Level2)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Level2.';
                }
                field(Level3; Rec.Level3)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Level3.';
                }
                field(Level4; Rec.Level4)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Level4.';
                }
                field(Level5; Rec.Level5)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Level5.';
                }
                field(Level6; Rec.Level6)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Level6.';
                }
                field("Use Date Level"; Rec."Use Date Level")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Use Date Level.';
                }
                field("Starting Level"; Rec."Starting Level")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Starting Level.';
                }
                field("Auto Filter On Level Changing"; Rec."Auto Filter On Level Changing")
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

