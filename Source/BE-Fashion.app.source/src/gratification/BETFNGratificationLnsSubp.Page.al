/// <summary>
/// [gratification]
/// Modules: 
/// </summary>
page 5079248 "BET FN Gratification Lns Subp"
{
    // BEDAV THK 23.04.14 - komplett überarbeitet

    Caption = 'Lines';
    DataCaptionFields = "Document No.";
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Gratification Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                    Visible = false;
                }
                field("Contact No."; Rec."Contact No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Contact No.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Name.';
                }
                field(City; Rec.City)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the City.';
                    Visible = false;
                }
                field("No. of Detail Lines"; Rec."No. of Detail Lines")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Detail Lines.';
                    BlankZero = true;
                }
                field("Sales (LCY)"; Rec."Sales (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales (LCY).';
                }
                field("Gratification %"; Rec."Gratification %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gratification %.';
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Gratification Amount (LCY)"; Rec."Gratification Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gratification Amount (LCY).';
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Calculated Gratification %"; Rec."Calculated Gratification %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculated Gratification %.';
                }
                field("Calculated Grat. Amount (LCY)"; Rec."Calculated Grat. Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculated Grat. Amount (LCY).';
                }
                field("Given Gratification (Expected)"; Rec."Given Gratification (Expected)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Given Gratification (Expected).';
                    Editable = false;
                }
                field("Given Gratification (Actual)"; Rec."Given Gratification (Actual)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Given Gratification (Actual).';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Detail Lines")
            {
                ApplicationArea = All;
                Caption = 'Detail Lines';
                Tooltip = 'Detail Lines';
                Image = EntriesList;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "BET FN Gratification Dtl Lns";
                RunPageLink = "Document No." = FIELD("Document No."),
                              "Contact No." = FIELD("Contact No.");
            }
            action("Recalc Gratification")
            {
                ApplicationArea = All;
                Caption = 'Recalc Gratification';
                Tooltip = 'Recalc Gratification';
                Image = Recalculate;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    GratificationLine_LT: Record "BET FN Gratification Line";
                begin
                    Rec.TestField(Status, Rec.Status::Open);

                    GratificationLine_LT.Reset();
                    CurrPage.SetSelectionFilter(GratificationLine_LT);
                    if GratificationLine_LT.FindSet(true, false) then begin
                        repeat
                            RecalcGratification(GratificationLine_LT);
                        until GratificationLine_LT.Next() = 0;
                    end;
                end;
            }
        }
    }

    [Scope('OnPrem')]
    procedure RecalcGratification(var GratificationLine_PT: Record "BET FN Gratification Line")
    var
        GratificationDetailLines_LT: Record "BET FN Gratification Dtl Lns";
        GratificationMgt_LC: Codeunit "BET FN Gratification Mgt";
    begin
        GratificationDetailLines_LT.Reset();
        GratificationDetailLines_LT.SetCurrentKey("Document No.", "Contact No.");
        GratificationDetailLines_LT.SetRange("Document No.", GratificationLine_PT."Document No.");
        GratificationDetailLines_LT.SetRange("Contact No.", GratificationLine_PT."Contact No.");
        if not GratificationDetailLines_LT.IsEmpty() then begin
            GratificationDetailLines_LT.ModifyAll("Gratification %", 0);
            GratificationDetailLines_LT.ModifyAll("Gratification Amount (LCY)", 0);

            GratificationMgt_LC.CalcGratification(GratificationLine_PT);
            GratificationLine_PT."Gratification %" := 0;
            GratificationLine_PT."Gratification Amount (LCY)" := 0;
            CurrPage.Update();
        end;
    end;
}

