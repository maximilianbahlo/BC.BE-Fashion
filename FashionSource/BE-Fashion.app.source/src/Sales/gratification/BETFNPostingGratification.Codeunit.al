/// <summary>
/// [gratification]
/// Modules: 
/// </summary>
codeunit 5079247 "BET FN Posting Gratification"
{

    TableNo = "BET FN Gratification Header";
    Access = Public;
    Permissions = tabledata "BET FN Gratification Dtl Lns" = rmd,
                      tabledata "BET FN Gratification Entry" = ri,
                      tabledata "BET FN Gratification Header" = rmd,
                      tabledata "BET FN Gratification Line" = rmd,
                      tabledata "BET FN Posted Grat Hdr" = ri,
                      tabledata "BET FN Posted Gratification Ln" = ri;

    trigger OnRun()
    begin
        GratificationHeader_GT.Copy(Rec);
        Code();
    end;

    var
        GratificationHeader_GT: Record "BET FN Gratification Header";

    procedure "Code"()
    begin
        PostGratificationDocument(GratificationHeader_GT);
    end;

    procedure PostGratificationDocument(var GratificationHeader_PT: Record "BET FN Gratification Header")
    var
        GratificationDetailLines_LT: Record "BET FN Gratification Dtl Lns";
        GratificationEntry_LT: Record "BET FN Gratification Entry";
        GratificationLine_LT: Record "BET FN Gratification Line";
        PostedGratificationHeader_LT: Record "BET FN Posted Grat Hdr";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        NextEntryNo_L: Integer;
        PostingDocumentLbl: Label 'Posting Document ....';
    begin
        GratificationHeader_PT.TestField(Status, GratificationHeader_PT.Status::Released);

        GratificationDetailLines_LT.Reset();
        GratificationDetailLines_LT.SetCurrentKey("Document No.");
        GratificationDetailLines_LT.SetRange("Document No.", GratificationHeader_PT."No.");

        DialogMgt_LC.OpenDialog(GratificationDetailLines_LT.Count(), PostingDocumentLbl);

        if GratificationDetailLines_LT.FindSet() then begin
            CreatePostedDocument(GratificationHeader_PT, PostedGratificationHeader_LT);
            repeat
                DialogMgt_LC.UpdateDialog(100);

                GratificationEntry_LT.Reset();
                if GratificationEntry_LT.FindLast() then
                    NextEntryNo_L := GratificationEntry_LT."Entry No."
                else
                    NextEntryNo_L := 0;

                CreateEntries(PostedGratificationHeader_LT, GratificationDetailLines_LT, NextEntryNo_L);
            until GratificationDetailLines_LT.Next() = 0;
        end;

        GratificationHeader_PT.Status := GratificationHeader_PT.Status::Posted;
        GratificationHeader_PT.Modify();

        GratificationLine_LT.Reset();
        GratificationLine_LT.SetRange("Document No.", GratificationHeader_PT."No.");
        GratificationLine_LT.ModifyAll(Status, GratificationLine_LT.Status::Posted);

        GratificationDetailLines_LT.Reset();
        GratificationDetailLines_LT.SetRange("Document No.", GratificationHeader_PT."No.");
        GratificationDetailLines_LT.ModifyAll(Status, GratificationDetailLines_LT.Status::Posted);

        DialogMgt_LC.CloseDialog();
    end;

    procedure CreatePostedDocument(var GratificationHeader_PT: Record "BET FN Gratification Header"; var PostedGratificationHeader_PT: Record "BET FN Posted Grat Hdr")
    var
        GratificationLine_LT: Record "BET FN Gratification Line";
        PostedGratificationLine_LT: Record "BET FN Posted Gratification Ln";
    begin
        PostedGratificationHeader_PT.Init();
        PostedGratificationHeader_PT.TransferFields(GratificationHeader_PT);
        PostedGratificationHeader_PT."No." := '';
        PostedGratificationHeader_PT."No. Series" := '';
        PostedGratificationHeader_PT."Source Document No." := GratificationHeader_PT."No.";
        PostedGratificationHeader_PT.Insert(true);

        GratificationLine_LT.Reset();
        GratificationLine_LT.SetRange("Document No.", GratificationHeader_PT."No.");
        if GratificationLine_LT.FindSet() then
            repeat
                GratificationLine_LT.CalcFields("Calculated Gratification %", "Calculated Grat. Amount (LCY)");
                PostedGratificationLine_LT.Init();
                PostedGratificationLine_LT.TransferFields(GratificationLine_LT);
                PostedGratificationLine_LT."Document No." := PostedGratificationHeader_PT."No.";
                PostedGratificationLine_LT."Source Document No." := GratificationHeader_PT."No.";
                PostedGratificationLine_LT."Posting Date" := PostedGratificationHeader_PT."Posting Date";
                PostedGratificationLine_LT.Insert();
            until GratificationLine_LT.Next() = 0;
    end;

    procedure CreateEntries(var PostedGratificationHeader_PT: Record "BET FN Posted Grat Hdr"; var GratificationDetailLines_PT: Record "BET FN Gratification Dtl Lns"; var NextEntryNo_P: Integer)
    var
        GratificationEntry_LT: Record "BET FN Gratification Entry";
    begin
        GratificationEntry_LT.Init();
        NextEntryNo_P += 1;
        GratificationEntry_LT.TransferFields(GratificationDetailLines_PT);
        GratificationEntry_LT."Entry No." := NextEntryNo_P;
        GratificationEntry_LT."Document No." := PostedGratificationHeader_PT."No.";
        GratificationEntry_LT."Source Document No." := GratificationDetailLines_PT."Document No.";
        GratificationEntry_LT."Posting Date" := WorkDate();
        GratificationEntry_LT.Open := true;
        GratificationEntry_LT.Insert();
    end;

    procedure DeleteGratificationDocument(GratificationHeader_PT: Record "BET FN Gratification Header")
    var
        GratificationDetailLines_LT: Record "BET FN Gratification Dtl Lns";
        GratificationHeader_LT: Record "BET FN Gratification Header";
        GratificationLine_LT: Record "BET FN Gratification Line";
    begin
        GratificationHeader_LT.Reset();
        GratificationHeader_LT.Get(GratificationHeader_PT."No.");
        if GratificationHeader_LT.HasLinks() then
            GratificationHeader_LT.DeleteLinks();
        GratificationHeader_LT.Delete();

        GratificationLine_LT.Reset();
        GratificationLine_LT.SetRange("Document No.", GratificationHeader_PT."No.");
        if not GratificationLine_LT.IsEmpty() then
            GratificationLine_LT.DeleteAll();

        GratificationDetailLines_LT.Reset();
        GratificationDetailLines_LT.SetRange("Document No.", GratificationHeader_PT."No.");
        if not GratificationDetailLines_LT.IsEmpty() then
            GratificationDetailLines_LT.DeleteAll();
    end;
}

