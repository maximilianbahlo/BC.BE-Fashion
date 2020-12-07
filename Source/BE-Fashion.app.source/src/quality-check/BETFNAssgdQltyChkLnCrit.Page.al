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
            field("Line Criteria"; "Item No." + ' / ' + Colour + ' / ' + "Size Run" + ' / ' + Size)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Line Criteria.';
                ShowCaption = false;
                Editable = false;
                Importance = Promoted;
            }
            repeater(Group)
            {
                field("Quality Check Criteria Descr."; "Quality Check Criteria Descr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quality Check Criteria Description.';
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("Check o.k."; "Check o.k.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Check o.k.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(Comment; Comment)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Comment.';
                }
                field("Check o.k. (minor defects)"; "Check o.k. (minor defects)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Check o.k. (minor defects).';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Post Processing Needed"; "Post Processing Needed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Post Processing Needed.';
                }
                field("Check not o.k."; "Check not o.k.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the check is not ok.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(Checked; Checked)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the line has been checked.';
                    Editable = false;
                }
                field("Check Date"; "Check Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Check Date.';
                    Editable = false;
                }
                field("Check Time"; "Check Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Check Time.';
                    Editable = false;
                }
                field("Checked by User"; "Checked by User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the checking user.';
                    Editable = false;
                }
                field("Measured By Code"; "Measured By Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Measured By Code.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Measured by Name"; "Measured by Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Measured by Name.';
                }
                field("Approved By Code"; "Approved By Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Approved By Code.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Approved By Name"; "Approved By Name")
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

