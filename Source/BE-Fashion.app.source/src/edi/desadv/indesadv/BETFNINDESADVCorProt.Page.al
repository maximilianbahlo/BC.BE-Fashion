/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079430 "BET FN IN DESADV Cor Prot"
{
    ApplicationArea = All;
    Caption = 'IN DESADV Correction Protocol';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN DESADV Cor Prot";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the Entry No.';
                }
                field("Source No."; Rec."Source No.")
                {
                    ToolTip = 'Specifies the Source No.';
                }
                field("Source Line No."; Rec."Source Line No.")
                {
                    ToolTip = 'Specifies the Source Line No.';
                }
                field("IN DESADV No."; Rec."IN DESADV No.")
                {
                    ToolTip = 'Specifies the IN DESADV No.';
                }
                field("IN DESADV Line No."; Rec."IN DESADV Line No.")
                {
                    ToolTip = 'Specifies the IN DESADV Line No.';
                }
                field(EAN; Rec.EAN)
                {
                    ToolTip = 'Specifies the EAN.';
                }
                field("EAN not ordered"; Rec."EAN not ordered")
                {
                    ToolTip = 'Specifies if the EAN was not ordered.';
                }
                field("Quantity (Source Doc.)"; Rec."Quantity (Source Doc.)")
                {
                    ToolTip = 'Specifies the Quantity in the Source Document.';
                }
                field("Quantity (IN DESADV)"; Rec."Quantity (IN DESADV)")
                {
                    ToolTip = 'Specifies the Quantity (IN DESADV).';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
    }
}