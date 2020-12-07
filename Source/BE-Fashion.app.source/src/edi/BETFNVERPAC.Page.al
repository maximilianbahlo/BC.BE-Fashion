/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407787 "BET FN VERPAC"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'VERPAC';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN VERPAC Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Record Key"; "Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field("Hierarchical ID No."; "Hierarchical ID No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Hierarchical ID No.';
                }
                field("No. of packages per hierarchy"; "No. of packages per hierarchy")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of packages per hierarchy.';
                }
                field("Packing Type"; "Packing Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Packing Type.';
                }
                field("Total Net Weight"; "Total Net Weight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Net Weight.';
                }
                field("Total Gross Weight"; "Total Gross Weight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Gross Weight.';
                }
                field("Measuring Unit Weight"; "Measuring Unit Weight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Measuring Unit Weight.';
                }
                field(Length; Length)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Length.';
                }
                field(Width; Width)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Width.';
                }
                field(Height; Height)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Height.';
                }
                field("Measuring Unit of Dimensions"; "Measuring Unit of Dimensions")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Measuring Unit of Dimensions.';
                }
                field("Label Indicator Code"; "Label Indicator Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Label Indicator Code.';
                }
                field("First ID NVE"; "First ID NVE")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the First ID NVE.';
                }
                field("Last ID NVE"; "Last ID NVE")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last ID NVE.';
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
                ApplicationArea = All;
                Caption = 'OUT DESADV';
                Tooltip = 'OUT DESADV';
                Image = Document;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                RunObject = Page "BET FN OUT DESADV";
            }
        }
    }
}

