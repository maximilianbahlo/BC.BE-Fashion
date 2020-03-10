page 5232677 "Ass. QualityCheckLine Crit. Su"
{
    Caption = 'Line Criteria';
    DataCaptionFields = "Item No.", Colour, "Size Run", Size;
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "Ass. Quality Check Line Crit.";

    layout
    {
        area(content)
        {
            field("Line Criteria"; "Item No." + ' / ' + Colour + ' / ' + "Size Run" + ' / ' + Size)
            {
                ShowCaption = false;
                Editable = false;
                Importance = Promoted;
            }
            repeater(Group)
            {
                field("Quality Check Criteria Descr."; "Quality Check Criteria Descr.")
                {
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("Check o.k."; "Check o.k.")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(Comment; Comment)
                {
                }
                field("Check o.k. (minor defects)"; "Check o.k. (minor defects)")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Post Processing Needed"; "Post Processing Needed")
                {
                }
                field("Check not o.k."; "Check not o.k.")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(Checked; Checked)
                {
                    Editable = false;
                }
                field("Check Date"; "Check Date")
                {
                    Editable = false;
                }
                field("Check Time"; "Check Time")
                {
                    Editable = false;
                }
                field("Checked by User"; "Checked by User")
                {
                    Editable = false;
                }
                field("Measured By Code"; "Measured By Code")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Measured by Name"; "Measured by Name")
                {
                }
                field("Approved By Code"; "Approved By Code")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Approved By Name"; "Approved By Name")
                {
                }
            }
        }
    }

    actions
    {
    }
}

