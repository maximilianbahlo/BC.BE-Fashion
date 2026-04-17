/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5079471 "BET FN Delete EDI Data Archive"
{
    Access = Public;
    Permissions = tabledata "BET FN EDI Error Codes  Arch" = rmid,
                              tabledata "BET FN EDI Setup" = r,
                              tabledata "BET FN IN DESADV Header Arch" = rmid,
                              tabledata "BET FN IN DESADV Line Arch" = rmid,
                              tabledata "BET FN IN INVOIC Hdr Ext Arch" = rmid,
                              tabledata "BET FN IN INVOIC Header Arch" = rmid,
                              tabledata "BET FN IN INVOIC Line Archive" = rmid,
                              tabledata "BET FN IN INVRPT Header Arch" = rmid,
                              tabledata "BET FN IN INVRPT Line Archive" = rmid,
                              tabledata "BET FN IN ORDERS Header Arch" = rmid,
                              tabledata "BET FN IN ORDERS Line Archive2" = rmid,
                              tabledata "BET FN IN ORDRSP Hdr Archive" = rmid,
                              tabledata "BET FN IN ORDRSP Line Archive" = rmid,
                              tabledata "BET FN IN PRICAT Line Archive" = rmid,
                              tabledata "BET FN IN SLSRPT Header Arch" = rmid,
                              tabledata "BET FN IN SLSRPT Line Archive" = rmid;

    trigger OnRun()
    begin
        INPRICATArchive_DeleteOldData();
        INORDRSPArchive_DeleteOldData();
        INDESADVArchive_DeleteOldData();
        INSLSRPTArchive_DeleteOldData();
        ININVOICEArchive_DeleteOldData();
        ININVRPTArchive_DeleteOldData();
        INORDERSArchive_DeleteOldData();

        EDIErrorCodesArchive_DeleteOldData();
    end;

    procedure EDIErrorCodesArchive_DeleteOldData()
    var
        Record2Delete2_LT: Record "BET FN EDI Error Codes  Arch";
        Record2Delete_LT: Record "BET FN EDI Error Codes  Arch";
        EDISetup_LT: Record "BET FN EDI Setup";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        DeleteDate_L: Date;
        i: Integer;
        DeleteDataTxt: Label 'Table %1 - delete data', Comment = '%1';
    begin
        DeleteDate_L := EDISetup_LT.CalcDateArchiv_EDIErrorCodes();

        if DeleteDate_L >= Today() then
            exit;

        Record2Delete_LT.Reset();
        Record2Delete_LT.SetCurrentKey(Record2Delete_LT."Date Archived");
        Record2Delete_LT.SetRange(Record2Delete_LT."Date Archived", 0D, DeleteDate_L);
        if not Record2Delete_LT.IsEmpty() then begin
            i := 1;
            DialogMgt_LC.OpenDialog(Record2Delete_LT.Count(), StrSubstNo(DeleteDataTxt, Record2Delete_LT.TableCaption()));
            Record2Delete_LT.FindSet(true);
            repeat
                DialogMgt_LC.UpdateDialog(100);

                i += 1;
                if i mod GetCounter() = 0 then
                    Commit(); // periodic commit to avoid lock timeout during bulk archive deletion

                Record2Delete2_LT := Record2Delete_LT;
                Record2Delete2_LT.Delete(true);
            until Record2Delete_LT.Next() = 0;
        end;

        Commit();  // commit final changes after archive deletion
    end;

    procedure INPRICATArchive_DeleteOldData()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        Record2Delete2_LT: Record "BET FN IN PRICAT Line Archive";
        Record2Delete_LT: Record "BET FN IN PRICAT Line Archive";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        DeleteDate_L: Date;
        i: Integer;
        DeleteDataTxt: Label 'Table %1 - delete data', Comment = '%1';
    begin
        DeleteDate_L := EDISetup_LT.CalcDateArchiv_INPRICAT();
        if DeleteDate_L >= Today() then
            exit;

        Record2Delete_LT.Reset();
        Record2Delete_LT.SetCurrentKey(Record2Delete_LT."Date Archived");
        Record2Delete_LT.SetRange(Record2Delete_LT."Date Archived", 0D, DeleteDate_L);
        if not Record2Delete_LT.IsEmpty() then begin
            i := 1;
            DialogMgt_LC.OpenDialog(Record2Delete_LT.Count(), StrSubstNo(DeleteDataTxt, Record2Delete_LT.TableCaption()));
            Record2Delete_LT.FindSet(true);
            repeat
                DialogMgt_LC.UpdateDialog(100);

                i += 1;
                if i mod GetCounter() = 0 then
                    Commit();  // commit periodically to avoid lock timeout during bulk delete

                Record2Delete2_LT := Record2Delete_LT;
                Record2Delete2_LT.Delete(true);
            until Record2Delete_LT.Next() = 0;
        end;

        Commit();  // commit final changes after archive deletion
    end;

    procedure INORDRSPArchive_DeleteOldData()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        Record2Delete2_LT: Record "BET FN IN ORDRSP Hdr Archive";
        Record2Delete_LT: Record "BET FN IN ORDRSP Hdr Archive";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        DeleteDate_L: Date;
        i: Integer;
        DeleteDataTxt: Label 'Table %1 - delete data', Comment = '%1';
    begin
        DeleteDate_L := EDISetup_LT.CalcDateArchiv_INORDRSP();
        if DeleteDate_L >= Today() then
            exit;

        Record2Delete_LT.Reset();
        Record2Delete_LT.SetCurrentKey(Record2Delete_LT."Date Archived");
        Record2Delete_LT.SetRange(Record2Delete_LT."Date Archived", 0D, DeleteDate_L);
        if not Record2Delete_LT.IsEmpty() then begin
            i := 1;
            DialogMgt_LC.OpenDialog(Record2Delete_LT.Count(), StrSubstNo(DeleteDataTxt, Record2Delete_LT.TableCaption()));
            Record2Delete_LT.FindSet(true);
            repeat
                DialogMgt_LC.UpdateDialog(100);

                i += 1;
                if i mod GetCounter() = 0 then
                    Commit();  // commit periodically to avoid lock timeout during bulk delete

                Record2Delete2_LT := Record2Delete_LT;
                Record2Delete2_LT.Delete(true);
            // Zeilen werden dadurch mit gelöscht
            until Record2Delete_LT.Next() = 0;
        end;

        Commit();  // commit final changes after archive deletion
    end;

    procedure INDESADVArchive_DeleteOldData()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        Record2Delete2_LT: Record "BET FN IN DESADV Header Arch";
        Record2Delete_LT: Record "BET FN IN DESADV Header Arch";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        DeleteDate_L: Date;
        i: Integer;
        DeleteDataTxt: Label 'Table %1 - delete data', Comment = '%1';
    begin
        DeleteDate_L := EDISetup_LT.CalcDateArchiv_INDESADV();
        if DeleteDate_L >= Today() then
            exit;

        Record2Delete_LT.Reset();
        Record2Delete_LT.SetCurrentKey(Record2Delete_LT."Date Archived");
        Record2Delete_LT.SetRange(Record2Delete_LT."Date Archived", 0D, DeleteDate_L);
        if not Record2Delete_LT.IsEmpty() then begin
            i := 1;
            DialogMgt_LC.OpenDialog(Record2Delete_LT.Count(), StrSubstNo(DeleteDataTxt, Record2Delete_LT.TableCaption()));
            Record2Delete_LT.FindSet(true);
            repeat
                DialogMgt_LC.UpdateDialog(100);

                i += 1;
                if i mod GetCounter() = 0 then
                    Commit();  // commit periodically to avoid lock timeout during bulk delete

                Record2Delete2_LT := Record2Delete_LT;
                Record2Delete2_LT.Delete(true);
            // Zeilen werden dadurch mit gelöscht
            until Record2Delete_LT.Next() = 0;
        end;

        Commit();  // commit final changes after archive deletion
    end;

    procedure INSLSRPTArchive_DeleteOldData()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        Record2Delete2_LT: Record "BET FN IN SLSRPT Header Arch";
        Record2Delete_LT: Record "BET FN IN SLSRPT Header Arch";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        DeleteDate_L: Date;
        i: Integer;
        DeleteDataTxt: Label 'Table %1 - delete data', Comment = '%1';
    begin
        DeleteDate_L := EDISetup_LT.CalcDateArchiv_INSLSRPT();
        if DeleteDate_L >= Today() then
            exit;

        Record2Delete_LT.Reset();
        Record2Delete_LT.SetCurrentKey(Record2Delete_LT."Date Archived");
        Record2Delete_LT.SetRange(Record2Delete_LT."Date Archived", 0D, DeleteDate_L);
        if not Record2Delete_LT.IsEmpty() then begin
            i := 1;
            DialogMgt_LC.OpenDialog(Record2Delete_LT.Count(), StrSubstNo(DeleteDataTxt, Record2Delete_LT.TableCaption()));
            Record2Delete_LT.FindSet(true);
            repeat
                DialogMgt_LC.UpdateDialog(100);

                i += 1;
                if i mod GetCounter() = 0 then
                    Commit();  // commit periodically to avoid lock timeout during bulk delete

                Record2Delete2_LT := Record2Delete_LT;
                Record2Delete2_LT.Delete(true);
            // Zeilen werden dadurch mit gelöscht
            until Record2Delete_LT.Next() = 0;
        end;

        Commit();  // commit final changes after archive deletion
    end;

    procedure ININVOICEArchive_DeleteOldData()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        Record2Delete2_LT: Record "BET FN IN INVOIC Header Arch";
        Record2Delete_LT: Record "BET FN IN INVOIC Header Arch";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        DeleteDate_L: Date;
        i: Integer;
        DeleteDataTxt: Label 'Table %1 - delete data', Comment = '%1';
    begin
        DeleteDate_L := EDISetup_LT.CalcDateArchiv_ININVOICE();
        if DeleteDate_L >= Today() then
            exit;

        Record2Delete_LT.Reset();
        Record2Delete_LT.SetCurrentKey(Record2Delete_LT."Date Archived");
        Record2Delete_LT.SetRange(Record2Delete_LT."Date Archived", 0D, DeleteDate_L);
        if not Record2Delete_LT.IsEmpty() then begin
            i := 1;
            DialogMgt_LC.OpenDialog(Record2Delete_LT.Count(), StrSubstNo(DeleteDataTxt, Record2Delete_LT.TableCaption()));
            Record2Delete_LT.FindSet(true);
            repeat
                DialogMgt_LC.UpdateDialog(100);

                i += 1;
                if i mod GetCounter() = 0 then
                    Commit();  // commit periodically to avoid lock timeout during bulk delete

                Record2Delete2_LT := Record2Delete_LT;
                Record2Delete2_LT.Delete(true);
            // Zeilen werden dadurch mit gelöscht (inkl. IN INVOICE Header Ext. Archiv)
            until Record2Delete_LT.Next() = 0;
        end;

        Commit();  // commit final changes after archive deletion
    end;

    procedure ININVRPTArchive_DeleteOldData()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        Record2Delete2_LT: Record "BET FN IN INVRPT Header Arch";
        Record2Delete_LT: Record "BET FN IN INVRPT Header Arch";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        DeleteDate_L: Date;
        i: Integer;
        DeleteDataTxt: Label 'Table %1 - delete data', Comment = '%1';
    begin
        DeleteDate_L := EDISetup_LT.CalcDateArchiv_INSINVRPT();
        if DeleteDate_L >= Today() then
            exit;

        Record2Delete_LT.Reset();
        Record2Delete_LT.SetCurrentKey(Record2Delete_LT."Date Archived");
        Record2Delete_LT.SetRange(Record2Delete_LT."Date Archived", 0D, DeleteDate_L);
        if not Record2Delete_LT.IsEmpty() then begin
            i := 1;
            DialogMgt_LC.OpenDialog(Record2Delete_LT.Count(), StrSubstNo(DeleteDataTxt, Record2Delete_LT.TableCaption()));
            Record2Delete_LT.FindSet(true);
            repeat
                DialogMgt_LC.UpdateDialog(100);

                i += 1;
                if i mod GetCounter() = 0 then
                    Commit();  // commit periodically to avoid lock timeout during bulk delete

                Record2Delete2_LT := Record2Delete_LT;
                Record2Delete2_LT.Delete(true);
            // Zeilen werden dadurch mit gelöscht (inkl. IN INVOICE Header Ext. Archiv)
            until Record2Delete_LT.Next() = 0;
        end;

        Commit();  // commit final changes after archive deletion
    end;

    procedure INORDERSArchive_DeleteOldData()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        Record2Delete2_LT: Record "BET FN IN ORDERS Header Arch";
        Record2Delete_LT: Record "BET FN IN ORDERS Header Arch";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        DeleteDate_L: Date;
        i: Integer;
        DeleteDataTxt: Label 'Table %1 - delete data', Comment = '%1';
    begin
        DeleteDate_L := EDISetup_LT.CalcDateArchiv_INORDERS();
        if DeleteDate_L >= Today() then
            exit;

        Record2Delete_LT.Reset();
        Record2Delete_LT.SetCurrentKey(Record2Delete_LT."Date Archived");
        Record2Delete_LT.SetRange(Record2Delete_LT."Date Archived", 0D, DeleteDate_L);
        if not Record2Delete_LT.IsEmpty() then begin
            i := 1;
            DialogMgt_LC.OpenDialog(Record2Delete_LT.Count(), StrSubstNo(DeleteDataTxt, Record2Delete_LT.TableCaption()));
            Record2Delete_LT.FindSet(true);
            repeat
                DialogMgt_LC.UpdateDialog(100);

                i += 1;
                if i mod GetCounter() = 0 then
                    Commit();  // commit periodically to avoid lock timeout during bulk delete

                Record2Delete2_LT := Record2Delete_LT;
                Record2Delete2_LT.Delete(true);
            // Zeilen werden dadurch mit gelöscht
            until Record2Delete_LT.Next() = 0;
        end;

        Commit();  // commit final changes after archive deletion
    end;

    local procedure GetCounter(): Integer
    begin
        exit(10);
    end;
}