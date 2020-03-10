page 5407753 "GLN Participants"
{
    AutoSplitKey = true;
    Caption = 'GLN Participants';
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "GLN Participants";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(GLN; GLN)
                {
                }
                field("Line No."; "Line No.")
                {
                }
                field("Source Type"; "Source Type")
                {
                }
                field("Source No."; "Source No.")
                {
                }
                field("Source No. 2"; "Source No. 2")
                {
                }
                field("Source Name"; "Source Name")
                {
                }
                field("Source Name 2"; "Source Name 2")
                {
                }
                field("Attached to Company"; "Attached to Company")
                {
                }
                field("Blocked For Export"; "Blocked For Export")
                {
                }
                field("Parameter 1"; "Parameter 1")
                {
                }
                field("Parameter 2"; "Parameter 2")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Notes)
            {
            }
            systempart(Control5079200; Links)
            {
            }
        }
    }

    actions
    {
    }
}

