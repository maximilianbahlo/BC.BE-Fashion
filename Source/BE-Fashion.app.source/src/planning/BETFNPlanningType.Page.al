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
                field("Write Planning Entries"; Rec."Write Planning Entries")
                {
                    ToolTip = 'Specifies the Write Planning Entries.';
                }
                field("Layout Template"; Rec."Layout Template")
                {
                    ToolTip = 'Specifies the Layout Template.';
                }
#pragma warning disable AL0432
                field("Company Plan"; Rec."Company Plan")
                {
                    ToolTip = 'Specifies the Company Plan.';
                    Visible = false;
                    Editable = false;
                }
                field("Purchase Plan"; Rec."Purchase Plan")
                {
                    ToolTip = 'Specifies the Purchase Plan.';
                    Visible = false;
                    Editable = false;
                }
#pragma warning restore AL0432
                field(Level1; Rec.Level1)
                {
                    ToolTip = 'Specifies the Level1.';
                }
                field(Level2; Rec.Level2)
                {
                    ToolTip = 'Specifies the Level2.';
                }
                field(Level3; Rec.Level3)
                {
                    ToolTip = 'Specifies the Level3.';
                }
                field(Level4; Rec.Level4)
                {
                    ToolTip = 'Specifies the Level4.';
                }
                field(Level5; Rec.Level5)
                {
                    ToolTip = 'Specifies the Level5.';
                }
                field(Level6; Rec.Level6)
                {
                    ToolTip = 'Specifies the Level6.';
                }
                field("Use Date Level"; Rec."Use Date Level")
                {
                    ToolTip = 'Specifies the Use Date Level.';
                }
                field("Starting Level"; Rec."Starting Level")
                {
                    ToolTip = 'Specifies the Starting Level.';
                }
                field("Auto Filter On Level Changing"; Rec."Auto Filter On Level Changing")
                {
                    ToolTip = 'Specifies the Auto Filter On Level Changing.';
                }
                field("Dim. Assign. per Purchaser"; Rec."Dim. Assign. per Purchaser")
                {
                    ToolTip = 'Specifies the Dim. Assign. per Purchaser.';
                }
                field("Check Dim. Assign. Table"; Rec."Check Dim. Assign. Table")
                {
                    ToolTip = 'Specifies whether to check then Dim. Assign. Table.';
                }
                field("Calculation Type"; Rec."Calculation Type")
                {
                    ToolTip = 'Specifies the Calculation Type.';

                    ObsoleteState = Pending;
                    ObsoleteTag = '23.0';
                    ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
                }
                field("Type of Calculation"; Rec."Type of Calculation")
                {
                    ToolTip = 'Specifies the Calculation Type.';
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

