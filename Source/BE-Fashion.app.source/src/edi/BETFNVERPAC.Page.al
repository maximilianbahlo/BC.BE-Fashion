/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407787 "BET FN VERPAC"
{
    ApplicationArea = All;
    UsageCategory = Lists;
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
                field("Record Key"; Rec."Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field("Hierarchical ID No."; Rec."Hierarchical ID No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Hierarchical ID No.';
                }
                field("No. of packages per hierarchy"; Rec."No. of packages per hierarchy")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of packages per hierarchy.';
                }
                field("Packing Type"; Rec."Packing Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Packing Type.';
                }
                field("Total Net Weight"; Rec."Total Net Weight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Net Weight.';
                }
                field("Total Gross Weight"; Rec."Total Gross Weight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Gross Weight.';
                }
                field("Measuring Unit Weight"; Rec."Measuring Unit Weight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Measuring Unit Weight.';
                }
                field(Length; Rec.Length)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Length.';
                }
                field(Width; Rec.Width)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Width.';
                }
                field(Height; Rec.Height)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Height.';
                }
                field("Measuring Unit of Dimensions"; Rec."Measuring Unit of Dimensions")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Measuring Unit of Dimensions.';
                }
                field("Label Indicator Code"; Rec."Label Indicator Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Label Indicator Code.';
                }
                field("First ID NVE"; Rec."First ID NVE")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the First ID NVE.';
                }
                field("Last ID NVE"; Rec."Last ID NVE")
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
                RunObject = Page "BET FN OUT DESADV";
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("OUT DESADV_Promoted"; "OUT DESADV")
                {
                }
            }
        }
    }
}