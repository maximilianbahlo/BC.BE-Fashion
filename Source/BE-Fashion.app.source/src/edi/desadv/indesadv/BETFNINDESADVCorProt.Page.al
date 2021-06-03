#if ONPREM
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
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("Source No."; Rec."Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field("Source Line No."; Rec."Source Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Line No.';
                }
                field("IN DESADV No."; Rec."IN DESADV No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN DESADV No.';
                }
                field("IN DESADV Line No."; Rec."IN DESADV Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN DESADV Line No.';
                }
                field(EAN; Rec.EAN)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN.';
                }
                field("EAN not ordered"; Rec."EAN not ordered")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the EAN was not ordered.';
                }
                field("Quantity (Source Doc.)"; Rec."Quantity (Source Doc.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity in the Source Document.';
                }
                field("Quantity (IN DESADV)"; Rec."Quantity (IN DESADV)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity (IN DESADV).';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
    }
}
#endif