page 5407787 VERPAC
{
    Caption = 'VERPAC';
    Editable = false;
    PageType = List;
    SourceTable = "VERPAC Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Record Key"; "Record Key")
                {
                }
                field("Hierarchical ID No."; "Hierarchical ID No.")
                {
                }
                field("No. of packages per hierarchy"; "No. of packages per hierarchy")
                {
                }
                field("Packing Type"; "Packing Type")
                {
                }
                field("Total Net Weight"; "Total Net Weight")
                {
                }
                field("Total Gross Weight"; "Total Gross Weight")
                {
                }
                field("Measuring Unit Weight"; "Measuring Unit Weight")
                {
                }
                field(Length; Length)
                {
                }
                field(Width; Width)
                {
                }
                field(Height; Height)
                {
                }
                field("Measuring Unit of Dimensions"; "Measuring Unit of Dimensions")
                {
                }
                field("Label Indicator Code"; "Label Indicator Code")
                {
                }
                field("First ID NVE"; "First ID NVE")
                {
                }
                field("Last ID NVE"; "Last ID NVE")
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("OUT DESADV")
            {
                Caption = 'OUT DESADV';
                Image = Document;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "OUT DESADV";
            }
        }
    }
}

