/// <summary>
/// [gratification]
/// Modules: 
/// </summary>
codeunit 5079246 "BET FN Gratification Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Gratification" = r,
                      tabledata "BET FN Gratification Dtl Lns" = rm,
                      tabledata "BET FN Gratification Entry" = r,
                      tabledata "BET FN Gratification Header" = rm,
                      tabledata "BET FN Gratification Line" = rm;

    procedure ReleaseGratificationDoc(var GratificationHeader_PT: Record "BET FN Gratification Header")
    var
        GratificationDetailLines_LT: Record "BET FN Gratification Dtl Lns";
        GratificationLine_LT: Record "BET FN Gratification Line";
        ConfirmManagement: Codeunit "Confirm Management";
        DocumentIsAlreadyFinishedMsg: Label 'The document is already finished.';
        DocumentIsAlreadyReleasedMsg: Label 'The document is already released.';
        NothingToReleaseMsg: Label 'There is nothing to release.';
        ReleaseDocumentQst: Label 'Do you really want to release the document?';
    begin
        if not ConfirmManagement.GetResponse(ReleaseDocumentQst, false) then
            exit;

        case GratificationHeader_PT.Status of
            GratificationHeader_PT.Status::Released:
                begin
                    Message(DocumentIsAlreadyReleasedMsg);
                    exit;
                end;
            GratificationHeader_PT.Status::Posted:
                begin
                    Message(DocumentIsAlreadyFinishedMsg);
                    exit;
                end;
        end;

        GratificationHeader_PT.CalcFields("Calculated Grat. Amount (LCY)");
        if GratificationHeader_PT."Calculated Grat. Amount (LCY)" = 0 then begin
            Message(NothingToReleaseMsg);
            exit;
        end;

        GratificationHeader_PT.Status := GratificationHeader_PT.Status::Released;
        GratificationHeader_PT.Modify();

        GratificationLine_LT.Reset();
        GratificationLine_LT.SetRange("Document No.", GratificationHeader_PT."No.");
        GratificationLine_LT.ModifyAll(Status, GratificationLine_LT.Status::Released);

        GratificationDetailLines_LT.Reset();
        GratificationDetailLines_LT.SetRange("Document No.", GratificationHeader_PT."No.");
        GratificationDetailLines_LT.ModifyAll(Status, GratificationDetailLines_LT.Status::Released);
    end;

    procedure ReopenGratificationDoc(var GratificationHeader_PT: Record "BET FN Gratification Header")
    var
        GratificationDetailLines_LT: Record "BET FN Gratification Dtl Lns";
        GratificationLine_LT: Record "BET FN Gratification Line";
        DocumentAlreadyFinishedMsg: Label 'The document is already finished.';
    begin
        case GratificationHeader_PT.Status of
            GratificationHeader_PT.Status::Open:
                exit;
            GratificationHeader_PT.Status::Posted:
                begin
                    Message(DocumentAlreadyFinishedMsg);
                    exit;
                end;
        end;

        GratificationHeader_PT.Status := GratificationHeader_PT.Status::Open;
        GratificationHeader_PT.Modify();

        GratificationLine_LT.Reset();
        GratificationLine_LT.SetRange("Document No.", GratificationHeader_PT."No.");
        GratificationLine_LT.ModifyAll(Status, GratificationLine_LT.Status::Open);

        GratificationDetailLines_LT.Reset();
        GratificationDetailLines_LT.SetRange("Document No.", GratificationHeader_PT."No.");
        GratificationDetailLines_LT.ModifyAll(Status, GratificationDetailLines_LT.Status::Open);
    end;

    procedure CalcGratification(GratificationLine_PT: Record "BET FN Gratification Line")
    var
        Gratification_LT: Record "BET FN Gratification";
        GratificationDetailLines_LT: Record "BET FN Gratification Dtl Lns";
        GratificationHeader_LT: Record "BET FN Gratification Header";
        GratificationLine_LT: Record "BET FN Gratification Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        RecalculateGratificationTxt: Label 'Recalcualte Gratification:';
    begin
        GratificationHeader_LT.Get(GratificationLine_PT."Document No.");
        GratificationLine_LT.Get(GratificationLine_PT."Document No.", GratificationLine_PT."Contact No.");
        GetExpectedAndActualGratification(GratificationLine_LT);

        Gratification_LT.Reset();
        Gratification_LT.SetCurrentKey("No.", Type, Code, "Sales from (LCY)");
        Gratification_LT.SetRange(Type, Gratification_LT.Type::Contact);
        Gratification_LT.SetRange(Code, GratificationHeader_LT."No.");
        Gratification_LT.SetFilter("No.", '%1|%2', GratificationLine_LT."Contact No.", '');
        Gratification_LT.SetFilter("From Date", '<=%1|%2', GratificationHeader_LT."Ending Date", 0D);
        Gratification_LT.SetFilter("To Date", '>=%1|%2', GratificationHeader_LT."Starting Date", 0D);
        if Gratification_LT.FindSet() then begin
            DialogMgt_LC.OpenDialog(Gratification_LT.Count(), RecalculateGratificationTxt);
            repeat
                GratificationDetailLines_LT.Reset();
                GratificationDetailLines_LT.SetCurrentKey("Document No.", "Contact No.");
                GratificationDetailLines_LT.SetRange("Document No.", GratificationLine_LT."Document No.");
                GratificationDetailLines_LT.SetRange("Contact No.", GratificationLine_LT."Contact No.");

                case true of
                    (Gratification_LT."From Date" <> 0D) and (Gratification_LT."To Date" <> 0D):
                        GratificationDetailLines_LT.SetRange("Item Ledger Entry Posting Date", Gratification_LT."From Date", Gratification_LT."To Date");
                    (Gratification_LT."From Date" <> 0D) and (Gratification_LT."To Date" = 0D):
                        GratificationDetailLines_LT.SetFilter("Item Ledger Entry Posting Date", '>=%1', Gratification_LT."From Date");
                    (Gratification_LT."From Date" = 0D) and (Gratification_LT."To Date" <> 0D):
                        GratificationDetailLines_LT.SetFilter("Item Ledger Entry Posting Date", '<=%1', Gratification_LT."To Date");
                end;

                GratificationDetailLines_LT.CalcSums("Sales (LCY)");

                if GratificationDetailLines_LT."Sales (LCY)" > 0 then
                    if ((Gratification_LT."Sales from (LCY)" = 0) and (Gratification_LT."Sales to (LCY)" = 0)) or
                       ((GratificationDetailLines_LT."Sales (LCY)" > Gratification_LT."Sales from (LCY)") and (GratificationDetailLines_LT."Sales (LCY)" < Gratification_LT."Sales to (LCY)")) or
                       ((GratificationDetailLines_LT."Sales (LCY)" > Gratification_LT."Sales from (LCY)") and (Gratification_LT."Sales to (LCY)" = 0))
                    then
                        WriteGratificationInDetailLines(GratificationDetailLines_LT, Gratification_LT."Gratification %");

                DialogMgt_LC.UpdateDialog(0);
            until Gratification_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    procedure WriteGratificationInDetailLines(var GratificationDetailLines_PT: Record "BET FN Gratification Dtl Lns"; Gratification_P: Decimal)
    begin
        if GratificationDetailLines_PT.FindSet(true) then
            repeat
                GratificationDetailLines_PT."Gratification %" := Gratification_P;
                GratificationDetailLines_PT."Gratification Amount (LCY)" := Round(GratificationDetailLines_PT."Sales (LCY)" * Gratification_P / 100);
                GratificationDetailLines_PT.Modify();
            until GratificationDetailLines_PT.Next() = 0;
    end;

    procedure GetExpectedAndActualGratification(var GratificationLine_PT: Record "BET FN Gratification Line")
    var
        GratificationEntry_LT: Record "BET FN Gratification Entry";
        GratificationHeader_LT: Record "BET FN Gratification Header";
    begin
        GratificationHeader_LT.Get(GratificationLine_PT."Document No.");
        GratificationEntry_LT.Reset();
        GratificationEntry_LT.SetCurrentKey("Contact No.", "Item Ledger Entry Posting Date");
        GratificationEntry_LT.SetRange("Contact No.", GratificationLine_PT."Contact No.");
        GratificationEntry_LT.SetRange("Item Ledger Entry Posting Date", GratificationHeader_LT."Starting Date", GratificationHeader_LT."Ending Date");
        if not GratificationEntry_LT.IsEmpty() then begin
            GratificationEntry_LT.CalcSums("Gratification Amount (Exp.)", "Gratification Amount (Actual)");
            GratificationLine_PT."Given Gratification (Expected)" := GratificationEntry_LT."Gratification Amount (Exp.)";
            GratificationLine_PT."Given Gratification (Actual)" := GratificationEntry_LT."Gratification Amount (Actual)";
            GratificationLine_PT.Modify();
        end;
    end;
}

