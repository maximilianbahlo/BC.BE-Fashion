page 5079430 "IN DESADV Correction Protocol"
{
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
                }
                field("Source No."; "Source No.")
                {
                }
                field("Source Line No."; "Source Line No.")
                {
                }
                field("IN DESADV No."; "IN DESADV No.")
                {
                }
                field("IN DESADV Line No."; "IN DESADV Line No.")
                {
                }
                field(EAN; EAN)
                {
                }
                field("EAN not ordered"; "EAN not ordered")
                {
                }
                field("Quantity (Source Doc.)"; "Quantity (Source Doc.)")
                {
                }
                field("Quantity (IN DESADV)"; "Quantity (IN DESADV)")
                {
                }
            }
        }
        area(factboxes)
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

