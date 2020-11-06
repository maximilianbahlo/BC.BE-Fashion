/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079430 "IN DESADV Correction Protocol"
{
    ApplicationArea = All;
    Caption = 'IN DESADV Correction Protocol';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "IN DESADV Correction Protocol";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Entry No."; "Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("Source No."; "Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field("Source Line No."; "Source Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Line No.';
                }
                field("IN DESADV No."; "IN DESADV No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN DESADV No.';
                }
                field("IN DESADV Line No."; "IN DESADV Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN DESADV Line No.';
                }
                field(EAN; EAN)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN.';
                }
                field("EAN not ordered"; "EAN not ordered")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the EAN was not ordered.';
                }
                field("Quantity (Source Doc.)"; "Quantity (Source Doc.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity in the Source Document.';
                }
                field("Quantity (IN DESADV)"; "Quantity (IN DESADV)")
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

