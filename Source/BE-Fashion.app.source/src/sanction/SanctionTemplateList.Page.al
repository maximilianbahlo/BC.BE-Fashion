page 5407671 "Sanction Template List"
{
    Caption = 'Sanct. Template List';
    CardPageID = "Sanction Template Card";
    Editable = false;
    PageType = List;
    SourceTable = "Sanction Template Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control5079206)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Default Template"; "Default Template")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

