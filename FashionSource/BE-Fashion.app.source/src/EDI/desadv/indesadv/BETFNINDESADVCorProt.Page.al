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
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Entry No."; Rec."Entry No.")
                {
                }
                field("Source No."; Rec."Source No.")
                {
                }
                field("Source Line No."; Rec."Source Line No.")
                {
                }
                field("IN DESADV No."; Rec."IN DESADV No.")
                {
                }
                field("IN DESADV Line No."; Rec."IN DESADV Line No.")
                {
                }
                field(EAN; Rec.EAN)
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by GTIN. Move to the new field immediately.';
                    ObsoleteTag = '26.3';
                    Visible = false;
                }
                field(GTIN; Rec.GTIN)
                {
                }
                field("EAN not ordered"; Rec."EAN not ordered")
                {
                }
                field("Quantity (Source Doc.)"; Rec."Quantity (Source Doc.)")
                {
                }
                field("Quantity (IN DESADV)"; Rec."Quantity (IN DESADV)")
                {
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