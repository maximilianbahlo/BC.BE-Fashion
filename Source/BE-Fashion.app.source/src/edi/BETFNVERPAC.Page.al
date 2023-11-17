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
        area(Content)
        {
            repeater(Group)
            {
                field("Record Key"; Rec."Record Key")
                {
                    ToolTip = 'Specifies the Record Key.';
                }
                field("Hierarchical ID No."; Rec."Hierarchical ID No.")
                {
                    ToolTip = 'Specifies the Hierarchical ID No.';
                }
                field("No. of packages per hierarchy"; Rec."No. of packages per hierarchy")
                {
                    ToolTip = 'Specifies the number of packages per hierarchy.';
                }
                field("Packing Type"; Rec."Packing Type")
                {
                    ToolTip = 'Specifies the Packing Type.';
                }
                field("Total Net Weight"; Rec."Total Net Weight")
                {
                    ToolTip = 'Specifies the Total Net Weight.';
                }
                field("Total Gross Weight"; Rec."Total Gross Weight")
                {
                    ToolTip = 'Specifies the Total Gross Weight.';
                }
                field("Measuring Unit Weight"; Rec."Measuring Unit Weight")
                {
                    ToolTip = 'Specifies the Measuring Unit Weight.';
                }
                field(Length; Rec.Length)
                {
                    ToolTip = 'Specifies the Length.';
                }
                field(Width; Rec.Width)
                {
                    ToolTip = 'Specifies the Width.';
                }
                field(Height; Rec.Height)
                {
                    ToolTip = 'Specifies the Height.';
                }
                field("Measuring Unit of Dimensions"; Rec."Measuring Unit of Dimensions")
                {
                    ToolTip = 'Specifies the Measuring Unit of Dimensions.';
                }
                field("Label Indicator Code"; Rec."Label Indicator Code")
                {
                    ToolTip = 'Specifies the Label Indicator Code.';
                }
                field("First ID NVE"; Rec."First ID NVE")
                {
                    ToolTip = 'Specifies the First ID NVE.';
                }
                field("Last ID NVE"; Rec."Last ID NVE")
                {
                    ToolTip = 'Specifies the Last ID NVE.';
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("OUT DESADV")
            {
                Caption = 'OUT DESADV';
                ToolTip = 'OUT DESADV';
                Image = Document;
                RunObject = page "BET FN OUT DESADV";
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