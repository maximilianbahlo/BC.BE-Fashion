/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
page 5407794 "BET FN Admeas Prod Rcdg Lt"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Admeas. Prod. Recording List';
    CardPageId = "BET FN Admeasurement Prod Rcdg";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Admeas Prod Rcdg Hdr";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Admeas. Prod. Dev. Doc. No."; Rec."Admeas. Prod. Dev. Doc. No.")
                {
                }
                field("Recording No."; Rec."Recording No.")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field("Sample Type"; Rec."Sample Type")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Status; Rec.Status)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079211; Links)
            {
            }
            systempart(Control5079210; Notes)
            {
            }
        }
    }

    actions
    {
    }
}
