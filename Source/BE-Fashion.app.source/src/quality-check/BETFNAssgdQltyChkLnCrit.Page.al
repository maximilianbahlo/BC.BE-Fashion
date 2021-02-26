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

    layout
    {
        area(content)
        {
            field("Line Criteria"; Rec."Item No." + ' / ' + Rec.Colour + ' / ' + Rec."Size Run" + ' / ' + Rec.Size)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Line Criteria.';
                ShowCaption = false;
                Editable = false;
                Importance = Promoted;
            }
            repeater(Group)
            {
                field("Quality Check Criteria Descr."; Rec."Quality Check Criteria Descr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quality Check Criteria Description.';
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("Check o.k."; Rec."Check o.k.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Check o.k.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(Comment; Rec.Comment)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Comment.';
                }
                field("Check o.k. (minor defects)"; Rec."Check o.k. (minor defects)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Check o.k. (minor defects).';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Post Processing Needed"; Rec."Post Processing Needed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Post Processing Needed.';
                }
                field("Check not o.k."; Rec."Check not o.k.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the check is not ok.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(Checked; Rec.Checked)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the line has been checked.';
                    Editable = false;
                }
                field("Check Date"; Rec."Check Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Check Date.';
                    Editable = false;
                }
                field("Check Time"; Rec."Check Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Check Time.';
                    Editable = false;
                }
                field("Checked by User"; Rec."Checked by User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the checking user.';
                    Editable = false;
                }
                field("Measured By Code"; Rec."Measured By Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Measured By Code.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Measured by Name"; Rec."Measured by Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Measured by Name.';
                }
                field("Approved By Code"; Rec."Approved By Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Approved By Code.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Approved By Name"; Rec."Approved By Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Approved By Name.';
                }
            }
        }
    }

    actions
    {
    }
}

