page 5079367 "Bill of Materials Subform"
{
    AutoSplitKey = true;
    Caption = 'Bill of Materials';
    DataCaptionFields = "Parent Item No.";
    PageType = ListPart;
    SourceTable = "BOM Component";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Parent Variant Code"; "Parent Variant Code")
                {
                }
                field(Type; Type)
                {
                }
                field("No."; "No.")
                {
                }
                field("Variant Code"; "Variant Code")
                {
                    Visible = true;
                }
                field(Description; Description)
                {
                }
                field("Quantity per"; "Quantity per")
                {
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                }
                field("Installed in Item No."; "Installed in Item No.")
                {
                }
                field(Position; Position)
                {
                }
                field("Position 2"; "Position 2")
                {
                    Visible = false;
                }
                field("Position 3"; "Position 3")
                {
                    Visible = false;
                }
                field("Machine No."; "Machine No.")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}

