/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
page 5232677 "BET FN Assgd Qlty Chk Ln Crit"
{
    Caption = 'Line Criteria';
    DataCaptionFields = "Item No.", Colour, "Size Run", Size;
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Quality Check Line Crit";
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            field("Line Criteria"; Rec."Item No." + ' / ' + Rec.Colour + ' / ' + Rec."Size Run" + ' / ' + Rec.Size)
            {
                ToolTip = 'Specifies the Line Criteria.';
                ShowCaption = false;
                Editable = false;
                Importance = Promoted;
            }
            repeater(Group)
            {
                field("Quality Check Criteria Descr."; Rec."Quality Check Criteria Descr.")
                {
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Check o.k."; Rec."Check o.k.")
                {
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(Comment; Rec.Comment)
                {
                }
                field("Check o.k. (minor defects)"; Rec."Check o.k. (minor defects)")
                {
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Post Processing Needed"; Rec."Post Processing Needed")
                {
                }
                field("Check not o.k."; Rec."Check not o.k.")
                {
                }
                field(Checked; Rec.Checked)
                {
                    Editable = false;
                }
                field("Check Date"; Rec."Check Date")
                {
                    Editable = false;
                }
                field("Check Time"; Rec."Check Time")
                {
                    Editable = false;
                }
                field("Checked by User"; Rec."Checked by User")
                {
                    Editable = false;
                }
                field("Measured By Code"; Rec."Measured By Code")
                {
                }
                field("Measured by Name"; Rec."Measured by Name")
                {
                }
                field("Approved By Code"; Rec."Approved By Code")
                {
                }
                field("Approved By Name"; Rec."Approved By Name")
                {
                }
            }
        }
    }

    actions
    {
    }
}

