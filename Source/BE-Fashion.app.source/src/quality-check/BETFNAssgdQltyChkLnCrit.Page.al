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
                    ToolTip = 'Specifies the Quality Check Criteria Description.';
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Check o.k."; Rec."Check o.k.")
                {
                    ToolTip = 'Specifies the Check o.k.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(Comment; Rec.Comment)
                {
                    ToolTip = 'Specifies the Comment.';
                }
                field("Check o.k. (minor defects)"; Rec."Check o.k. (minor defects)")
                {
                    ToolTip = 'Specifies the Check o.k. (minor defects).';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Post Processing Needed"; Rec."Post Processing Needed")
                {
                    ToolTip = 'Specifies the Post Processing Needed.';
                }
                field("Check not o.k."; Rec."Check not o.k.")
                {
                    ToolTip = 'Specifies if the check is not ok.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(Checked; Rec.Checked)
                {
                    ToolTip = 'Specifies if the line has been checked.';
                    Editable = false;
                }
                field("Check Date"; Rec."Check Date")
                {
                    ToolTip = 'Specifies the Check Date.';
                    Editable = false;
                }
                field("Check Time"; Rec."Check Time")
                {
                    ToolTip = 'Specifies the Check Time.';
                    Editable = false;
                }
                field("Checked by User"; Rec."Checked by User")
                {
                    ToolTip = 'Specifies the checking user.';
                    Editable = false;
                }
                field("Measured By Code"; Rec."Measured By Code")
                {
                    ToolTip = 'Specifies the Measured By Code.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Measured by Name"; Rec."Measured by Name")
                {
                    ToolTip = 'Specifies the Measured by Name.';
                }
                field("Approved By Code"; Rec."Approved By Code")
                {
                    ToolTip = 'Specifies the Approved By Code.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Approved By Name"; Rec."Approved By Name")
                {
                    ToolTip = 'Specifies the Approved By Name.';
                }
            }
        }
    }

    actions
    {
    }
}

