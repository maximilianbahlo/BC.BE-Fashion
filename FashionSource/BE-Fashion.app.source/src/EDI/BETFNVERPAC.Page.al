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
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Record Key"; Rec."Record Key")
                {
                }
                field("Hierarchical ID No."; Rec."Hierarchical ID No.")
                {
                }
                field("No. of packages per hierarchy"; Rec."No. of packages per hierarchy")
                {
                }
                field("Packing Type"; Rec."Packing Type")
                {
                }
                field("Total Net Weight"; Rec."Total Net Weight")
                {
                }
                field("Total Gross Weight"; Rec."Total Gross Weight")
                {
                }
                field("Measuring Unit Weight"; Rec."Measuring Unit Weight")
                {
                }
                field(Length; Rec.Length)
                {
                }
                field(Width; Rec.Width)
                {
                }
                field(Height; Rec.Height)
                {
                }
                field("Measuring Unit of Dimensions"; Rec."Measuring Unit of Dimensions")
                {
                }
                field("Label Indicator Code"; Rec."Label Indicator Code")
                {
                }
                field("First ID NVE"; Rec."First ID NVE")
                {
                }
                field("Last ID NVE"; Rec."Last ID NVE")
                {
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