page 5138649 "Planning Type"
{
    Caption = 'Planning Type';
    PageType = List;
    SourceTable = "Planning Type";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Write Planning Entries"; "Write Planning Entries")
                {
                }
                field("Layout Template"; "Layout Template")
                {
                }
                field("Company Plan"; "Company Plan")
                {
                }
                field("Purchase Plan"; "Purchase Plan")
                {
                }
                field(Level1; Level1)
                {
                }
                field(Level2; Level2)
                {
                }
                field(Level3; Level3)
                {
                }
                field(Level4; Level4)
                {
                }
                field(Level5; Level5)
                {
                }
                field(Level6; Level6)
                {
                }
                field("Use Date Level"; "Use Date Level")
                {
                }
                field("Starting Level"; "Starting Level")
                {
                }
                field("Auto Filter On Level Changing"; "Auto Filter On Level Changing")
                {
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

