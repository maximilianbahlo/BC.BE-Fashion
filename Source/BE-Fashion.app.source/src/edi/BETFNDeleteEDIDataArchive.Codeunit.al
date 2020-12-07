/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5079471 "BET FN Delete EDI Data Archive"
{
    // BEDAV FL 09.02.17 - Objekt NEU
    // beterna BL 16.03.2017 - OnRun Trigger, INORDERSArchive_DeleteOldData (#857)


    trigger OnRun()
    begin
        //beterna BL 16.03.2017 ...
        INPRICATArchive_DeleteOldData();
        INORDRSPArchive_DeleteOldData();
        INDESADVArchive_DeleteOldData();
        INREMADVArchive_DeleteOldData();
        INSLSRPTArchive_DeleteOldData();
        ININVOICEArchive_DeleteOldData();
        ININVRPTArchive_DeleteOldData();
        INORDERSArchive_DeleteOldData();

        EDIErrorCodesArchive_DeleteOldData();
        //... beterna BL 16.03.2017
    end;

    [Scope('OnPrem')]
    procedure EDIErrorCodesArchive_DeleteOldData()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        Record2Delete_LT: Record "BET FN EDI Error Codes  Arch";
        Record2Delete2_LT: Record "BET FN EDI Error Codes  Arch";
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
            Record2Delete_LT.FindSet(true, false);
            repeat
                DialogMgt_LC.UpdateDialog(100);

                i += 1;
                if i mod GetCounter() = 0 then
                    Commit();

                Record2Delete2_LT := Record2Delete_LT;
                Record2Delete2_LT.Delete(true);
            until Record2Delete_LT.Next() = 0;
        end;


        Commit();
    end;

    [Scope('OnPrem')]
    procedure INPRICATArchive_DeleteOldData()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        Record2Delete_LT: Record "BET FN IN PRICAT Line Archive";
        Record2Delete2_LT: Record "BET FN IN PRICAT Line Archive";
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
            Record2Delete_LT.FindSet(true, false);
            repeat
                DialogMgt_LC.UpdateDialog(100);

                i += 1;
                if i mod GetCounter() = 0 then
                    Commit();

                Record2Delete2_LT := Record2Delete_LT;
                Record2Delete2_LT.Delete(true);
            until Record2Delete_LT.Next() = 0;
        end;


        Commit();
    end;

    [Scope('OnPrem')]
    procedure INORDRSPArchive_DeleteOldData()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        Record2Delete_LT: Record "BET FN IN ORDRSP Hdr Archive";
        Record2Delete2_LT: Record "BET FN IN ORDRSP Hdr Archive";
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
            Record2Delete_LT.FindSet(true, false);
            repeat
                DialogMgt_LC.UpdateDialog(100);

                i += 1;
                if i mod GetCounter() = 0 then
                    Commit();

                Record2Delete2_LT := Record2Delete_LT;
                Record2Delete2_LT.Delete(true);
            // Zeilen werden dadurch mit gelöscht
            until Record2Delete_LT.Next() = 0;
        end;


        Commit();
    end;

    [Scope('OnPrem')]
    procedure INDESADVArchive_DeleteOldData()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        Record2Delete_LT: Record "BET FN IN DESADV Header Arch";
        Record2Delete2_LT: Record "BET FN IN DESADV Header Arch";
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
            Record2Delete_LT.FindSet(true, false);
            repeat
                DialogMgt_LC.UpdateDialog(100);

                i += 1;
                if i mod GetCounter() = 0 then
                    Commit();

                Record2Delete2_LT := Record2Delete_LT;
                Record2Delete2_LT.Delete(true);
            // Zeilen werden dadurch mit gelöscht
            until Record2Delete_LT.Next() = 0;
        end;


        Commit();
    end;

    [Scope('OnPrem')]
    procedure INREMADVArchive_DeleteOldData()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        Record2Delete_LT: Record "BET FN IN REMADV Header Arch";
        Record2Delete2_LT: Record "BET FN IN REMADV Header Arch";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        DeleteDate_L: Date;
        i: Integer;
        DeleteDataTxt: Label 'Table %1 - delete data', Comment = '%1';
    begin
        DeleteDate_L := EDISetup_LT.CalcDateArchiv_INREMADV();
        if DeleteDate_L >= Today() then
            exit;

        Record2Delete_LT.Reset();
        Record2Delete_LT.SetCurrentKey(Record2Delete_LT."Date Archived");
        Record2Delete_LT.SetRange(Record2Delete_LT."Date Archived", 0D, DeleteDate_L);
        if not Record2Delete_LT.IsEmpty() then begin
            i := 1;
            DialogMgt_LC.OpenDialog(Record2Delete_LT.Count(), StrSubstNo(DeleteDataTxt, Record2Delete_LT.TableCaption()));
            Record2Delete_LT.FindSet(true, false);
            repeat
                DialogMgt_LC.UpdateDialog(100);

                i += 1;
                if i mod GetCounter() = 0 then
                    Commit();

                Record2Delete2_LT := Record2Delete_LT;
                Record2Delete2_LT.Delete(true);
            // Zeilen werden dadurch mit gelöscht
            until Record2Delete_LT.Next() = 0;
        end;


        Commit();
    end;

    [Scope('OnPrem')]
    procedure INSLSRPTArchive_DeleteOldData()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        Record2Delete_LT: Record "BET FN IN SLSRPT Header Arch";
        Record2Delete2_LT: Record "BET FN IN SLSRPT Header Arch";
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
            Record2Delete_LT.FindSet(true, false);
            repeat
                DialogMgt_LC.UpdateDialog(100);

                i += 1;
                if i mod GetCounter() = 0 then
                    Commit();

                Record2Delete2_LT := Record2Delete_LT;
                Record2Delete2_LT.Delete(true);
            // Zeilen werden dadurch mit gelöscht
            until Record2Delete_LT.Next() = 0;
        end;


        Commit();
    end;

    [Scope('OnPrem')]
    procedure ININVOICEArchive_DeleteOldData()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        Record2Delete_LT: Record "BET FN IN INVOIC Header Arch";
        Record2Delete2_LT: Record "BET FN IN INVOIC Header Arch";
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
            Record2Delete_LT.FindSet(true, false);
            repeat
                DialogMgt_LC.UpdateDialog(100);

                i += 1;
                if i mod GetCounter() = 0 then
                    Commit();

                Record2Delete2_LT := Record2Delete_LT;
                Record2Delete2_LT.Delete(true);
            // Zeilen werden dadurch mit gelöscht (inkl. IN INVOICE Header Ext. Archiv)
            until Record2Delete_LT.Next() = 0;
        end;


        Commit();
    end;

    [Scope('OnPrem')]
    procedure ININVRPTArchive_DeleteOldData()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        Record2Delete_LT: Record "BET FN IN INVRPT Header Arch";
        Record2Delete2_LT: Record "BET FN IN INVRPT Header Arch";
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
            Record2Delete_LT.FindSet(true, false);
            repeat
                DialogMgt_LC.UpdateDialog(100);

                i += 1;
                if i mod GetCounter() = 0 then
                    Commit();

                Record2Delete2_LT := Record2Delete_LT;
                Record2Delete2_LT.Delete(true);
            // Zeilen werden dadurch mit gelöscht (inkl. IN INVOICE Header Ext. Archiv)
            until Record2Delete_LT.Next() = 0;
        end;


        Commit();
    end;

    [Scope('OnPrem')]
    procedure INORDERSArchive_DeleteOldData()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        Record2Delete_LT: Record "BET FN IN ORDERS Header Arch";
        Record2Delete2_LT: Record "BET FN IN ORDERS Header Arch";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        DeleteDate_L: Date;
        i: Integer;
        DeleteDataTxt: Label 'Table %1 - delete data', Comment = '%1';
    begin
        // beterna BL 16.03.2017 ...
        DeleteDate_L := EDISetup_LT.CalcDateArchiv_INORDERS();
        if DeleteDate_L >= Today() then
            exit;

        Record2Delete_LT.Reset();
        Record2Delete_LT.SetCurrentKey(Record2Delete_LT."Date Archived");
        Record2Delete_LT.SetRange(Record2Delete_LT."Date Archived", 0D, DeleteDate_L);
        if not Record2Delete_LT.IsEmpty() then begin
            i := 1;
            DialogMgt_LC.OpenDialog(Record2Delete_LT.Count(), StrSubstNo(DeleteDataTxt, Record2Delete_LT.TableCaption()));
            Record2Delete_LT.FindSet(true, false);
            repeat
                DialogMgt_LC.UpdateDialog(100);

                i += 1;
                if i mod GetCounter() = 0 then
                    Commit();

                Record2Delete2_LT := Record2Delete_LT;
                Record2Delete2_LT.Delete(true);
            // Zeilen werden dadurch mit gelöscht
            until Record2Delete_LT.Next() = 0;
        end;


        Commit();
        // ... beterna BL 16.03.2017
    end;

    local procedure GetCounter(): Integer
    begin
        exit(10);
    end;
}

