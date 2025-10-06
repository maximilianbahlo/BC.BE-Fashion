/// <summary>
///
/// Modules: [edi]
/// </summary>
codeunit 5079459 "BET FN EDI Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN EDI Brand Conversion" = rm,
                              tabledata "BET FN EDI Colour Conversion" = rm,
                              tabledata "BET FN EDI Error Codes" = r,
                              tabledata "BET FN EDI Error Codes  Arch" = rmi,
                              tabledata "BET FN EDI Error Codes Assgd" = rid,
                              tabledata "BET FN EDI Error Codes Setup" = r,
                              tabledata "BET FN EDI Event Journal" = rim,
                              tabledata "BET FN EDI Item Category Con" = rm,
                              tabledata "BET FN EDI Partner" = r,
                              tabledata "BET FN EDI Season Conversion" = rm,
                              tabledata "BET FN EDI Setup" = r,
                              tabledata "BET FN EDI Size Conversion" = rm,
                              tabledata "BET FN GLN Participants" = r,
                              tabledata "BET FN IN DESADV Header" = rmid,
                              tabledata "BET FN IN DESADV Header Arch" = rmi,
                              tabledata "BET FN IN DESADV Line" = rmid,
                              tabledata "BET FN IN DESADV Line Arch" = rmi,
                              tabledata "BET FN IN INVOIC Hdr Ext Arch" = rmi,
                              tabledata "BET FN IN INVOIC Header" = rmid,
                              tabledata "BET FN IN INVOIC Header Arch" = rmi,
                              tabledata "BET FN IN INVOIC Header Ext" = rmid,
                              tabledata "BET FN IN INVOIC Line" = rmid,
                              tabledata "BET FN IN INVOIC Line Archive" = rmi,
                              tabledata "BET FN IN INVRPT Header" = rmid,
                              tabledata "BET FN IN INVRPT Header Arch" = rmi,
                              tabledata "BET FN IN INVRPT Line" = rmid,
                              tabledata "BET FN IN INVRPT Line Archive" = rmi,
                              tabledata "BET FN IN ORDERS Header" = rmid,
                              tabledata "BET FN IN ORDERS Header Arch" = rmi,
                              tabledata "BET FN IN Orders Line" = rmid,
                              tabledata "BET FN IN ORDERS Line Archive2" = rmi,
                              tabledata "BET FN IN ORDRSP Hdr Archive" = rmi,
                              tabledata "BET FN IN ORDRSP Header" = rmid,
                              tabledata "BET FN IN ORDRSP Line" = rmid,
                              tabledata "BET FN IN ORDRSP Line Archive" = rmi,
                              tabledata "BET FN IN PRICAT Header" = rmid,
                              tabledata "BET FN IN PRICAT Line" = rmid,
                              tabledata "BET FN IN PRICAT Line Archive" = rmi,
                              tabledata "BET FN IN SLSRPT Header" = rmid,
                              tabledata "BET FN IN SLSRPT Header Arch" = rmi,
                              tabledata "BET FN IN SLSRPT Line" = rmid,
                              tabledata "BET FN IN SLSRPT Line Archive" = rmi,
                              tabledata "BET FN OUT DESADV Line" = r,
                              tabledata "BET FN OUT ORDRSP Line" = r,
                              tabledata "Company Information" = r,
                              tabledata "Country/Region" = r,
                              tabledata "Currency" = r,
                              tabledata "Currency Exchange Rate" = r,
                              tabledata "Customer" = r,
                              tabledata "Gen. Business Posting Group" = r,
                              tabledata "General Ledger Setup" = r,
                              tabledata "Item Reference" = r,
                              tabledata "Purch. Rcpt. Line" = r,
                              tabledata "Unit of Measure" = r,
                              tabledata "VAT Business Posting Group" = r,
                              tabledata "Vendor" = r;

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        SkipError_G: Boolean;
        SkipGetStamp_G: Boolean;
        CouldNotFindGlnErr: Label 'Could not find GLN for internal participant no. %1, type %2 %3.', Comment = '%1 %2 %3';
        CouldNotFindUniqueGlnErr: Label 'Could not find unique GLN for internal participant no. %1, type %2 %3.', Comment = '%1 %2 %3';
        CouldNotFindInternalParticipantNoErr: Label 'Could not find internal Participant No for GLN %1 and Type %2.', Comment = '%1 %2';
        NoInternalParticipantForGlnErr: Label 'For GLN %1 there is no internal Participant No. for %2.', Comment = '%1 %2';
        NoInternalParticipantNoForGlnErr: Label 'For GLN %1 there is no internal Participant No. for %2.', Comment = '%1 %2';

    /// <summary>
    /// Add a BOM at the beginning of utf8 files.
    /// </summary>
    /// <param name="Line"></param>
    procedure AddBOM(var Line: Text)
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        CharBuffer: Char;
    begin
        BETFNEDISetup.Get();
        if BETFNEDISetup."ExportFileEncoding" <> BETFNEDISetup."ExportFileEncoding"::"UTF-8" then
            exit;

        if Line[1] = 65279 then
            exit;

        CharBuffer := 65279;
        Line := Format(CharBuffer) + Line;
    end;


    /// <summary>
    /// Moves a processed file to the archive directory.
    /// </summary>
    /// <param name="FullFileName">Full path of the file to be archived.</param>
    [Obsolete('#38725: use ArchiveEDIFile instead', '26.4')]
    procedure ArchiveFile(FullFileName: Text[2048])
    var
        BETFNEDIStorage: Interface "BET FN EDI Storage";
    begin
        this.GetHandler(BETFNEDIStorage);
        BETFNEDIStorage.ArchiveFile(FullFileName);
    end;

    procedure ArchiveEDIFile(var FullFileName: Text[2048])
    var
        BETFNEDIStorage: Interface "BET FN EDI Storage";
    begin
        this.GetHandler(BETFNEDIStorage);
        BETFNEDIStorage.ArchiveFile(FullFileName);
    end;

    procedure CalcCurrencyFactorPrice(EdiPartnerCode_P: Code[10]; CurrencyCode_P: Code[10]; Date_P: Date; CurrencyFactor_P: Decimal; DirectUnitCost_P: Decimal) DirectUnitCost_RP: Decimal
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
        CurrencyExchangeRate_LT: Record "Currency Exchange Rate";
    begin
        // Rechnet den EK-Preis aus EDI Belegen in die entsprechende Währung um ...

        DirectUnitCost_RP := DirectUnitCost_P;

        if CurrencyCode_P = '' then
            exit(DirectUnitCost_RP);

        if EDIPartner_LT.Get(EdiPartnerCode_P) and
           (EDIPartner_LT."Create Documents LCY")
        then begin
            DirectUnitCost_RP := CurrencyExchangeRate_LT.ExchangeAmtFCYToLCY(Date_P, CurrencyCode_P, DirectUnitCost_P, CurrencyFactor_P);
            exit(DirectUnitCost_RP);
        end;

        exit(DirectUnitCost_RP);
    end;

    procedure CheckCustomerForOrderImport(Customer_PT: Record Customer; IsBilltoCustomer_P: Boolean; SourceType_P: Integer; SourceNo_P: Code[20]; SourceLineNo_P: Integer): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        GenBusinessPostingGroup_LT: Record "Gen. Business Posting Group";
        GLSetup_LT: Record "General Ledger Setup";
        VATBusinessPostingGroup_LT: Record "VAT Business Posting Group";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        HasAtLeastOneError_L: Boolean;
        CustomerBlockedForOrderTakingErr: Label 'Customer %1 is blocked for order taking.', Comment = '%1';
        IsEmptyOrWrongErr: Label '%1 in %2 %3 is empty or wrong', Comment = '%1 %2 %3';
        ErrorText_L: Text;
        IsHandled: Boolean;
    begin
        this.OnBeforeCheckCustomerForOrderImport(Customer_PT, IsBilltoCustomer_P, SourceType_P, SourceNo_P, SourceLineNo_P, HasAtLeastOneError_L, IsHandled);
        if IsHandled then
            exit(not HasAtLeastOneError_L);
        EDIErrorCodesSetup_LT.Get();

        if Customer_PT.Blocked in [Customer_PT.Blocked::Ship, Customer_PT.Blocked::Invoice, Customer_PT.Blocked::All] then begin
            ErrorText_L := StrSubstNo(CustomerBlockedForOrderTakingErr, Customer_PT."No.");
            EDIMgt_LC.CreateAssignedErrorCode(SourceType_P, SourceNo_P, SourceLineNo_P, EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
            HasAtLeastOneError_L := true;
        end;

        //Teste Debitorenpreisegruppe und Zahlugnsbedingung
        if IsBilltoCustomer_P then begin
            if Customer_PT."Customer Price Group" = '' then begin
                ErrorText_L := StrSubstNo(IsEmptyOrWrongErr, Customer_PT.FieldCaption("Customer Price Group"), Customer_PT.TableCaption(), Customer_PT."No.");
                EDIMgt_LC.CreateAssignedErrorCode(SourceType_P, SourceNo_P, SourceLineNo_P, EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
                HasAtLeastOneError_L := true;
            end;
            if Customer_PT."Payment Terms Code" = '' then begin
                ErrorText_L := StrSubstNo(IsEmptyOrWrongErr, Customer_PT.FieldCaption("Payment Terms Code"), Customer_PT.TableCaption(), Customer_PT."No.");
                EDIMgt_LC.CreateAssignedErrorCode(SourceType_P, SourceNo_P, SourceLineNo_P, EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
                HasAtLeastOneError_L := true;
            end;
        end;

        //Teste Buchungsgruppen
        GLSetup_LT.Get();
        if (GLSetup_LT."Bill-to/Sell-to VAT Calc." = GLSetup_LT."Bill-to/Sell-to VAT Calc."::"Bill-to/Pay-to No.")
          or not IsBilltoCustomer_P
        then begin
            if (Customer_PT."Gen. Bus. Posting Group" = '')
               or (not GenBusinessPostingGroup_LT.Get(Customer_PT."Gen. Bus. Posting Group"))
            then begin
                ErrorText_L := StrSubstNo(IsEmptyOrWrongErr, Customer_PT.FieldCaption("Gen. Bus. Posting Group"),
                                          Customer_PT.TableCaption(), Customer_PT."No.");
                EDIMgt_LC.CreateAssignedErrorCode(SourceType_P, SourceNo_P, SourceLineNo_P, EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
                HasAtLeastOneError_L := true;
            end;
            if (Customer_PT."VAT Bus. Posting Group" = '')
               or (not VATBusinessPostingGroup_LT.Get(Customer_PT."VAT Bus. Posting Group"))
            then begin
                ErrorText_L := StrSubstNo(IsEmptyOrWrongErr, Customer_PT.FieldCaption("VAT Bus. Posting Group"),
                                          Customer_PT.TableCaption(), Customer_PT."No.");
                EDIMgt_LC.CreateAssignedErrorCode(SourceType_P, SourceNo_P, SourceLineNo_P, EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
                HasAtLeastOneError_L := true;
            end;
        end;

        this.OnAfterCheckCustomerForOrderImport(Customer_PT, IsBilltoCustomer_P, SourceType_P, SourceNo_P, SourceLineNo_P, HasAtLeastOneError_L);
        exit(not HasAtLeastOneError_L);
    end;

    procedure CheckFields(var RecRef_PTR: RecordRef; FieldNo_P: Integer; FieldNoHasError_P: Integer; SourceType_P: Integer; SourceNo_P: Code[20]; SourceLineNo_P: Integer; ErrorCode_P: Code[10]; ErrorText_P: Text; FieldCaption_P: Text)
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        FieldRef_LFR: FieldRef;
        ErrorCode_L: Code[10];
        FieldIsEmptyErr: Label 'Field %1 is empty.', Comment = '%1';
        ErrorText_L: Text;
        Value_L: Text;
    begin
        // Prüft für ein RecRef, ob ein bestimmtes Feld leer ist oder nicht, bei leer würde ein Fehlercode geschrieben werden

        EDIErrorCodesSetup_LT.Get();

        ErrorCode_L := ErrorCode_P;
        ErrorText_L := ErrorText_P;

        if ErrorCode_L = '' then
            ErrorCode_L := EDIErrorCodesSetup_LT."Default Error Code";

        if ErrorText_L = '' then
            ErrorText_L := StrSubstNo(FieldIsEmptyErr, FieldCaption_P);

        Value_L := Format(RecRef_PTR.Field(FieldNo_P));
        FieldRef_LFR := RecRef_PTR.Field(FieldNoHasError_P);

        if Value_L = '' then begin
            FieldRef_LFR.Validate(true);
            this.CreateAssignedErrorCode(SourceType_P, SourceNo_P, SourceLineNo_P, ErrorCode_L, ErrorText_L, FieldCaption_P);
        end;
    end;

    procedure CheckStorageConnection(): Boolean
    var
        BETFNEDIStorage: Interface "BET FN EDI Storage";
    begin
        this.GetHandler(BETFNEDIStorage);
        exit(BETFNEDIStorage.CheckStorageConnection());
    end;

    procedure DeleteABSStorageConnection()
    var
        BETFNEDIAzBlobStorage: Codeunit "BET FN EDI Az Blob Storage";
    begin
        BETFNEDIAzBlobStorage.DeleteABSStorageConnection();
    end;

    procedure CheckProcess(var ErrorText_P: Text; TableID_P: Integer): Boolean
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        NoValidInputErr: Label 'No valid Input. Cannot process this type of message.';
        ValueForXIsYErr: Label 'Value for %1 is %3 in %2.', Comment = '%1 %2 %3';
    begin
        EDISetup_LT.Get();

        case TableID_P of
            Database::"BET FN IN PRICAT Line":
                if not EDISetup_LT."Process IN PRICAT" then begin
                    ErrorText_P := StrSubstNo(ValueForXIsYErr, EDISetup_LT.FieldCaption("Process IN PRICAT"), EDISetup_LT.TableCaption(), EDISetup_LT."Process IN PRICAT");
                    exit(false);
                end;
            Database::"BET FN IN ORDRSP Header":
                if not EDISetup_LT."Process IN ORDRSP" then begin
                    ErrorText_P := StrSubstNo(ValueForXIsYErr, EDISetup_LT.FieldCaption("Process IN ORDRSP"), EDISetup_LT.TableCaption(), EDISetup_LT."Process IN ORDRSP");
                    exit(false);
                end;
            Database::"BET FN IN DESADV Header":
                if not EDISetup_LT."Process IN DESADV" then begin
                    ErrorText_P := StrSubstNo(ValueForXIsYErr, EDISetup_LT.FieldCaption("Process IN DESADV"), EDISetup_LT.TableCaption(), EDISetup_LT."Process IN DESADV");
                    exit(false);
                end;
            Database::"BET FN IN INVOIC Header":
                if not EDISetup_LT."Process IN INVOIC" then begin
                    ErrorText_P := StrSubstNo(ValueForXIsYErr, EDISetup_LT.FieldCaption("Process IN INVOIC"), EDISetup_LT.TableCaption(), EDISetup_LT."Process IN INVOIC");
                    exit(false);
                end;
            Database::"BET FN IN SLSRPT Header":
                if not EDISetup_LT."Process IN SLSRPT" then begin
                    ErrorText_P := StrSubstNo(ValueForXIsYErr, EDISetup_LT.FieldCaption("Process IN SLSRPT"), EDISetup_LT.TableCaption(), EDISetup_LT."Process IN SLSRPT");
                    exit(false);
                end;
#pragma warning disable AL0432
            Database::"BET FN IN REMADV Header":
                if not EDISetup_LT."Process IN REMADV" then begin
                    ErrorText_P := StrSubstNo(ValueForXIsYErr, EDISetup_LT.FieldCaption("Process IN REMADV"), EDISetup_LT.TableCaption(), EDISetup_LT."Process IN REMADV");
                    exit(false);
                end;
#pragma warning restore AL0432
            Database::"BET FN IN INVRPT Header":
                if not EDISetup_LT."Process IN INVRPT" then begin
                    ErrorText_P := StrSubstNo(ValueForXIsYErr, EDISetup_LT.FieldCaption("Process IN INVRPT"), EDISetup_LT.TableCaption(), EDISetup_LT."Process IN INVRPT");
                    exit(false);
                end;
            Database::"BET FN IN ORDERS Header":
                if not EDISetup_LT."Process IN ORDERS" then begin
                    ErrorText_P := StrSubstNo(ValueForXIsYErr, EDISetup_LT.FieldCaption("Process IN ORDERS"), EDISetup_LT.TableCaption(), EDISetup_LT."Process IN ORDERS");
                    exit(false);
                end;
            else begin
                ErrorText_P := NoValidInputErr;
                exit(false);
            end;

        end;

        exit(true);
    end;

    procedure CheckSummarizedExportPerReceiverID(TableID_P: Integer): Boolean
    var
        EDISetup_LT: Record "BET FN EDI Setup";
    begin
        EDISetup_LT.Get();
        exit(EDISetup_LT."Summarize OUT Documents");
    end;

    procedure CheckVendorBlockedChecked(VendorNo_P: Code[20]; var ErrorText_P: Text): Boolean
    var
        Vendor_LT: Record Vendor;
        ValueMustBeErr: Label 'The Vendor %1 - %2 is %3 = %4. The value must be %3 = %5 or %3 = %6.', Comment = '%1 %2 %3 %4 %5 %6';
        VendorNoDoesNotExistErr: Label 'Vendor No. %1 does not exist.', Comment = '%1';
        Return: Boolean;
        IsHandled: Boolean;
    begin
        this.OnBeforeCheckVendorBlockedChecked(VendorNo_P, ErrorText_P, Return, IsHandled);
        if IsHandled then
            exit(Return);
        ErrorText_P := '';

        if Vendor_LT.Get(VendorNo_P) then begin
            if (Vendor_LT.Blocked = Vendor_LT.Blocked::All) then begin
                ErrorText_P := StrSubstNo(ValueMustBeErr, Vendor_LT."No.", Vendor_LT.Name, Vendor_LT.FieldCaption(Blocked), Vendor_LT.Blocked, Vendor_LT.Blocked::Payment, Vendor_LT.Blocked::" ");
                exit(false);
            end;
        end else begin
            ErrorText_P := StrSubstNo(VendorNoDoesNotExistErr, VendorNo_P);
            exit(false);
        end;

        exit(true);
    end;

    procedure ClearAssignedErrorCodes(SourceType_P: Integer; SourceNo_P: Code[20]; SourceLineNo_P: Integer)
    var
        EDIErrorCodesAssigned_LT: Record "BET FN EDI Error Codes Assgd";
    begin
        EDIErrorCodesAssigned_LT.Reset();
        EDIErrorCodesAssigned_LT.SetRange("Source Type", SourceType_P);
        EDIErrorCodesAssigned_LT.SetRange("Source No.", SourceNo_P);
        EDIErrorCodesAssigned_LT.SetRange("Source Line No.", SourceLineNo_P);
        if not EDIErrorCodesAssigned_LT.IsEmpty() then
            EDIErrorCodesAssigned_LT.DeleteAll(true);
    end;

    procedure ConvertEDIDate(EDIDateString: Text[8]): Date
    var
        Day, Month, Year : Integer;
    begin
        if EDIDateString = '' then
            exit;

        if Evaluate(Year, CopyStr(EDIDateString, 1, 4)) and Evaluate(Month, CopyStr(EDIDateString, 5, 2))
        and Evaluate(Day, CopyStr(EDIDateString, 7, 2)) then
            exit(DMY2Date(Day, Month, Year));
    end;

    [Obsolete('#32318 Pending removal - Parameter and return value length 17/18 -> inf and cut in Code ==> replaced by procedure ConvertEDIPrice', '24.2')]
    procedure ConvertEDIPrice(EDIPriceString_P: Text[17]): Text[18]
    var
        IntBuffer: Integer;
    begin
#pragma warning disable AA0139
        exit(this.ConvertEDIPrice(EDIPriceString_P, 0));
#pragma warning restore AA0139
    end;

    procedure ConvertEDIPrice(EDIPriceString: Text; CutToLength: Integer): Text
    var
        IntBuffer: Integer;
        IsHandled: Boolean;
    begin
        OnBeforeConvertEDIPrice(EDIPriceString, CutToLength, IsHandled);
        if IsHandled then
            exit(EDIPriceString);
        if CutToLength > 0 then
            EDIPriceString := CopyStr(EDIPriceString, 1, CutToLength);
        EDIPriceString := DelChr(EDIPriceString, '<', '0');
        if StrLen(EDIPriceString) = 0 then
            exit('0');

        if Evaluate(IntBuffer, EDIPriceString) then
            exit(Format(IntBuffer / 100))
        else
            exit(EDIPriceString);
    end;

    procedure ConvertEDIQuantity(EDISignedQuantityString_P: Text[15]): Text[15]
    begin
        case CopyStr(EDISignedQuantityString_P, StrLen(EDISignedQuantityString_P)) of
            '-':
                exit('-' + CopyStr(EDISignedQuantityString_P, 1, StrLen(EDISignedQuantityString_P) - 1));

            '+':
                exit(CopyStr(CopyStr(EDISignedQuantityString_P, 1, StrLen(EDISignedQuantityString_P) - 1), 1, 15));

            else
                exit(EDISignedQuantityString_P);
        end;
    end;

    procedure ConvertEDIWeight(EDIWeightString_P: Text): Text
    begin
        // konvertiert eine Gewichtsstring in einen Dezimal-Text-Variable
        EDIWeightString_P := DelChr(EDIWeightString_P, '<', '0');
        case true of
            StrLen(EDIWeightString_P) = 0:
                exit('0');
            StrLen(EDIWeightString_P) = 1:
                exit('0,00' + EDIWeightString_P);
            StrLen(EDIWeightString_P) = 2:
                exit('0,0' + EDIWeightString_P);
            StrLen(EDIWeightString_P) = 3:
                exit('0' + ',' + EDIWeightString_P);
            StrLen(EDIWeightString_P) > 3:
                exit(CopyStr(EDIWeightString_P, 1, StrLen(EDIWeightString_P) - 3) + ',' + CopyStr(EDIWeightString_P, StrLen(EDIWeightString_P) - 2, 3));
        end;
    end;

    procedure ConvertInternalBoolean(InternalBoolean_P: Boolean): Text[1]
    begin
        if InternalBoolean_P then
            exit('J')
        else
            exit('N');
    end;

    procedure ConvertInternalDate(InternalDate_P: Date): Text[8]
    var
        InternalDateBuffer: Text;
    begin
        if InternalDate_P <> 0D then begin
            InternalDateBuffer := Format(Date2DMY(InternalDate_P, 3)) +
                  this.PadStringfromLeft(Format(Date2DMY(InternalDate_P, 2)), '0', 2) +
                  this.PadStringfromLeft(Format(Date2DMY(InternalDate_P, 1)), '0', 2);
            exit(CopyStr(InternalDateBuffer, 1, 8));
        end
        else
            exit('');
    end;

    procedure ConvertInternalPrice(InternalPrice_P: Decimal) Result: Text[30]
    var
        DecLength_L: Integer;
        Multiplicator_L: Integer;
        Filler_L: Text[2];
        IsHandled: Boolean;
    begin
        IsHandled := false;
        this.OnBeforeConvertInternalPrice(InternalPrice_P, Result, IsHandled);
        if IsHandled then
            exit;

        DecLength_L := StrLen(Format(InternalPrice_P)) - StrLen(Format(Round(InternalPrice_P, 1, '<'))) - 1;

        if (InternalPrice_P < 0) and (InternalPrice_P > -1) then
            DecLength_L := DecLength_L - 1;

        case DecLength_L of
            -1:
                begin
                    Multiplicator_L := 1;
                    DecLength_L := 2;
                    Filler_L := '00';
                end;
            1:
                begin
                    Multiplicator_L := 10;
                    DecLength_L := 2;
                    Filler_L := '0';
                end;
            2:
                Multiplicator_L := 100;
            else begin
                Multiplicator_L := 100;
                DecLength_L := DecLength_L + 1;
            end;
        end;

        exit(CopyStr(Format(InternalPrice_P * Multiplicator_L, 0, 1), 1,
          StrLen(Format(InternalPrice_P * Multiplicator_L, 0, 1)) - (DecLength_L - 2)) + Filler_L);
    end;

    procedure ConvertInternalQuantity(InternalSignedQuantity_P: Decimal): Text[30]
    begin
        if InternalSignedQuantity_P < 0 then
            exit(Format(Round(-InternalSignedQuantity_P, 1), 0, 1) + '-')
        else
            exit(Format(Round(InternalSignedQuantity_P, 1), 0, 1));
    end;

    procedure ConvertInternalWeight(InternalWeight_P: Decimal): Text[21]
    var
        DecLength_L: Integer;
        Multiplicator_L: Integer;
        Filler_L: Text[3];
    begin
        DecLength_L := StrLen(Format(InternalWeight_P)) - StrLen(Format(Round(InternalWeight_P, 1, '<'))) - 1;
        case DecLength_L of
            0:
                begin
                    Multiplicator_L := 1;
                    DecLength_L := 3;
                    Filler_L := '000';
                end;
            1:
                begin
                    Multiplicator_L := 10;
                    DecLength_L := 3;
                    Filler_L := '00';
                end;
            2:
                begin
                    Multiplicator_L := 100;
                    DecLength_L := 3;
                    Filler_L := '0';
                end;
            3:
                Multiplicator_L := 1000;
            else begin
                Multiplicator_L := 1000;
                DecLength_L := DecLength_L + 1;
            end;
        end;

        exit(CopyStr(Format(InternalWeight_P * Multiplicator_L, 0, 1), 1,
          StrLen(Format(InternalWeight_P * Multiplicator_L, 0, 1)) - (DecLength_L - 3)) + Filler_L);
    end;

    procedure ConvertOutCharacters2(var Line_P: Text)
    begin
        Line_P := ConvertStr(Line_P, 'Ä', '');
        Line_P := ConvertStr(Line_P, 'ä', 'õ');
        Line_P := ConvertStr(Line_P, 'Ö', 'Í');
        Line_P := ConvertStr(Line_P, 'ö', '÷');
        Line_P := ConvertStr(Line_P, 'Ü', 'œ');
        Line_P := ConvertStr(Line_P, 'ü', '³');
        Line_P := ConvertStr(Line_P, 'ß', '');
    end;

    procedure CreateAssignedErrorCode(SourceType_P: Integer; SourceNo_P: Code[20]; SourceLineNo_P: Integer; ErrorCode_P: Code[10]; ErrorText_P: Text; FieldCaption_P: Text)
    var
        EDIErrorCodes_LT: Record "BET FN EDI Error Codes";
        EDIErrorCodesAssigned_LT: Record "BET FN EDI Error Codes Assgd";
        NextEntryNo_L: Integer;
    begin
        EDIErrorCodesAssigned_LT.Reset();
        EDIErrorCodesAssigned_LT.SetRange("Source Type", SourceType_P);
        EDIErrorCodesAssigned_LT.SetRange("Source No.", SourceNo_P);
        EDIErrorCodesAssigned_LT.SetRange("Source Line No.", SourceLineNo_P);
        if EDIErrorCodesAssigned_LT.FindLast() then
            NextEntryNo_L := EDIErrorCodesAssigned_LT."Entry No."
        else
            NextEntryNo_L := 0;

        EDIErrorCodesAssigned_LT.Init();
        EDIErrorCodesAssigned_LT."Source Type" := SourceType_P;
        EDIErrorCodesAssigned_LT."Source No." := SourceNo_P;
        EDIErrorCodesAssigned_LT."Source Line No." := SourceLineNo_P;
        NextEntryNo_L := NextEntryNo_L + 1;
        EDIErrorCodesAssigned_LT."Entry No." := NextEntryNo_L;
        EDIErrorCodesAssigned_LT."Error Code" := ErrorCode_P;
        EDIErrorCodesAssigned_LT."Field Caption" := CopyStr(FieldCaption_P, 1, MaxStrLen(EDIErrorCodesAssigned_LT."Field Caption"));

        if ErrorText_P = '' then begin
            EDIErrorCodes_LT.Get(ErrorCode_P);
            EDIErrorCodesAssigned_LT."Error Description" := EDIErrorCodes_LT."Error Description";
        end else
            EDIErrorCodesAssigned_LT."Error Description" := CopyStr(ErrorText_P, 1, MaxStrLen(EDIErrorCodesAssigned_LT."Error Description"));

        EDIErrorCodesAssigned_LT.Insert();
    end;

    procedure CreateEventJournalEntry(var EDIEventJournal_PT: Record "BET FN EDI Event Journal"; Import_P: Boolean)
    begin
        EDIEventJournal_PT.Init();
        EDIEventJournal_PT."Event No." := '';
        EDIEventJournal_PT.Insert(true);
        EDIEventJournal_PT."Event Timestamp" := CurrentDateTime;
        if Import_P then
            EDIEventJournal_PT.EventType := EDIEventJournal_PT.EventType::Import
        else
            EDIEventJournal_PT.EventType := EDIEventJournal_PT.EventType::Export;

        EDIEventJournal_PT."Start Timestamp" := CurrentDateTime;
        EDIEventJournal_PT.Modify();
    end;

    procedure CreateEventJournalEntry2(var EDIEventJournal: Record "BET FN EDI Event Journal"; FullFileName: Text[2048]; Error: Boolean; ErrorText: Text; DocumentType: Integer; StartTime: Time)
    begin
        EDIEventJournal.Init();
        EDIEventJournal."Event No." := '';
        EDIEventJournal.Insert(true);
        EDIEventJournal."Event Timestamp" := CreateDateTime(Today(), StartTime);
        EDIEventJournal."Start Timestamp" := CreateDateTime(Today(), StartTime);

        if FullFileName <> '' then
            EDIEventJournal."File Name" := FullFileName;

        EDIEventJournal."Has Error" := Error;
        EDIEventJournal.ErrorText := CopyStr(ErrorText, 1, MaxStrLen(EDIEventJournal.ErrorText));
        EDIEventJournal."End Timestamp" := CurrentDateTime();

        // Setzt die Belegart auf den EDI Eventjournalposten
        EDIEventJournal."Document Type" := Enum::"BET FN EDI Ev. Jnl. Doc. Type".FromInteger(DocumentType);

        // procedure CreateEventJournalEntry2 is only used for exports
        EDIEventJournal.EventType := EDIEventJournal.EventType::Export;

        EDIEventJournal.Modify();
    end;

    procedure CreateLine(var RecRef_PTR: RecordRef; var Line_P: Text; StartFieldNo_P: Integer; EndFieldNo_P: Integer; ConstSeparator_P: Code[10]; AddBOM_P: Boolean; ConvertCharacters_P: Boolean): Boolean
    var
        OUTORDRSPLine: Record "BET FN OUT ORDRSP Line";
        OUTDESADVLine: Record "BET FN OUT DESADV Line";
        FieldRef_LFR: FieldRef;
        EventPubReturn: Boolean;
        IsHandled: Boolean;
        ColIndex_L, TempColIndex : Integer;
    begin
        this.OnBeforeCreateLine(RecRef_PTR, Line_P, StartFieldNo_P, EndFieldNo_P, ConstSeparator_P, AddBOM_P, ConvertCharacters_P, EventPubReturn, IsHandled);
        if IsHandled then
            exit(EventPubReturn);

        Line_P := '';

        if StartFieldNo_P = 0 then
            exit(false);

        for ColIndex_L := StartFieldNo_P to EndFieldNo_P do begin

            // quick fix for issue #38288
            if RecRef_PTR.Number = Database::"BET FN OUT ORDRSP Line" then begin
                if ColIndex_L = 1026 then begin  // Old Colour Description field
                    TempColIndex := ColIndex_L;
                    ColIndex_L := OUTORDRSPLine.FieldNo("Colour Descr."); // New Colour Description field
                end;
                if ColIndex_L = 1027 then begin // Old Item Description field
                    TempColIndex := ColIndex_L;
                    ColIndex_L := OUTORDRSPLine.FieldNo("Item Descr."); // New Item Description field 
                end;
            end;

            // quick fix for issue #38686
            if RecRef_PTR.Number = Database::"BET FN OUT DESADV Line" then begin
                if ColIndex_L = 1017 then begin  // Old Colour Description field
                    TempColIndex := ColIndex_L;
                    ColIndex_L := OUTDESADVLine.FieldNo("Colour Descr."); // New Colour Description field
                end;
                if ColIndex_L = 1018 then begin // Old Item Description field
                    TempColIndex := ColIndex_L;
                    ColIndex_L := OUTDESADVLine.FieldNo("Item Descr."); // New Item Description field 
                end;
            end;


            if RecRef_PTR.FieldExist(ColIndex_L) then begin
                IsHandled := false;
                OnBeforeCreateLineFieldWriteField(RecRef_PTR, Line_P, ColIndex_L, ConstSeparator_P, IsHandled);
                if not IsHandled then begin
                    FieldRef_LFR := RecRef_PTR.Field(ColIndex_L);
                    if (ColIndex_L < EndFieldNo_P)
                    or (IsNewField(RecRef_PTR.Number, ColIndex_L))
                     then
                        Line_P := Line_P + Format(FieldRef_LFR.Value()) + ConstSeparator_P
                    else
                        Line_P := Line_P + Format(FieldRef_LFR.Value());
                end;
            end;

            if IsNewField(RecRef_PTR.Number, ColIndex_L) then
                ColIndex_L := TempColIndex; // restore original column index
        end;

        if AddBOM_P then
            this.AddBOM(Line_P);

        if ConvertCharacters_P then
            this.ConvertOutCharacters2(Line_P);

        exit(true);
    end;

    /// <summary>
    /// quick fix for issue #38288, #38686
    /// </summary>
    /// <param name="DatabaseNo"></param>
    /// <param name="FieldNo"></param>
    /// <returns></returns>
    local procedure IsNewField(DatabaseNo: Integer; FieldNo: Integer): Boolean
    var
        OUTORDRSPLine: Record "BET FN OUT ORDRSP Line";
        OUTDESADVLine: Record "BET FN OUT DESADV Line";
    begin
        if DatabaseNo = Database::"BET FN OUT ORDRSP Line" then
            if (FieldNo = OUTORDRSPLine.FieldNo("Colour Descr.")) // quick fix for issue #38288
            or (FieldNo = OUTORDRSPLine.FieldNo("Item Descr.")) then
                exit(true);

        if DatabaseNo = Database::"BET FN OUT DESADV Line" then
            if (FieldNo = OUTDESADVLine.FieldNo("Colour Descr.")) // quick fix for issue #38288
            or (FieldNo = OUTDESADVLine.FieldNo("Item Descr.")) then
                exit(true);

        exit(false);
    end;

    procedure CreateSizeString(SizeRunCode_P: Code[10]; SizeCode_P: Code[10]): Text[35]
    begin
        exit(SizeRunCode_P + ' ' + SizeCode_P);
    end;

    procedure DirectoryExists(Path: Text[2048]): Boolean;
    var
        BETFNEDIStorage: Interface "BET FN EDI Storage";
    begin
        this.GetHandler(BETFNEDIStorage);
        exit(BETFNEDIStorage.DirectoryExists(Path));
    end;

    /// <summary>
    /// Downloads the specified export file.
    /// </summary>
    /// <param name="FilePath">The path to the export file.</param>
    [Obsolete('#32318 Pending removal - Parameter never used', '24.2')]
    procedure DownloadExportFile(FullFileName: Text[2048]; ILNReceiver: Code[13])
    var
        BETFNEDIStorage: Interface "BET FN EDI Storage";
    begin
        this.GetHandler(BETFNEDIStorage);
        BETFNEDIStorage.DownloadExportFile(FullFileName);
    end;
    /// <summary>
    /// Downloads the specified export file.
    /// </summary>
    /// <param name="FilePath">The path to the export file.</param>
    procedure DownloadExportFile(FullFileName: Text[2048])
    var
        BETFNEDIStorage: Interface "BET FN EDI Storage";
    begin
        this.GetHandler(BETFNEDIStorage);
        BETFNEDIStorage.DownloadExportFile(FullFileName);
    end;
    /// <summary>
    /// Downloads the specified import file.
    /// </summary>
    /// <param name="FullFileName">The path to the import file.</param>
    procedure DownloadImportFile(ArchiveFileName: Text[2048])
    var
        BETFNEDIStorage: Interface "BET FN EDI Storage";
    begin
        this.GetHandler(BETFNEDIStorage);
        BETFNEDIStorage.DownloadImportFile(ArchiveFileName);
    end;

    procedure FindPurchaseOrderByQuery(var PurchaseOrderNo_P: Code[20]; var PurchaseOrderLineNo_P: Integer; DocumentType_P: Integer; DocumentNo_P: Code[35]; VendorOrderNo_P: Code[35]; VendorNo_P: Code[20]; ItemNo_P: Code[20]; VariantCode_P: Code[10]; LocationCode_P: Code[10]; HasRemainingQuantity_P: Boolean; OrderDateFilter_P: Text) PurchaseLineFound_RP: Boolean
    var
        PurchaseOrderSearch_LQ: Query "BET FN Purchase Order Search";
    begin
        //Finden der EK-Bestellung+EK-Bestellzeile für Abgleich von IN DESADV + IN ORDRSP
        Clear(PurchaseOrderSearch_LQ);
        PurchaseOrderNo_P := '';
        PurchaseOrderLineNo_P := 0;

        //Filter für Bestellung
        PurchaseOrderSearch_LQ.SetRange(DocumentType_Filter, DocumentType_P);

        //Filter Für Belegnr.
        if DocumentNo_P <> '' then
            PurchaseOrderSearch_LQ.SetFilter(No_Filter, CopyStr(DocumentNo_P, 1, 20));     // Es können nur die ersten 20 Zeichen für die EK-Bestellnr. verwendet werden...

        //Filter für Kred.-Auftragsnummer
        PurchaseOrderSearch_LQ.SetFilter(VendorOrderNo_Filter, VendorOrderNo_P);

        //Filter Für Kreditorennr.
        PurchaseOrderSearch_LQ.SetFilter(BuyFromVendorNo_Filter, VendorNo_P);

        //Filter Für Artikelnummer
        PurchaseOrderSearch_LQ.SetFilter(ItemNo_Filter, ItemNo_P);

        //Filter Für VariantenCode
        PurchaseOrderSearch_LQ.SetFilter(VariantCode_Filter, VariantCode_P);

        //Filter Für Lagerort
        PurchaseOrderSearch_LQ.SetFilter(LocationCode_Filter, LocationCode_P);

        //Filter Für Restbestellungsmenge
        if HasRemainingQuantity_P then
            PurchaseOrderSearch_LQ.SetFilter(OutstandingQuantity_Filter, '>%1', 0);

        PurchaseOrderSearch_LQ.Open();
        while PurchaseOrderSearch_LQ.Read() do begin
            PurchaseLineFound_RP := true;
            PurchaseOrderNo_P := PurchaseOrderSearch_LQ.No;
            PurchaseOrderLineNo_P := PurchaseOrderSearch_LQ.LineNo;
            exit(PurchaseLineFound_RP);
        end;
        PurchaseOrderSearch_LQ.Close();

        exit(PurchaseLineFound_RP);
    end;

    procedure FindPurchaseRcptByQuery(var PurchaseRcptNo_P: Code[20]; var PurchaseRcptLineNo_P: Integer; DocumentNo_P: Text; VendorShipmentNo_P: Text; VendorNo_P: Text; PayToVendorNo_P: Text; ItemNo_P: Text; VariantCode_P: Text; LocationCode_P: Text; HasQuantity_P: Boolean; HasQuantityRcdNotInvoiced_P: Boolean; CurrencyCode_P: Code[10]) PurchaseRcptLineFound_RP: Boolean
    var
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PurchRcptSearch_LQ: Query "BET FN Purchase Receipt Search";
    begin
        // Finden der EK-Lieferzeilen für Rechnungsabgleich bei IN INVOIC

        Clear(PurchRcptSearch_LQ);
        PurchaseRcptNo_P := '';
        PurchaseRcptLineNo_P := 0;

        // Filtern der Kreditorennr.
        PurchRcptSearch_LQ.SetFilter(BuyfromVendorNo_Filter, VendorNo_P);

        // Filtern des Pay-To Vendors
        if PayToVendorNo_P <> '' then
            PurchRcptSearch_LQ.SetFilter(PaytoVendorNo_Filter, PayToVendorNo_P)
        else
            PurchRcptSearch_LQ.SetFilter(PaytoVendorNo_Filter, VendorNo_P);


        // Filtern der Kred.-Lieferscheinnr.
        PurchRcptSearch_LQ.SetFilter(VendorShipmentNo_Filter, VendorShipmentNo_P);

        // Filtern der Zeilenart
        PurchRcptSearch_LQ.SetRange(Type_Filter, PurchRcptLine_LT.Type::Item);

        // Filtern der Artikelnr.
        PurchRcptSearch_LQ.SetFilter(ItemNo_Filter, ItemNo_P);

        // Filtern des Variantencodes
        PurchRcptSearch_LQ.SetFilter(VariantCode_Filter, VariantCode_P);

        // Filtern des Lagerortcodes
        PurchRcptSearch_LQ.SetFilter(LocationCode_Filter, LocationCode_P);

        // Filtenr der Menge
        if HasQuantity_P then
            PurchRcptSearch_LQ.SetFilter(Quantity_Filter, '>%1', 0);

        // Filtern Qty. Rcd. not Invoiced
        if HasQuantityRcdNotInvoiced_P then
            PurchRcptSearch_LQ.SetFilter(QtyRcdNotInvoiced_Filter, '>%1', 0);

        PurchaseRcptLineFound_RP := false;

        PurchRcptSearch_LQ.Open();
        while PurchRcptSearch_LQ.Read() do begin
            PurchaseRcptNo_P := PurchRcptSearch_LQ.No;
            PurchaseRcptLineNo_P := PurchRcptSearch_LQ.LineNo;
            PurchaseRcptLineFound_RP := true;
            exit(PurchaseRcptLineFound_RP);
        end;

        exit(PurchaseRcptLineFound_RP);
    end;

    procedure FindPurchaseRetShptByQuery(var PurchaseRcptNo_P: Code[20]; var PurchaseRcptLineNo_P: Integer; DocumentNo_P: Text; VendorShipmentNo_P: Text; VendorNo_P: Text; PayToVendorNo_P: Text; ItemNo_P: Text; VariantCode_P: Text; LocationCode_P: Text; HasQuantity_P: Boolean; HasQuantityRcdNotInvoiced_P: Boolean; CurrencyCode_P: Code[10]) PurchaseRetShptLineFound_RP: Boolean
    var
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PurchRetShipSearch_LQ: Query "BET FN Purchase Ret Shpt Srch";
    begin
        // Finden der EK-RückLieferzeilen für Gutschriftsabgleich bei IN INVOIC

        Clear(PurchRetShipSearch_LQ);
        PurchaseRcptNo_P := '';
        PurchaseRcptLineNo_P := 0;

        // Filtern der Kreditorennr.
        PurchRetShipSearch_LQ.SetFilter(BuyfromVendorNo_Filter, VendorNo_P);

        // Filtern des Pay-To Vendors
        if PayToVendorNo_P <> '' then
            PurchRetShipSearch_LQ.SetFilter(PaytoVendorNo_Filter, PayToVendorNo_P)
        else
            PurchRetShipSearch_LQ.SetFilter(PaytoVendorNo_Filter, VendorNo_P);


        // Filtern der Kred.-Lieferscheinnr.
        PurchRetShipSearch_LQ.SetFilter(VendorShipmentNo_Filter, VendorShipmentNo_P);

        // Filtern der Zeilenart
        PurchRetShipSearch_LQ.SetRange(Type_Filter, PurchRcptLine_LT.Type::Item);

        // Filtern der Artikelnr.
        PurchRetShipSearch_LQ.SetFilter(ItemNo_Filter, ItemNo_P);

        // Filtern des Variantencodes
        PurchRetShipSearch_LQ.SetFilter(VariantCode_Filter, VariantCode_P);

        // Filtern des Lagerortcodes
        PurchRetShipSearch_LQ.SetFilter(LocationCode_Filter, LocationCode_P);

        // Filtenr der Menge
        if HasQuantity_P then
            PurchRetShipSearch_LQ.SetFilter(Quantity_Filter, '>%1', 0);

        // Filtern Qty. Rcd. not Invoiced
        if HasQuantityRcdNotInvoiced_P then
            PurchRetShipSearch_LQ.SetRange(CompleteinCrMemo_Filter, false);

        PurchaseRetShptLineFound_RP := false;

        PurchRetShipSearch_LQ.Open();
        while PurchRetShipSearch_LQ.Read() do begin
            PurchaseRcptNo_P := PurchRetShipSearch_LQ.No;
            PurchaseRcptLineNo_P := PurchRetShipSearch_LQ.LineNo;
            PurchaseRetShptLineFound_RP := true;
            exit(PurchaseRetShptLineFound_RP);
        end;

        exit(PurchaseRetShptLineFound_RP);
    end;

    procedure FinishEventJournalEntry(var EDIEventJournal_PT: Record "BET FN EDI Event Journal"; FileName_P: Text[2048]; Error_P: Boolean; ErrorText_P: Text; DocumentType_P: Enum "BET FN EDI Ev. Jnl. Doc. Type")
    begin
        if FileName_P <> '' then
            EDIEventJournal_PT."File Name" := FileName_P;

        EDIEventJournal_PT."Has Error" := Error_P;
        EDIEventJournal_PT.ErrorText := CopyStr(ErrorText_P, 1, MaxStrLen(EDIEventJournal_PT.ErrorText));
        EDIEventJournal_PT."End Timestamp" := CurrentDateTime();

        // Setzt die Belegart auf den EDI Eventjournalposten
        EDIEventJournal_PT."Document Type" := DocumentType_P;

        EDIEventJournal_PT.Modify();
    end;

    procedure GetCurrency(EDICurrencyString_P: Text[3]): Code[10]
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        Currency_LT: Record Currency;
        GLSetup_LT: Record "General Ledger Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        EDISetup_LT.Get();
        if EDISetup_LT."LCY Code ISO" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo("LCY Code ISO"));
        if (EDISetup_LT."LCY Code ISO" = EDICurrencyString_P) or (EDICurrencyString_P = '') then begin
            GLSetup_LT.Get();
            GLSetup_LT.TestField("LCY Code");
            exit(GLSetup_LT."LCY Code");
        end;

        Currency_LT.Reset();
        Currency_LT.SetCurrentKey("ISO Code");
        Currency_LT.SetRange("ISO Code", EDICurrencyString_P);
        if Currency_LT.FindFirst() then
            exit(Currency_LT.Code);
    end;

    procedure GetCurrencyFactor(EdiPartnerCode_P: Code[10]; CurrencyCode_P: Code[10]; Date_P: Date) CurrencyFactor_RP: Decimal
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
        CurrencyExchangeRate_LT: Record "Currency Exchange Rate";
    begin
        // Holt aus einen Währungscode den zugehörigen Währungsfaktor für die Fremdwährung...
        CurrencyFactor_RP := 1;

        if CurrencyCode_P = '' then begin
            CurrencyFactor_RP := 1;
            exit(CurrencyFactor_RP);
        end;

        if EDIPartner_LT.Get(EdiPartnerCode_P) and
           (EDIPartner_LT."Create Documents LCY")
        then
            CurrencyFactor_RP := CurrencyExchangeRate_LT.ExchangeRate(Date_P, CurrencyCode_P);

        exit(CurrencyFactor_RP);
    end;

    procedure GetEDICountry(CountryCode_P: Code[10]): Text[3]
    var
        Country_LT: Record "Country/Region";
    begin
        if CountryCode_P = '' then
            exit;

        Country_LT.Get(CountryCode_P);
        Country_LT.TestField("ISO Code");
        exit(Country_LT."ISO Code");
    end;

    procedure GetEDICurrency(CurrencyCode_P: Code[10]): Text[3]
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        Currency_LT: Record Currency;
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if CurrencyCode_P = '' then begin
            EDISetup_LT.Get();
            if EDISetup_LT."LCY Code ISO" = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo("LCY Code ISO"));
            exit(EDISetup_LT."LCY Code ISO");
        end;

        Currency_LT.Get(CurrencyCode_P);
        Currency_LT.TestField(Currency_LT."ISO Code");
        exit(Currency_LT."ISO Code");
    end;

    /// <summary>
    /// Returns the EDI message type based on a string
    /// </summary>
    /// <param name="MessageType">BTE standard EDI message type</param>
    /// <returns></returns>
    procedure GetEdiMessageType2(MessageType: Text): Enum "BET FN EDI Ev. Jnl. Doc. Type"
    var
        BETFNEDIEventJournal: Record "BET FN EDI Event Journal";
        BETFNEDISetup: Record "BET FN EDI Setup";
        IsHandled: Boolean;
    begin
        BETFNEDISetup.Get();
        case MessageType of
            BETFNEDISetup."PRICAT Message Name":
                exit("BET FN EDI Ev. Jnl. Doc. Type"::"IN PRICAT");
            BETFNEDISetup."ORDRSP Message name":
                exit("BET FN EDI Ev. Jnl. Doc. Type"::"IN ORDRSP");
            BETFNEDISetup."DESADV Message name":
                exit("BET FN EDI Ev. Jnl. Doc. Type"::"IN DESADV");
            BETFNEDISetup."SLSRPT Message name":
                exit("BET FN EDI Ev. Jnl. Doc. Type"::"IN SLSRPT");
            BETFNEDISetup."INVRPT Message name":
                exit("BET FN EDI Ev. Jnl. Doc. Type"::"IN INVRPT");
            BETFNEDISetup."ORDERS Message name":
                exit("BET FN EDI Ev. Jnl. Doc. Type"::"IN ORDERS");
            BETFNEDISetup."INVOIC Message name":
                exit("BET FN EDI Ev. Jnl. Doc. Type"::"IN INVOIC");
            else begin
                IsHandled := false;
                this.OnGetEdiMessageTypeElseCase(MessageType, BETFNEDISetup, BETFNEDIEventJournal."Document Type", IsHandled);

                if IsHandled then
                    exit(BETFNEDIEventJournal."Document Type");

                exit("BET FN EDI Ev. Jnl. Doc. Type"::" ");
            end;
        end;
    end;

    procedure GetEDIUnitOfMeasure(UnitOfMeasureCode_P: Code[10]): Text[3]
    var
        UnitOfMeasure_LT: Record "Unit of Measure";
    begin
        UnitOfMeasure_LT.Get(UnitOfMeasureCode_P);
        UnitOfMeasure_LT.TestField("BET FN EDI Unit Of Meas Code");
        exit(UnitOfMeasure_LT."BET FN EDI Unit Of Meas Code");
    end;

    /// <summary>
    /// Gets the name of the file.
    /// </summary>
    /// <param name="MessageName">The EDI message name.</param>
    /// <param name="DocumentNo">The document number.</param>
    /// <returns>The name of the file.</returns>
    procedure GetFileName(MessageName: Text[6]; DocumentNo: Code[20]): Text[250]
    begin
        exit(MessageName + DocumentNo + Format(WorkDate(), 8, '<Year4><Month,2><Day,2>') + DelChr(Format(Time()), '=', '.,:/ ') + '.csv');
    end;

    procedure GetFileName(FullFileName: Text[2048]): Text[255]
    var
        BETFNEDIStorage: Interface "BET FN EDI Storage";
    begin
        this.GetHandler(BETFNEDIStorage);
        exit(BETFNEDIStorage.GetFileName(FullFileName));
    end;

    [Obsolete('#37238 Pending removal - usage of obsolete parameters, use internal proc. "GetGLN" instead', '25.5')]
    procedure GetGLN(ParticipantType_P: Option Vendor,Customer,Location,"Ship-to Address",,"Own ILN",,,"Bill-to Address"; InternalParticipantNo_P: Code[20]; Ship_BillToCode_P: Code[10]; Parameter_P: Code[10]; var ErrorText_P: Text): Text[13]
    var
        GLNParticipants_LT: Record "BET FN GLN Participants";
        ReturnValue: Text[13];
        IsHandled: Boolean;
    begin
#pragma warning disable AL0432
        this.OnBeforeGetGLN(ParticipantType_P, InternalParticipantNo_P, Ship_BillToCode_P, Parameter_P, ErrorText_P, ReturnValue, IsHandled);
        this.OnBeforeGetGLN2(ParticipantType_P, InternalParticipantNo_P, Ship_BillToCode_P, Parameter_P, ErrorText_P, this.SkipError_G, ReturnValue, IsHandled);
#pragma warning restore AL0432
        if IsHandled then
            exit(ReturnValue);
        ErrorText_P := '';

        if (InternalParticipantNo_P = '') and
           (ParticipantType_P <> ParticipantType_P::"Own ILN")
        then
            exit('');

        GLNParticipants_LT.Reset();
        GLNParticipants_LT.SetRange("SourceType", ParticipantType_P);
        GLNParticipants_LT.SetRange("Source No.", InternalParticipantNo_P);
        GLNParticipants_LT.SetFilter("Source No. 2", Ship_BillToCode_P);
        GLNParticipants_LT.SetRange("Parameter 1", Parameter_P);

        GLNParticipants_LT.SetRange("Blocked For Export", false);

        // Beachtung des Mandanten für OWN ILN
        if ParticipantType_P = ParticipantType_P::"Own ILN" then
            GLNParticipants_LT.SetRange("Attached to Company", CompanyName());

        // Parameter muss nicht zwingend gefüllt sein!!!
        if GLNParticipants_LT.IsEmpty() then
            GLNParticipants_LT.SetRange("Parameter 1");

        // für eine GLN darf mit den zugehörigen Filtern (u.A. Einkaufsbereich) nicht mehrere Teilnehmer gefunden werden!!!
        if GLNParticipants_LT.Find('-') and (GLNParticipants_LT.Next() <> 0) then begin
            if this.SkipError_G then
                ErrorText_P := StrSubstNo(CouldNotFindUniqueGlnErr, InternalParticipantNo_P, ParticipantType_P, Ship_BillToCode_P)
            else
                Error(CouldNotFindUniqueGlnErr, InternalParticipantNo_P, ParticipantType_P, Ship_BillToCode_P);

            exit('');
        end;

        if GLNParticipants_LT.FindFirst() then begin
            ErrorText_P := '';
            exit(GLNParticipants_LT.GLN);
        end else begin
            ErrorText_P := StrSubstNo(CouldNotFindGlnErr, InternalParticipantNo_P, ParticipantType_P, Ship_BillToCode_P);
            exit('');
        end;
    end;

    procedure GetGLN(ParticipantType: Enum "BET FN EDI Source Part. Type"; InternalParticipantNo: Code[20]; Ship_BillToCode: Code[10]; var ErrorText: Text): Text[13]
    begin
        exit(this.GetGLNFromParticipant(ParticipantType, InternalParticipantNo, Ship_BillToCode, ErrorText));
    end;

    internal procedure GetGLNFromParticipant(ParticipantType_P: Enum "BET FN EDI Source Part. Type"; InternalParticipantNo_P: Code[20]; Ship_BillToCode_P: Code[10]; var ErrorText_P: Text): Text[13]
    var
        GLNParticipants_LT: Record "BET FN GLN Participants";
        ReturnValue: Text[13];
        IsHandled: Boolean;
        DummyParam: Code[10];
    begin
        DummyParam := '';
#pragma warning disable AL0432
        this.OnBeforeGetGLN(ParticipantType_P.AsInteger(), InternalParticipantNo_P, Ship_BillToCode_P, DummyParam, ErrorText_P, ReturnValue, IsHandled);
        if IsHandled then
            exit(ReturnValue);

        this.OnBeforeGetGLN2(ParticipantType_P.AsInteger(), InternalParticipantNo_P, Ship_BillToCode_P, DummyParam, ErrorText_P, this.SkipError_G, ReturnValue, IsHandled);
        if IsHandled then
            exit(ReturnValue);

        this.OnBeforeGetGLN3(ParticipantType_P.AsInteger(), InternalParticipantNo_P, Ship_BillToCode_P, ErrorText_P, this.SkipError_G, ReturnValue, IsHandled);
        if IsHandled then
            exit(ReturnValue);
#pragma warning restore AL0432

        this.OnBeforeRetrieveGLN(ParticipantType_P, InternalParticipantNo_P, Ship_BillToCode_P, ErrorText_P, this.SkipError_G, ReturnValue, IsHandled);
        if IsHandled then
            exit(ReturnValue);
        ErrorText_P := '';

        if (InternalParticipantNo_P = '') and
           (ParticipantType_P <> ParticipantType_P::"Own ILN")
        then
            exit('');

        GLNParticipants_LT.Reset();
        GLNParticipants_LT.SetRange("SourceType", ParticipantType_P);
        GLNParticipants_LT.SetRange("Source No.", InternalParticipantNo_P);
        GLNParticipants_LT.SetFilter("Source No. 2", Ship_BillToCode_P);

        GLNParticipants_LT.SetRange("Blocked For Export", false);

        // Beachtung des Mandanten für OWN ILN
        if ParticipantType_P = ParticipantType_P::"Own ILN" then
            GLNParticipants_LT.SetRange("Attached to Company", CompanyName());

        this.OnGetGLNOnFilterGLNParticipants(GLNParticipants_LT, ParticipantType_P, InternalParticipantNo_P, Ship_BillToCode_P, this.SkipError_G);

        // für eine GLN darf mit den zugehörigen Filtern (u.A. Einkaufsbereich) nicht mehrere Teilnehmer gefunden werden!!!
        if GLNParticipants_LT.Find('-') and (GLNParticipants_LT.Next() <> 0) then begin
            if this.SkipError_G then
                ErrorText_P := StrSubstNo(CouldNotFindUniqueGlnErr, InternalParticipantNo_P, ParticipantType_P, Ship_BillToCode_P)
            else
                Error(CouldNotFindUniqueGlnErr, InternalParticipantNo_P, ParticipantType_P, Ship_BillToCode_P);

            exit('');
        end;

        if GLNParticipants_LT.FindFirst() then begin
            ErrorText_P := '';
            exit(GLNParticipants_LT.GLN);
        end else begin
            ErrorText_P := StrSubstNo(CouldNotFindGlnErr, InternalParticipantNo_P, ParticipantType_P, Ship_BillToCode_P);
            exit('');
        end;
    end;

    procedure GetHandler(var BETFNEDIStorage: Interface "BET FN EDI Storage")
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
    begin
        BETFNEDISetup.Get();
        BETFNEDIStorage := BETFNEDISetup."Storage Provider";
    end;

    [Obsolete('#37238 Pending removal - usage of obsolete parameters, use internal proc. "GetInternalParticipantNo4" instead', '25.5')]
    procedure GetInternalParticipantNo4(GLN_P: Code[13]; SourceType_P: Option Vendor,Customer,Location,"Ship-to Address",,"Own ILN"; var Parameter_P: Code[10]; var InternalParticipantNo_P: Code[20]; var ErrorText_P: Text): Boolean
    var
        GLNParticipants_LT: Record "BET FN GLN Participants";
        Parameter_L: Code[10];
    begin
        //Findung der internen Nummer im Kontext des Source Type
        ErrorText_P := '';

        Parameter_L := Parameter_P;
        InternalParticipantNo_P := '';

        GLNParticipants_LT.Reset();
        GLNParticipants_LT.SetRange(GLN, GLN_P);
        GLNParticipants_LT.SetRange("SourceType", SourceType_P);
        if Parameter_L <> '' then
            GLNParticipants_LT.SetFilter("Parameter 1", '%1|%2', '', Parameter_L);

        case GLNParticipants_LT.Count of
            0://kein Treffer;
                if (SourceType_P = SourceType_P::"Own ILN") then begin
                    ErrorText_P := StrSubstNo(NoInternalParticipantForGlnErr, GLN_P, SourceType_P);
                    exit(false);
                end;
            1://genau ein Treffer
                begin
                    GLNParticipants_LT.FindFirst();
                    InternalParticipantNo_P := GLNParticipants_LT."Source No.";
                    Parameter_P := GLNParticipants_LT."Parameter 1";
                end;
            else begin //mehrere Treffer
                InternalParticipantNo_P := '';
                ErrorText_P := StrSubstNo(CouldNotFindInternalParticipantNoErr, GLN_P, SourceType_P);
                exit(false);
            end;
        end;

        if (InternalParticipantNo_P = '') then
            if (SourceType_P <> SourceType_P::"Own ILN") then begin
                ErrorText_P := StrSubstNo(NoInternalParticipantForGlnErr, GLN_P, SourceType_P);
                exit(false);
            end;

        exit(true);
    end;

    internal procedure GetInternalParticipantNo4(GLN_P: Code[13]; SourceType_P: Enum "BET FN EDI Source Part. Type"; var InternalParticipantNo_P: Code[20]; var ErrorText_P: Text): Boolean
    var
        GLNParticipants_LT: Record "BET FN GLN Participants";
    begin
        //Findung der internen Nummer im Kontext des Source Type
        ErrorText_P := '';

        InternalParticipantNo_P := '';

        GLNParticipants_LT.Reset();
        GLNParticipants_LT.SetRange(GLN, GLN_P);
        GLNParticipants_LT.SetRange("SourceType", SourceType_P);

        this.OnGetInternalParticipantNoOnFilterGLNParticipants(GLNParticipants_LT, GLN_P, SourceType_P);

        case GLNParticipants_LT.Count of
            0://kein Treffer;
                if (SourceType_P = SourceType_P::"Own ILN") then begin
                    ErrorText_P := StrSubstNo(NoInternalParticipantForGlnErr, GLN_P, SourceType_P);
                    exit(false);
                end;
            1://genau ein Treffer
                begin
                    GLNParticipants_LT.FindFirst();
                    InternalParticipantNo_P := GLNParticipants_LT."Source No.";
                end;
            else begin //mehrere Treffer
                InternalParticipantNo_P := '';
                ErrorText_P := StrSubstNo(CouldNotFindInternalParticipantNoErr, GLN_P, SourceType_P);
                exit(false);
            end;
        end;

        if (InternalParticipantNo_P = '') then
            if (SourceType_P <> SourceType_P::"Own ILN") then begin
                ErrorText_P := StrSubstNo(NoInternalParticipantForGlnErr, GLN_P, SourceType_P);
                exit(false);
            end;

        exit(true);
    end;

    [Obsolete('#37238 Pending removal - usage of obsolete parameters, use internal proc. "GetInternalParticipantNo3" instead', '25.4')]
    procedure GetInternalParticipantNo3(GLN_P: Code[13]; SourceType_P: Option Vendor,Customer,Location,"Ship-to Address",,"Own ILN"; var Parameter_P: Code[10]; var InternalParticipantNo_P: Code[20]; var InternalParticipantNo2_P: Code[10]; var ErrorText_P: Text): Boolean
    var
        GLNParticipants_LT: Record "BET FN GLN Participants";
        Parameter_L: Code[10];
    begin
        //Finden der Ship-to Address
        //Für das Finden der Ship-to Adress muss die SourceNo vorgeben sein

        ErrorText_P := '';
        InternalParticipantNo2_P := '';

        Parameter_L := Parameter_P;

        GLNParticipants_LT.Reset();
        GLNParticipants_LT.SetRange(GLN, GLN_P);
        GLNParticipants_LT.SetRange("SourceType", SourceType_P);
        GLNParticipants_LT.SetRange("Source No.", InternalParticipantNo_P);

        if Parameter_L <> '' then
            GLNParticipants_LT.SetFilter("Parameter 1", '%1|%2', '', Parameter_L);

        case GLNParticipants_LT.Count of
            0://kein Treffer;
                ;
            1://genau ein Treffer
                begin

                    GLNParticipants_LT.FindFirst();
                    InternalParticipantNo2_P := GLNParticipants_LT."Source No. 2"; //Lief. an Adresse füllen
                    Parameter_P := GLNParticipants_LT."Parameter 1";
                end;
            else begin //mehrere Treffer
                InternalParticipantNo_P := '';
                ErrorText_P := StrSubstNo(CouldNotFindInternalParticipantNoErr, GLN_P, SourceType_P);
                exit(false);
            end;
        end;

        if (InternalParticipantNo2_P = '') then begin
            ErrorText_P := StrSubstNo(NoInternalParticipantNoForGlnErr, GLN_P, SourceType_P);
            exit(false);
        end;

        exit(true);
    end;

    procedure CallGetInternalParticipantNo3(GLN_P: Code[13]; SourceType_P: Enum "BET FN EDI Source Part. Type"; var InternalParticipantNo_P: Code[20]; var InternalParticipantNo2_P: Code[10]; var ErrorText_P: Text): Boolean
    begin
        // facade for GetInternalParticipantNo3
        exit(this.GetInternalParticipantNo3(GLN_P, SourceType_P, InternalParticipantNo_P, InternalParticipantNo2_P, ErrorText_P));
    end;

    internal procedure GetInternalParticipantNo3(GLN_P: Code[13]; SourceType_P: Enum "BET FN EDI Source Part. Type"; var InternalParticipantNo_P: Code[20]; var InternalParticipantNo2_P: Code[10]; var ErrorText_P: Text): Boolean
    var
        GLNParticipants_LT: Record "BET FN GLN Participants";
    begin
        //Finden der Ship-to Address
        //Für das Finden der Ship-to Adress muss die SourceNo vorgeben sein

        ErrorText_P := '';
        InternalParticipantNo2_P := '';

        GLNParticipants_LT.Reset();
        GLNParticipants_LT.SetRange(GLN, GLN_P);
        GLNParticipants_LT.SetRange("SourceType", SourceType_P);
        GLNParticipants_LT.SetRange("Source No.", InternalParticipantNo_P);

        this.OnGetInternalParticipantNo2OnFilterGLNParticipants(GLNParticipants_LT, GLN_P, SourceType_P, InternalParticipantNo_P);

        case GLNParticipants_LT.Count of
            0://kein Treffer;
                ;
            1://genau ein Treffer
                begin

                    GLNParticipants_LT.FindFirst();
                    InternalParticipantNo2_P := GLNParticipants_LT."Source No. 2"; //Lief. an Adresse füllen
                end;
            else begin //mehrere Treffer
                InternalParticipantNo_P := '';
                ErrorText_P := StrSubstNo(CouldNotFindInternalParticipantNoErr, GLN_P, SourceType_P);
                exit(false);
            end;
        end;

        if (InternalParticipantNo2_P = '') then begin
            ErrorText_P := StrSubstNo(NoInternalParticipantNoForGlnErr, GLN_P, SourceType_P);
            exit(false);
        end;

        exit(true);
    end;

    procedure GetItemReferenceNo(ItemNo_P: Code[20]; VariantCode_P: Code[10]; UnitOfMeasureCode_P: Code[10]; CustomerNo_P: Code[20]): Code[50]
    var
        ItemReference_LT: Record "Item Reference";
    begin
        ItemReference_LT.Reset();
        ItemReference_LT.SetRange("Item No.", ItemNo_P);
        ItemReference_LT.SetRange("Variant Code", VariantCode_P);
        ItemReference_LT.SetRange("Unit of Measure", UnitOfMeasureCode_P);
        ItemReference_LT.SetRange("Reference Type", ItemReference_LT."Reference Type"::Customer);
        ItemReference_LT.SetRange("Reference Type No.", CustomerNo_P);
        if ItemReference_LT.FindFirst() then
            exit(ItemReference_LT."Reference No.")
        else begin
            ItemReference_LT.SetRange("Variant Code", '');
            if ItemReference_LT.FindFirst() then
                exit(ItemReference_LT."Reference No.")
        end;
    end;

    procedure GetLastFieldNo(Variant_PV: Variant): Integer
    var
        RecRef_LTR: RecordRef;
        IsHandled: Boolean;
        LastFieldNo: Integer;
    begin
        if not Variant_PV.IsRecord() then
            exit(0);

        RecRef_LTR.GetTable(Variant_PV);

        IsHandled := false;
        this.OnBeforeGetLastFieldNo(RecRef_LTR, LastFieldNo, IsHandled);
        if IsHandled then
            exit(LastFieldNo);

        case RecRef_LTR.RecordId().TableNo() of
            #region OUT DESADV
            Database::"BET FN OUT DESADV Line":
                exit(1028);
            Database::"BET FN VERPAC Line":
                exit(1014);
            #endregion
            #region OUT INVOIC
            Database::"BET FN OUT INVOIC Header":
                exit(3018);
            Database::"BET FN OUT INVOIC Hdr Ext":
                exit(2577);
            Database::"BET FN OUT INVOIC Line":
                exit(1063);
            #endregion
            #region OUT INVRPT
            Database::"BET FN OUT INVRPT Header":
                exit(2017);
            Database::"BET FN OUT INVRPT Line":
                exit(1021);
            #endregion
            #region OUT ORDERS
            Database::"BET FN OUT ORDERS Header":
                exit(3003);
            Database::"BET FN OUT ORDERS Line":
                exit(1020);
            #endregion
            #region OUT ORDRSP
            Database::"BET FN OUT ORDRSP Line":
                exit(1038);
            #endregion
            #region OUT PRICAT
            Database::"BET FN OUT PRICAT Header":
                exit(1004);
            Database::"BET FN OUT PRICAT Line":
                exit(1095);
            #endregion
            #region OUT SLSRPT
            Database::"BET FN OUT SLSRPT Header":
                exit(2009);
            Database::"BET FN OUT SLSRPT Line":
                exit(1019);
        #endregion
        end;

        exit(0);
    end;

    [Obsolete('#32318 Pending removal - Parameter length 1024/100->Inf. - replaced by GetNextEDIToken(...)', '24.2')]
    procedure GetNextToken(var Line_P: Text[1024]; Separator_P: Text[1]): Text[250]
    var
        Token_L: Text[250];
    begin
        if StrPos(Line_P, Separator_P) <> 0 then begin
            Token_L := CopyStr(CopyStr(Line_P, 1, StrPos(Line_P, Separator_P) - StrLen(Separator_P)), 1, MaxStrLen(Token_L));
            Line_P := CopyStr(CopyStr(Line_P, StrPos(Line_P, Separator_P) + StrLen(Separator_P)), 1, MaxStrLen(Line_P));
        end else
            if StrLen(Line_P) > 0 then begin
                Token_L := CopyStr(Line_P, 1, MaxStrLen(Token_L));
                Line_P := '';
            end else
                Token_L := ''; // for missing content
        exit(Token_L);
    end;

    procedure GetNextEDIToken(var Line_P: Text; Separator_P: Text[1]): Text[250]
    var
        Token_L: Text[250];
    begin
        if StrPos(Line_P, Separator_P) <> 0 then begin
            Token_L := CopyStr(CopyStr(Line_P, 1, StrPos(Line_P, Separator_P) - StrLen(Separator_P)), 1, MaxStrLen(Token_L));
            Line_P := CopyStr(CopyStr(Line_P, StrPos(Line_P, Separator_P) + StrLen(Separator_P)), 1, MaxStrLen(Line_P));
        end else
            if StrLen(Line_P) > 0 then begin
                Token_L := CopyStr(Line_P, 1, MaxStrLen(Token_L));
                Line_P := '';
            end else
                Token_L := ''; // for missing content
        exit(Token_L);
    end;

    [Obsolete('#37238 Pending removal - usage of obsolete parameters; use internal proc. "GetReceiverFromEdiPartnerCode" instead ', '25.4')]
    procedure GetReceiverFromEdiPartnerCode(EdiPartnerCode_P: Code[10]; Parameter_P: Code[10]; var ErrorText_P: Text) GLN_RP: Code[13]
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        //Funktion zur Bestimmung der Empfänger ID für ausgehende Nachrichten...
        GLN_RP := '';
        ErrorText_P := '';
        if EdiPartnerCode_P = '' then
            exit(GLN_RP);

        EDIPartner_LT.Get(EdiPartnerCode_P);

        Clear(EDIMgt_LC);
        EDIMgt_LC.SetSkipError(true);
        case EDIPartner_LT.MessageReceiverType of
#pragma warning disable AL0432
            EDIPartner_LT.MessageReceiverType::"Own GLN":
                GLN_RP := EDIMgt_LC.GetGLN(5, '', '', Parameter_P, ErrorText_P);
            EDIPartner_LT.MessageReceiverType::Customer:
                GLN_RP := EDIMgt_LC.GetGLN(1, EDIPartner_LT."Message Receiver", '', Parameter_P, ErrorText_P);
            EDIPartner_LT.MessageReceiverType::Vendor:
                GLN_RP := EDIMgt_LC.GetGLN(0, EDIPartner_LT."Message Receiver", '', Parameter_P, ErrorText_P);
#pragma warning restore AL0432
        end;

        exit(GLN_RP);
    end;

    internal procedure GetReceiverFromEdiPartnerCode(EdiPartnerCode_P: Code[10]; var ErrorText_P: Text) GLN_RP: Code[13]
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        //Funktion zur Bestimmung der Empfänger ID für ausgehende Nachrichten...
        GLN_RP := '';
        ErrorText_P := '';
        if EdiPartnerCode_P = '' then
            exit(GLN_RP);

        EDIPartner_LT.Get(EdiPartnerCode_P);

        Clear(EDIMgt_LC);
        EDIMgt_LC.SetSkipError(true);
        case EDIPartner_LT.MessageReceiverType of
            EDIPartner_LT.MessageReceiverType::"Own GLN":
                GLN_RP := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_P); // Mark
            EDIPartner_LT.MessageReceiverType::Customer:
                GLN_RP := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, EDIPartner_LT."Message Receiver", '', ErrorText_P);
            EDIPartner_LT.MessageReceiverType::Vendor:
                GLN_RP := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Vendor, EDIPartner_LT."Message Receiver", '', ErrorText_P);
        end;

        exit(GLN_RP);
    end;

    [Obsolete('#37238 Pending removal - usage of obsolete parameters; use internal proc. "GetSenderFromEdiPartnerCode" instead ', '25.4')]
    procedure GetSenderFromEdiPartnerCode(EdiPartnerCode_P: Code[10]; Parameter_P: Code[10]; var ErrorText_P: Text) GLN_RP: Code[13]
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        //Funktion zur Bestimmung der Sender ID für ausgehende Nachrichten...
        GLN_RP := '';

        if EdiPartnerCode_P = '' then
            exit(GLN_RP);

        EDIPartner_LT.Get(EdiPartnerCode_P);

        Clear(EDIMgt_LC);
        EDIMgt_LC.SetSkipError(true);
        case EDIPartner_LT.MessageSenderType of
            EDIPartner_LT.MessageSenderType::"Own GLN":
#pragma warning disable AL0432
                GLN_RP := EDIMgt_LC.GetGLN(5, '', '', Parameter_P, ErrorText_P);
            EDIPartner_LT.MessageSenderType::Customer:
                GLN_RP := EDIMgt_LC.GetGLN(1, EDIPartner_LT."Message Sender", '', Parameter_P, ErrorText_P);
            EDIPartner_LT.MessageSenderType::Vendor:
                GLN_RP := EDIMgt_LC.GetGLN(0, EDIPartner_LT."Message Sender", '', Parameter_P, ErrorText_P);
#pragma warning restore AL0432
        end;

        exit(GLN_RP);
    end;

    internal procedure GetSenderFromEdiPartnerCode(EdiPartnerCode_P: Code[10]; var ErrorText_P: Text) GLN_RP: Code[13]
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        //Funktion zur Bestimmung der Sender ID für ausgehende Nachrichten...
        GLN_RP := '';

        if EdiPartnerCode_P = '' then
            exit(GLN_RP);

        EDIPartner_LT.Get(EdiPartnerCode_P);

        Clear(EDIMgt_LC);
        EDIMgt_LC.SetSkipError(true);
        case EDIPartner_LT.MessageSenderType of
            EDIPartner_LT.MessageSenderType::"Own GLN":
                GLN_RP := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_P);
            EDIPartner_LT.MessageSenderType::Customer:
                GLN_RP := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, EDIPartner_LT."Message Sender", '', ErrorText_P);
            EDIPartner_LT.MessageSenderType::Vendor:
                GLN_RP := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Vendor, EDIPartner_LT."Message Sender", '', ErrorText_P);
        end;

        exit(GLN_RP);
    end;

    /// <summary>
    /// Create current timestamp for file names.
    /// </summary>
    /// <returns>current timestamp</returns>
    procedure GetTimeStamp(): Text
    begin
        exit(Format(WorkDate(), 0, '<Closing><Year><Month,2><Day,2>') + Format(Time(), 0, '<Hours24><Minutes,2><Seconds,2>') + '_');
    end;

    procedure GetUnitOfMeasure(EDIUnitOfMeasureString_P: Text[3]): Code[10]
    var
        UnitOfMeasure_LT: Record "Unit of Measure";
    begin
        UnitOfMeasure_LT.Reset();
        UnitOfMeasure_LT.SetCurrentKey("BET FN EDI Unit Of Meas Code");
        UnitOfMeasure_LT.SetRange("BET FN EDI Unit Of Meas Code", EDIUnitOfMeasureString_P);
        UnitOfMeasure_LT.FindFirst();

        exit(UnitOfMeasure_LT.Code);
    end;

    procedure GetVATID(ParticipantType_P: Integer; InternalParticipantNo_P: Code[20]; ReturnOwnVATID_P: Boolean) Result: Text[20]
    var
        CompanyInfo_LT: Record "Company Information";
        Customer_LT: Record Customer;
        Vendor_LT: Record Vendor;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        this.OnBeforeGetVATID(ParticipantType_P, InternalParticipantNo_P, ReturnOwnVATID_P, Result, IsHandled);
        if IsHandled then
            exit;

        if ReturnOwnVATID_P then begin
            CompanyInfo_LT.Get();
            CompanyInfo_LT.TestField("VAT Registration No.");
            exit(CompanyInfo_LT."VAT Registration No.");
        end;

        case ParticipantType_P of
            0:
                begin
                    Vendor_LT.Get(InternalParticipantNo_P);
                    exit(Vendor_LT."VAT Registration No.");
                end;
            1:
                begin
                    Customer_LT.Get(InternalParticipantNo_P);
                    exit(Customer_LT."VAT Registration No.");
                end;
        end;
    end;

    procedure MoveEDIRecordManualToArchive(RecRefToMove_PTR: RecordRef)
    var
        INDESADVHeader_LT: Record "BET FN IN DESADV Header";
        INDESADVLine_LT: Record "BET FN IN DESADV Line";
        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
        ININVOICLine_LT: Record "BET FN IN INVOIC Line";
        ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
        ININVRPTLine_LT: Record "BET FN IN INVRPT Line";
        INORDERSHeader_LT: Record "BET FN IN ORDERS Header";
        INORDERSLine_LT: Record "BET FN IN Orders Line";
        INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
        INORDRSPLine_LT: Record "BET FN IN ORDRSP Line";
        INPRICATHeader_LT: Record "BET FN IN PRICAT Header";
        INPRICATLine_LT: Record "BET FN IN PRICAT Line";
        INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
        INSLSRPTLine_LT: Record "BET FN IN SLSRPT Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        FieldRef1_LFR: FieldRef;
        FieldRef2_LFR: FieldRef;
        DoYouWantToArchiveQst: Label 'Do you want to archive the document?';
        MoveToArchiveTxt: Label 'Move to Archive: ';
        IntegerBuffer: Integer;
    begin
        //Manuelles Archivieren von EDI Belegen...
        if not ConfirmManagement.GetResponse(DoYouWantToArchiveQst, false) then
            exit;

        if RecRefToMove_PTR.FindSet(true) then begin
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(RecRefToMove_PTR.Count(), MoveToArchiveTxt);
            repeat
                case RecRefToMove_PTR.Name() of
                    INORDRSPHeader_LT.TableName():
                        begin

                            FieldRef1_LFR := RecRefToMove_PTR.Field(INORDRSPHeader_LT.FieldNo("No."));

                            INORDRSPHeader_LT.ReadIsolation := INORDRSPHeader_LT.ReadIsolation::UpdLock;
                            INORDRSPHeader_LT.Get(Format(FieldRef1_LFR.Value()));
                            INORDRSPHeader_LT.TestField("Document created", false);

                            INORDRSPLine_LT.Reset();
                            INORDRSPLine_LT.SetRange("Document No.", INORDRSPHeader_LT."No.");

                            if not INORDRSPLine_LT.IsEmpty() then
                                INORDRSPLine_LT.ModifyAll("Manual Archived", true);

                            INORDRSPHeader_LT."Manual Archived" := true;
                            INORDRSPHeader_LT.Modify();

                            INORDRSPHeader_LT.Delete(true);
                        end;

                    INORDRSPLine_LT.TableName():
                        begin
                            FieldRef1_LFR := RecRefToMove_PTR.Field(INORDRSPLine_LT.FieldNo("Document No."));
                            FieldRef2_LFR := RecRefToMove_PTR.Field(INORDRSPLine_LT.FieldNo("Line No."));
                            Evaluate(IntegerBuffer, Format(FieldRef2_LFR.Value()));

                            INORDRSPLine_LT.ReadIsolation := INORDRSPLine_LT.ReadIsolation::UpdLock;
                            INORDRSPLine_LT.Get(Format(FieldRef1_LFR.Value()), IntegerBuffer);

                            INORDRSPHeader_LT.Get(INORDRSPLine_LT."Document No.");
                            INORDRSPHeader_LT.TestField("Document created", false);

                            INORDRSPLine_LT."Manual Archived" := true;
                            INORDRSPLine_LT.Modify();
                            INORDRSPLine_LT.Delete(true);
                        end;

                    INDESADVHeader_LT.TableName():
                        begin
                            FieldRef1_LFR := RecRefToMove_PTR.Field(INDESADVHeader_LT.FieldNo("No."));

                            INDESADVHeader_LT.ReadIsolation := INDESADVHeader_LT.ReadIsolation::UpdLock;
                            INDESADVHeader_LT.Get(Format(FieldRef1_LFR.Value()));
                            INDESADVHeader_LT.TestField("Document created", false);

                            INDESADVLine_LT.Reset();
                            INDESADVLine_LT.SetRange("Document No.", INDESADVHeader_LT."No.");

                            if not INDESADVLine_LT.IsEmpty() then
                                INDESADVLine_LT.ModifyAll("Manual Archived", true);

                            INDESADVHeader_LT."Manual Archived" := true;
                            INDESADVHeader_LT.Modify();
                            INDESADVHeader_LT.Delete(true);
                        end;

                    INDESADVLine_LT.TableName():
                        begin
                            FieldRef1_LFR := RecRefToMove_PTR.Field(INDESADVLine_LT.FieldNo("Document No."));
                            FieldRef2_LFR := RecRefToMove_PTR.Field(INDESADVLine_LT.FieldNo("Line No."));
                            Evaluate(IntegerBuffer, Format(FieldRef2_LFR.Value()));

                            INDESADVLine_LT.ReadIsolation := INDESADVLine_LT.ReadIsolation::UpdLock;
                            INDESADVLine_LT.Get(Format(FieldRef1_LFR.Value()), IntegerBuffer);

                            INDESADVHeader_LT.Get(INDESADVLine_LT."Document No.");
                            INDESADVHeader_LT.TestField("Document created", false);

                            INDESADVLine_LT."Manual Archived" := true;
                            INDESADVLine_LT.Modify();
                            INDESADVLine_LT.Delete(true);
                        end;

                    INPRICATHeader_LT.TableName():
                        begin
                            FieldRef1_LFR := RecRefToMove_PTR.Field(INPRICATHeader_LT.FieldNo("No."));
                            INPRICATHeader_LT.ReadIsolation := INPRICATHeader_LT.ReadIsolation::UpdLock;
                            INPRICATHeader_LT.Get(Format(FieldRef1_LFR.Value()));

                            INPRICATLine_LT.Reset();
                            INPRICATLine_LT.SetRange("Document No.", INPRICATHeader_LT."No.");

                            if not INPRICATLine_LT.IsEmpty() then
                                INPRICATLine_LT.ModifyAll("Manual Archived", true);

                            INPRICATHeader_LT.Delete(true);
                        end;

                    INSLSRPTHeader_LT.TableName():
                        begin
                            FieldRef1_LFR := RecRefToMove_PTR.Field(INSLSRPTHeader_LT.FieldNo("No."));
                            INSLSRPTHeader_LT.ReadIsolation := INSLSRPTHeader_LT.ReadIsolation::UpdLock;
                            INSLSRPTHeader_LT.Get(Format(FieldRef1_LFR.Value()));
                            INSLSRPTHeader_LT.TestField("Document created", false);

                            INSLSRPTLine_LT.Reset();
                            INSLSRPTLine_LT.SetRange("Document No.", INSLSRPTHeader_LT."No.");

                            if not INSLSRPTLine_LT.IsEmpty() then
                                INSLSRPTLine_LT.ModifyAll("Manual Archived", true);

                            INSLSRPTHeader_LT."Manual Archived" := true;
                            INSLSRPTHeader_LT.Modify();
                            INSLSRPTHeader_LT.Delete(true);
                        end;

                    INSLSRPTLine_LT.TableName():
                        begin
                            FieldRef1_LFR := RecRefToMove_PTR.Field(INSLSRPTLine_LT.FieldNo("Document No."));
                            FieldRef2_LFR := RecRefToMove_PTR.Field(INSLSRPTLine_LT.FieldNo("Line No."));
                            Evaluate(IntegerBuffer, Format(FieldRef2_LFR.Value()));

                            INSLSRPTLine_LT.ReadIsolation := INSLSRPTLine_LT.ReadIsolation::UpdLock;
                            INSLSRPTLine_LT.Get(Format(FieldRef1_LFR.Value()), IntegerBuffer);

                            INSLSRPTHeader_LT.Get(INSLSRPTLine_LT."Document No.");
                            INSLSRPTHeader_LT.TestField("Document created", false);

                            INSLSRPTLine_LT."Manual Archived" := true;
                            INSLSRPTLine_LT.Modify();
                            INSLSRPTLine_LT.Delete(true);
                        end;

                    ININVRPTHeader_LT.TableName():
                        begin
                            FieldRef1_LFR := RecRefToMove_PTR.Field(ININVRPTHeader_LT.FieldNo("No."));

                            ININVRPTHeader_LT.ReadIsolation := ININVRPTHeader_LT.ReadIsolation::UpdLock;
                            ININVRPTHeader_LT.Get(Format(FieldRef1_LFR.Value()));
                            ININVRPTHeader_LT.TestField("Document created", false);

                            ININVRPTLine_LT.Reset();
                            ININVRPTLine_LT.SetRange("Document No.", ININVRPTHeader_LT."No.");

                            if not ININVRPTLine_LT.IsEmpty() then
                                ININVRPTLine_LT.ModifyAll("Manual Archived", true);

                            ININVRPTHeader_LT."Manual Archived" := true;
                            ININVRPTHeader_LT.Modify();
                            ININVRPTHeader_LT.Delete(true);
                        end;

                    ININVRPTLine_LT.TableName():
                        begin
                            FieldRef1_LFR := RecRefToMove_PTR.Field(ININVRPTLine_LT.FieldNo("Document No."));
                            FieldRef2_LFR := RecRefToMove_PTR.Field(ININVRPTLine_LT.FieldNo("Line No."));
                            Evaluate(IntegerBuffer, Format(FieldRef2_LFR.Value()));

                            ININVRPTLine_LT.ReadIsolation := ININVOICLine_LT.ReadIsolation::UpdLock;
                            ININVRPTLine_LT.Get(Format(FieldRef1_LFR.Value()), IntegerBuffer);

                            ININVRPTHeader_LT.Get(ININVRPTLine_LT."Document No.");
                            ININVRPTHeader_LT.TestField("Document created", false);

                            ININVRPTLine_LT."Manual Archived" := true;
                            ININVRPTLine_LT.Modify();
                            ININVRPTLine_LT.Delete(true);
                        end;

                    ININVOICHeader_LT.TableName():
                        begin
                            FieldRef1_LFR := RecRefToMove_PTR.Field(ININVOICHeader_LT.FieldNo("No."));

                            ININVOICHeader_LT.ReadIsolation := ININVOICHeader_LT.ReadIsolation::UpdLock;
                            ININVOICHeader_LT.Get(Format(FieldRef1_LFR.Value()));
                            ININVOICHeader_LT.TestField("Document created", false);

                            ININVOICLine_LT.Reset();
                            ININVOICLine_LT.SetRange("Document No.", ININVRPTHeader_LT."No.");

                            if not ININVOICLine_LT.IsEmpty() then
                                ININVOICLine_LT.ModifyAll("Manual Archived", true);

                            ININVOICHeader_LT."Manual Archived" := true;
                            ININVOICHeader_LT.Modify();
                            ININVOICHeader_LT.Delete(true);
                        end;

                    ININVOICLine_LT.TableName():
                        begin
                            FieldRef1_LFR := RecRefToMove_PTR.Field(ININVOICLine_LT.FieldNo("Document No."));
                            FieldRef2_LFR := RecRefToMove_PTR.Field(ININVOICLine_LT.FieldNo("Line No."));
                            Evaluate(IntegerBuffer, Format(FieldRef2_LFR.Value()));

                            ININVOICLine_LT.ReadIsolation := ININVOICLine_LT.ReadIsolation::UpdLock;
                            ININVOICLine_LT.Get(Format(FieldRef1_LFR.Value()), IntegerBuffer);

                            ININVOICHeader_LT.Get(ININVOICLine_LT."Document No.");
                            ININVOICHeader_LT.TestField("Document created", false);

                            ININVOICLine_LT."Manual Archived" := true;
                            ININVOICLine_LT.Modify();
                            ININVOICLine_LT.Delete(true);
                        end;

                    INORDERSHeader_LT.TableName():
                        begin
                            FieldRef1_LFR := RecRefToMove_PTR.Field(INORDERSHeader_LT.FieldNo("No."));

                            INORDERSHeader_LT.ReadIsolation := INORDERSHeader_LT.ReadIsolation::UpdLock;
                            INORDERSHeader_LT.Get(Format(FieldRef1_LFR.Value()));
                            INORDERSHeader_LT.TestField("Document created", false);

                            INORDERSLine_LT.Reset();
                            INORDERSLine_LT.SetRange("Document No.", INORDERSHeader_LT."No.");

                            if not INORDERSLine_LT.IsEmpty() then
                                INORDERSLine_LT.ModifyAll("Manual Archived", true);

                            INORDERSHeader_LT."Manual Archived" := true;
                            INORDERSHeader_LT.Modify();
                            INORDERSHeader_LT.Delete(true);
                        end;

                    else
                        this.OnMoveEDIRecordManualToArchiveElseCase(RecRefToMove_PTR);
                end;
                DialogMgt_LC.UpdateDialog(0);
            until RecRefToMove_PTR.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    procedure MoveEDIRecordToArchive(RecRefToMove_PTR: RecordRef)
    var
        EDIErrorCodesAssArchive_LT: Record "BET FN EDI Error Codes  Arch";
        EDIErrorCodesAssigned_LT: Record "BET FN EDI Error Codes Assgd";
        INDESADVHeader_LT: Record "BET FN IN DESADV Header";
        INDESADVHeaderArchive_LT: Record "BET FN IN DESADV Header Arch";
        INDESADVLine_LT: Record "BET FN IN DESADV Line";
        INDESADVLineArchive_LT: Record "BET FN IN DESADV Line Arch";
        ININVOICHeaderExtArchive_LT: Record "BET FN IN INVOIC Hdr Ext Arch";
        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
        ININVOICHeaderArchive_LT: Record "BET FN IN INVOIC Header Arch";
        ININVOICHeaderExtension_LT: Record "BET FN IN INVOIC Header Ext";
        ININVOICLine_LT: Record "BET FN IN INVOIC Line";
        ININVOICLineArchive_LT: Record "BET FN IN INVOIC Line Archive";
        ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
        ININVRPTHeaderArchive_LT: Record "BET FN IN INVRPT Header Arch";
        ININVRPTLine_LT: Record "BET FN IN INVRPT Line";
        ININVRPTLineArchive_LT: Record "BET FN IN INVRPT Line Archive";
        INORDERSHeader_LT: Record "BET FN IN ORDERS Header";
        INORDERSHeaderArchive_LT: Record "BET FN IN ORDERS Header Arch";
        INORDERSLine_LT: Record "BET FN IN Orders Line";
        INORDERSLineArchive2_LT: Record "BET FN IN ORDERS Line Archive2";
        INORDRSPHeaderArchive_LT: Record "BET FN IN ORDRSP Hdr Archive";
        INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
        INORDRSPLine_LT: Record "BET FN IN ORDRSP Line";
        INORDRSPLineArchive_LT: Record "BET FN IN ORDRSP Line Archive";
        INPRICATLine_LT: Record "BET FN IN PRICAT Line";
        INPRICATLineArchive_LT: Record "BET FN IN PRICAT Line Archive";
        INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
        INSLSRPTHeaderArchive_LT: Record "BET FN IN SLSRPT Header Arch";
        INSLSRPTLine_LT: Record "BET FN IN SLSRPT Line";
        INSLSRPTLineArchive_LT: Record "BET FN IN SLSRPT Line Archive";
        FieldRef1_LFR: FieldRef;
        FieldRef2_LFR: FieldRef;
        FieldRef3_LFR: FieldRef;
        FieldRef4_LFR: FieldRef;
        IntegerBuffer_L: Integer;
        IntegerBuffer2: Integer;
    begin
        case RecRefToMove_PTR.Name() of
            INORDRSPHeader_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(INORDRSPHeader_LT.FieldNo("No."));
                    INORDRSPHeader_LT.Get(Format(FieldRef1_LFR.Value()));

                    INORDRSPHeaderArchive_LT.Reset();
                    INORDRSPHeaderArchive_LT.SetRange("No.", INORDRSPHeader_LT."No.");
                    if INORDRSPHeaderArchive_LT.FindLast() then
                        IntegerBuffer_L := INORDRSPHeaderArchive_LT."Version No."
                    else
                        IntegerBuffer_L := 0;
                    INORDRSPHeaderArchive_LT.Reset();

                    INORDRSPHeaderArchive_LT.Init();
                    INORDRSPHeaderArchive_LT.TransferFields(INORDRSPHeader_LT);
                    INORDRSPHeaderArchive_LT."Time Archived" := Time();
                    INORDRSPHeaderArchive_LT."Date Archived" := WorkDate();
                    INORDRSPHeaderArchive_LT."Archived By" := this.BETFNHelpersGeneral.ReturnUserId();
                    INORDRSPHeaderArchive_LT."Version No." := IntegerBuffer_L + 1;
                    INORDRSPHeaderArchive_LT.Insert();
                end;
            INORDRSPLine_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(INORDRSPLine_LT.FieldNo("Document No."));
                    FieldRef2_LFR := RecRefToMove_PTR.Field(INORDRSPLine_LT.FieldNo("Line No."));
                    Evaluate(IntegerBuffer2, Format(FieldRef2_LFR.Value()));
                    INORDRSPLine_LT.Get(Format(FieldRef1_LFR.Value()), IntegerBuffer2);

                    INORDRSPLineArchive_LT.Reset();
                    INORDRSPLineArchive_LT.SetRange("Document No.", INORDRSPLine_LT."Document No.");
                    INORDRSPLineArchive_LT.SetRange("Line No.", INORDRSPLine_LT."Line No.");
                    if INORDRSPLineArchive_LT.FindLast() then
                        IntegerBuffer_L := INORDRSPLineArchive_LT."Version No."
                    else
                        IntegerBuffer_L := 0;
                    INORDRSPLineArchive_LT.Reset();

                    INORDRSPLineArchive_LT.Init();
                    INORDRSPLineArchive_LT.TransferFields(INORDRSPLine_LT);
                    INORDRSPLineArchive_LT."Time Archived" := Time();
                    INORDRSPLineArchive_LT."Date Archived" := WorkDate();
                    INORDRSPLineArchive_LT."Archived By" := this.BETFNHelpersGeneral.ReturnUserId();
                    INORDRSPLineArchive_LT."Version No." := IntegerBuffer_L + 1;
                    INORDRSPLineArchive_LT.Insert();
                end;
            INDESADVHeader_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(INDESADVHeader_LT.FieldNo("No."));
                    INDESADVHeader_LT.Get(Format(FieldRef1_LFR.Value()));

                    INDESADVHeaderArchive_LT.Reset();
                    INDESADVHeaderArchive_LT.SetRange("No.", INDESADVHeader_LT."No.");
                    if INDESADVHeaderArchive_LT.FindLast() then
                        IntegerBuffer_L := INDESADVHeaderArchive_LT."Version No."
                    else
                        IntegerBuffer_L := 0;
                    INDESADVHeaderArchive_LT.Reset();

                    INDESADVHeaderArchive_LT.Init();
                    INDESADVHeaderArchive_LT.TransferFields(INDESADVHeader_LT);
                    INDESADVHeaderArchive_LT."Time Archived" := Time();
                    INDESADVHeaderArchive_LT."Date Archived" := WorkDate();
                    INDESADVHeaderArchive_LT."Archived By" := this.BETFNHelpersGeneral.ReturnUserId();
                    INDESADVHeaderArchive_LT."Version No." := IntegerBuffer_L + 1;
                    INDESADVHeaderArchive_LT.Insert();
                end;
            INDESADVLine_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(INDESADVLine_LT.FieldNo("Document No."));
                    FieldRef2_LFR := RecRefToMove_PTR.Field(INDESADVLine_LT.FieldNo("Line No."));
                    Evaluate(IntegerBuffer2, Format(FieldRef2_LFR.Value()));
                    INDESADVLine_LT.Get(Format(FieldRef1_LFR.Value()), IntegerBuffer2);

                    INDESADVLineArchive_LT.Reset();
                    INDESADVLineArchive_LT.SetRange("Document No.", INDESADVLine_LT."Document No.");
                    INDESADVLineArchive_LT.SetRange("Line No.", INDESADVLine_LT."Line No.");
                    if INDESADVLineArchive_LT.FindLast() then
                        IntegerBuffer_L := INDESADVLineArchive_LT."Version No."
                    else
                        IntegerBuffer_L := 0;
                    INDESADVLineArchive_LT.Reset();

                    INDESADVLineArchive_LT.Init();
                    INDESADVLineArchive_LT.TransferFields(INDESADVLine_LT);
                    INDESADVLineArchive_LT."Time Archived" := Time();
                    INDESADVLineArchive_LT."Date Archived" := WorkDate();
                    INDESADVLineArchive_LT."Archived By" := this.BETFNHelpersGeneral.ReturnUserId();
                    INDESADVLineArchive_LT."Version No." := IntegerBuffer_L + 1;
                    INDESADVLineArchive_LT.Insert();
                end;
            INPRICATLine_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(INPRICATLine_LT.FieldNo("Document No."));
                    FieldRef2_LFR := RecRefToMove_PTR.Field(INPRICATLine_LT.FieldNo("Line No."));
                    Evaluate(IntegerBuffer2, Format(FieldRef2_LFR.Value()));
                    INPRICATLine_LT.Get(Format(FieldRef1_LFR.Value()), IntegerBuffer2);

                    INPRICATLineArchive_LT.Reset();
                    INPRICATLineArchive_LT.SetRange("Document No.", INPRICATLine_LT."Document No.");
                    INPRICATLineArchive_LT.SetRange("Line No.", INPRICATLine_LT."Line No.");
                    if INPRICATLineArchive_LT.FindLast() then
                        IntegerBuffer_L := INPRICATLineArchive_LT."Version No."
                    else
                        IntegerBuffer_L := 0;
                    INPRICATLineArchive_LT.Reset();

                    INPRICATLineArchive_LT.Init();
                    INPRICATLineArchive_LT.TransferFields(INPRICATLine_LT);
                    INPRICATLineArchive_LT."Time Archived" := Time();
                    INPRICATLineArchive_LT."Date Archived" := WorkDate();
                    INPRICATLineArchive_LT."Archived By" := this.BETFNHelpersGeneral.ReturnUserId();
                    INPRICATLineArchive_LT."Version No." := IntegerBuffer_L + 1;
                    INPRICATLineArchive_LT.Insert();
                end;
            ININVOICHeader_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(ININVOICHeader_LT.FieldNo("No."));
                    ININVOICHeader_LT.Get(Format(FieldRef1_LFR.Value()));

                    ININVOICHeaderArchive_LT.Reset();
                    ININVOICHeaderArchive_LT.SetRange("No.", ININVOICHeader_LT."No.");
                    if ININVOICHeaderArchive_LT.FindLast() then
                        IntegerBuffer_L := ININVOICHeaderArchive_LT."Version No."
                    else
                        IntegerBuffer_L := 0;
                    ININVOICHeaderArchive_LT.Reset();

                    ININVOICHeaderArchive_LT.Init();
                    ININVOICHeaderArchive_LT.TransferFields(ININVOICHeader_LT);
                    ININVOICHeaderArchive_LT."Time Archived" := Time();
                    ININVOICHeaderArchive_LT."Date Archived" := WorkDate();
                    ININVOICHeaderArchive_LT."Archived By" := this.BETFNHelpersGeneral.ReturnUserId();
                    ININVOICHeaderArchive_LT."Version No." := IntegerBuffer_L + 1;
                    ININVOICHeaderArchive_LT.Insert();
                end;
            ININVOICHeaderExtension_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(ININVOICHeaderExtension_LT.FieldNo("No."));
                    ININVOICHeaderExtension_LT.Get(Format(FieldRef1_LFR.Value()));

                    ININVOICHeaderExtArchive_LT.Reset();
                    ININVOICHeaderExtArchive_LT.SetRange("No.", ININVOICHeaderExtension_LT."No.");
                    if ININVOICHeaderExtArchive_LT.FindLast() then
                        IntegerBuffer_L := ININVOICHeaderExtArchive_LT."Version No."
                    else
                        IntegerBuffer_L := 0;
                    ININVOICHeaderExtArchive_LT.Reset();

                    ININVOICHeaderExtArchive_LT.Init();
                    ININVOICHeaderExtArchive_LT.TransferFields(ININVOICHeaderExtension_LT);
                    ININVOICHeaderExtArchive_LT."Time Archived" := Time();
                    ININVOICHeaderExtArchive_LT."Date Archived" := WorkDate();
                    ININVOICHeaderExtArchive_LT."Archived By" := this.BETFNHelpersGeneral.ReturnUserId();
                    ININVOICHeaderExtArchive_LT."Version No." := IntegerBuffer_L + 1;
                    ININVOICHeaderExtArchive_LT.Insert();
                end;
            ININVOICLine_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(ININVOICLine_LT.FieldNo("Document No."));
                    FieldRef2_LFR := RecRefToMove_PTR.Field(ININVOICLine_LT.FieldNo("Line No."));
                    Evaluate(IntegerBuffer2, Format(FieldRef2_LFR.Value()));
                    ININVOICLine_LT.Get(Format(FieldRef1_LFR.Value()), IntegerBuffer2);

                    ININVOICLineArchive_LT.Reset();
                    ININVOICLineArchive_LT.SetRange("Document No.", ININVOICLine_LT."Document No.");
                    ININVOICLineArchive_LT.SetRange("Line No.", ININVOICLine_LT."Line No.");
                    if ININVOICLineArchive_LT.FindLast() then
                        IntegerBuffer_L := ININVOICLineArchive_LT."Version No."
                    else
                        IntegerBuffer_L := 0;
                    ININVOICLineArchive_LT.Reset();

                    ININVOICLineArchive_LT.Init();
                    ININVOICLineArchive_LT.TransferFields(ININVOICLine_LT);
                    ININVOICLineArchive_LT."Time Archived" := Time();
                    ININVOICLineArchive_LT."Date Archived" := WorkDate();
                    ININVOICLineArchive_LT."Archived By" := this.BETFNHelpersGeneral.ReturnUserId();
                    ININVOICLineArchive_LT."Version No." := IntegerBuffer_L + 1;
                    ININVOICLineArchive_LT.Insert();
                end;
            INORDERSHeader_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(INORDERSHeader_LT.FieldNo("No."));
                    INORDERSHeader_LT.Get(Format(FieldRef1_LFR.Value()));

                    INORDERSHeaderArchive_LT.Reset();
                    INORDERSHeaderArchive_LT.SetRange("No.", INORDERSHeader_LT."No.");
                    if INORDERSHeaderArchive_LT.FindLast() then
                        IntegerBuffer_L := INORDERSHeaderArchive_LT."Version No."
                    else
                        IntegerBuffer_L := 0;
                    INORDERSHeaderArchive_LT.Reset();

                    INORDERSHeaderArchive_LT.Init();
                    INORDERSHeaderArchive_LT.TransferFields(INORDERSHeader_LT);
                    INORDERSHeaderArchive_LT."Time Archived" := Time();
                    INORDERSHeaderArchive_LT."Date Archived" := WorkDate();
                    INORDERSHeaderArchive_LT."Archived By" := this.BETFNHelpersGeneral.ReturnUserId();
                    INORDERSHeaderArchive_LT."Version No." := IntegerBuffer_L + 1;
                    INORDERSHeaderArchive_LT.Insert();
                end;
            INORDERSLine_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(INORDERSLine_LT.FieldNo("Document No."));
                    FieldRef2_LFR := RecRefToMove_PTR.Field(INORDERSLine_LT.FieldNo("Line No."));
                    Evaluate(IntegerBuffer2, Format(FieldRef2_LFR.Value()));
                    INORDERSLine_LT.Get(Format(FieldRef1_LFR.Value()), IntegerBuffer2);

                    INORDERSLineArchive2_LT.Reset();
                    INORDERSLineArchive2_LT.SetRange("Document No.", INORDERSLine_LT."Document No.");
                    INORDERSLineArchive2_LT.SetRange("Line No.", INORDERSLine_LT."Line No.");
                    if INORDERSLineArchive2_LT.FindLast() then
                        IntegerBuffer_L := INORDERSLineArchive2_LT."Version No."
                    else
                        IntegerBuffer_L := 0;
                    INORDERSLineArchive2_LT.Reset();

                    INORDERSLineArchive2_LT.Init();
                    INORDERSLineArchive2_LT.TransferFields(INORDERSLine_LT);
                    INORDERSLineArchive2_LT."Time Archived" := Time();
                    INORDERSLineArchive2_LT."Date Archived" := WorkDate();
                    INORDERSLineArchive2_LT."Archived By" := this.BETFNHelpersGeneral.ReturnUserId();
                    INORDERSLineArchive2_LT."Version No." := IntegerBuffer_L + 1;
                    INORDERSLineArchive2_LT.Insert();
                end;
            INSLSRPTHeader_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(INSLSRPTHeader_LT.FieldNo("No."));
                    INSLSRPTHeader_LT.Get(Format(FieldRef1_LFR.Value()));

                    INSLSRPTHeaderArchive_LT.Reset();
                    INSLSRPTHeaderArchive_LT.SetRange("No.", INSLSRPTHeader_LT."No.");
                    if INSLSRPTHeaderArchive_LT.FindLast() then
                        IntegerBuffer_L := INSLSRPTHeaderArchive_LT."Version No."
                    else
                        IntegerBuffer_L := 0;
                    INSLSRPTHeaderArchive_LT.Reset();

                    INSLSRPTHeaderArchive_LT.Init();
                    INSLSRPTHeaderArchive_LT.TransferFields(INSLSRPTHeader_LT);
                    INSLSRPTHeaderArchive_LT."Time Archived" := Time();
                    INSLSRPTHeaderArchive_LT."Date Archived" := WorkDate();
                    INSLSRPTHeaderArchive_LT."Archived By" := this.BETFNHelpersGeneral.ReturnUserId();
                    INSLSRPTHeaderArchive_LT."Version No." := IntegerBuffer_L + 1;
                    INSLSRPTHeaderArchive_LT.Insert();
                end;
            INSLSRPTLine_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(INSLSRPTLine_LT.FieldNo("Document No."));
                    FieldRef2_LFR := RecRefToMove_PTR.Field(INSLSRPTLine_LT.FieldNo("Line No."));
                    Evaluate(IntegerBuffer2, Format(FieldRef2_LFR.Value()));
                    INSLSRPTLine_LT.Get(Format(FieldRef1_LFR.Value()), IntegerBuffer2);

                    INSLSRPTLineArchive_LT.Reset();
                    INSLSRPTLineArchive_LT.SetRange("Document No.", INSLSRPTLine_LT."Document No.");
                    INSLSRPTLineArchive_LT.SetRange("Line No.", INSLSRPTLine_LT."Line No.");
                    if INSLSRPTLineArchive_LT.FindLast() then
                        IntegerBuffer_L := INSLSRPTLineArchive_LT."Version No."
                    else
                        IntegerBuffer_L := 0;
                    INSLSRPTLineArchive_LT.Reset();

                    INSLSRPTLineArchive_LT.Init();
                    INSLSRPTLineArchive_LT.TransferFields(INSLSRPTLine_LT);
                    INSLSRPTLineArchive_LT."Time Archived" := Time();
                    INSLSRPTLineArchive_LT."Date Archived" := WorkDate();
                    INSLSRPTLineArchive_LT."Archived By" := this.BETFNHelpersGeneral.ReturnUserId();
                    INSLSRPTLineArchive_LT."Version No." := IntegerBuffer_L + 1;
                    INSLSRPTLineArchive_LT.Insert();
                end;
            ININVRPTHeader_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(ININVRPTHeader_LT.FieldNo("No."));
                    ININVRPTHeader_LT.Get(Format(FieldRef1_LFR.Value()));

                    ININVRPTHeaderArchive_LT.Reset();
                    ININVRPTHeaderArchive_LT.SetRange("No.", ININVRPTHeader_LT."No.");
                    if ININVRPTHeaderArchive_LT.FindLast() then
                        IntegerBuffer_L := ININVRPTHeaderArchive_LT."Version No."
                    else
                        IntegerBuffer_L := 0;
                    ININVRPTHeaderArchive_LT.Reset();

                    ININVRPTHeaderArchive_LT.Init();
                    ININVRPTHeaderArchive_LT.TransferFields(ININVRPTHeader_LT);
                    ININVRPTHeaderArchive_LT."Time Archived" := Time();
                    ININVRPTHeaderArchive_LT."Date Archived" := WorkDate();
                    ININVRPTHeaderArchive_LT."Archived By" := this.BETFNHelpersGeneral.ReturnUserId();
                    ININVRPTHeaderArchive_LT."Version No." := IntegerBuffer_L + 1;
                    ININVRPTHeaderArchive_LT.Insert();
                end;
            ININVRPTLine_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(ININVRPTLine_LT.FieldNo("Document No."));
                    FieldRef2_LFR := RecRefToMove_PTR.Field(ININVRPTLine_LT.FieldNo("Line No."));
                    Evaluate(IntegerBuffer2, Format(FieldRef2_LFR.Value()));
                    ININVRPTLine_LT.Get(Format(FieldRef1_LFR.Value()), IntegerBuffer2);

                    ININVRPTLineArchive_LT.Reset();
                    ININVRPTLineArchive_LT.SetRange("Document No.", ININVRPTLine_LT."Document No.");
                    ININVRPTLineArchive_LT.SetRange("Line No.", ININVRPTLine_LT."Line No.");
                    if ININVRPTLineArchive_LT.FindLast() then
                        IntegerBuffer_L := ININVRPTLineArchive_LT."Version No."
                    else
                        IntegerBuffer_L := 0;
                    ININVRPTLineArchive_LT.Reset();

                    ININVRPTLineArchive_LT.Init();
                    ININVRPTLineArchive_LT.TransferFields(ININVRPTLine_LT);
                    ININVRPTLineArchive_LT."Time Archived" := Time();
                    ININVRPTLineArchive_LT."Date Archived" := WorkDate();
                    ININVRPTLineArchive_LT."Archived By" := this.BETFNHelpersGeneral.ReturnUserId();
                    ININVRPTLineArchive_LT."Version No." := IntegerBuffer_L + 1;
                    ININVRPTLineArchive_LT.Insert();
                end;

            EDIErrorCodesAssigned_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(EDIErrorCodesAssigned_LT.FieldNo("Source Type"));
                    FieldRef2_LFR := RecRefToMove_PTR.Field(EDIErrorCodesAssigned_LT.FieldNo("Source No."));
                    FieldRef3_LFR := RecRefToMove_PTR.Field(EDIErrorCodesAssigned_LT.FieldNo("Source Line No."));
                    FieldRef4_LFR := RecRefToMove_PTR.Field(EDIErrorCodesAssigned_LT.FieldNo("Entry No."));
#pragma warning disable AL0719
                    EDIErrorCodesAssigned_LT.Get(FieldRef1_LFR.Value(), FieldRef2_LFR.Value(), FieldRef3_LFR.Value(), FieldRef4_LFR.Value());
#pragma warning restore AL0719

                    EDIErrorCodesAssArchive_LT.Reset();
                    EDIErrorCodesAssArchive_LT.SetRange("Source Type", EDIErrorCodesAssigned_LT."Source Type");
                    EDIErrorCodesAssArchive_LT.SetRange("Source No.", EDIErrorCodesAssigned_LT."Source No.");
                    EDIErrorCodesAssArchive_LT.SetRange("Source Line No.", EDIErrorCodesAssigned_LT."Source Line No.");
                    EDIErrorCodesAssArchive_LT.SetRange("Entry No.", EDIErrorCodesAssigned_LT."Entry No.");
                    if EDIErrorCodesAssArchive_LT.FindLast() then
                        IntegerBuffer_L := EDIErrorCodesAssArchive_LT."Version No."
                    else
                        IntegerBuffer_L := 0;
                    EDIErrorCodesAssArchive_LT.Reset();

                    EDIErrorCodesAssArchive_LT.Init();
                    EDIErrorCodesAssArchive_LT.TransferFields(EDIErrorCodesAssigned_LT);
                    EDIErrorCodesAssArchive_LT."Time Archived" := Time();
                    EDIErrorCodesAssArchive_LT."Date Archived" := WorkDate();
                    EDIErrorCodesAssArchive_LT."Archived By" := this.BETFNHelpersGeneral.ReturnUserId();
                    EDIErrorCodesAssArchive_LT."Version No." := IntegerBuffer_L + 1;

                    EDIErrorCodesAssArchive_LT.Insert();
                end;
            else
                this.OnMoveEDIRecordToArchiveElseCase(RecRefToMove_PTR);
        end;
    end;

    procedure PadStringfromLeft(StringToPad_P: Text[250]; Filler_P: Text[1]; Length_P: Integer): Text[250]
    var
        StringToPadBuffer: Text;
        OverflowErr: Label 'The lenght couldn''t be more that 250.';
    begin
        if Length_P > 250 then
            Error(OverflowErr);
        StringToPadBuffer := StringToPad_P;
        while StrLen(StringToPadBuffer) < Length_P do
            StringToPadBuffer := Filler_P + StringToPadBuffer;

        StringToPad_P := CopyStr(StringToPadBuffer, 1, 250);
        exit(StringToPad_P);
    end;

    procedure RemoveBOM(var Line_P: Text)
    var
        CharBuffer_L: Char;
    begin
        //BOM am Begin von UTF-8 Files hinzufuegen
        if Line_P = '' then
            exit;

        CharBuffer_L := Line_P[1];
        if CharBuffer_L = 65279 then
            Line_P := CopyStr(Line_P, 2);
    end;

    procedure RollbackImport(TableNo_P: Integer; EventNo_P: Code[20])
    var
        INDESADVHeader_LT: Record "BET FN IN DESADV Header";
        INDESADVLine_LT: Record "BET FN IN DESADV Line";
        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
        ININVOICHeaderExtension_LT: Record "BET FN IN INVOIC Header Ext";
        ININVOICLine_LT: Record "BET FN IN INVOIC Line";
        ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
        ININVRPTLine_LT: Record "BET FN IN INVRPT Line";
        INORDERSHeader_LT: Record "BET FN IN ORDERS Header";
        INORDERSLine_LT: Record "BET FN IN Orders Line";
        INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
        INORDRSPLine_LT: Record "BET FN IN ORDRSP Line";
        INPRICATHeader_LT: Record "BET FN IN PRICAT Header";
        INPRICALine_LT: Record "BET FN IN PRICAT Line";
        INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
        INSLSRPTLine_LT: Record "BET FN IN SLSRPT Line";
    begin
        // kein Kopf.deleteall(true) möglich wegen evtl. Archivierung

        case TableNo_P of
            Database::"BET FN IN PRICAT Header":
                begin
                    INPRICATHeader_LT.Reset();
                    INPRICATHeader_LT.SetRange(INPRICATHeader_LT."Event No.", EventNo_P);
                    if INPRICATHeader_LT.Find('-') then begin
                        repeat
                            INPRICALine_LT.Reset();
                            INPRICALine_LT.SetRange("Document No.", INPRICATHeader_LT."No.");
                            INPRICALine_LT.DeleteAll();
                        until INPRICATHeader_LT.Next() = 0;
                        INPRICATHeader_LT.DeleteAll();
                    end;
                end;
            Database::"BET FN IN ORDERS Header":
                begin
                    INORDERSHeader_LT.Reset();
                    INORDERSHeader_LT.SetRange(INORDERSHeader_LT."Event No.", EventNo_P);
                    if INORDERSHeader_LT.Find('-') then begin
                        repeat
                            INORDERSLine_LT.Reset();
                            INORDERSLine_LT.SetRange("Document No.", INORDERSHeader_LT."No.");
                            INORDERSLine_LT.DeleteAll();
                        until INORDERSHeader_LT.Next() = 0;
                        INORDERSHeader_LT.DeleteAll();
                    end;
                end;
            Database::"BET FN IN SLSRPT Header":
                begin
                    INSLSRPTHeader_LT.Reset();
                    INSLSRPTHeader_LT.SetRange(INSLSRPTHeader_LT."Event No.", EventNo_P);
                    if INSLSRPTHeader_LT.Find('-') then begin
                        repeat
                            INSLSRPTLine_LT.Reset();
                            INSLSRPTLine_LT.SetRange("Document No.", INSLSRPTHeader_LT."No.");
                            INSLSRPTLine_LT.DeleteAll();
                        until INSLSRPTHeader_LT.Next() = 0;
                        INSLSRPTHeader_LT.DeleteAll();
                    end;
                end;
            Database::"BET FN IN INVRPT Header":
                begin
                    ININVRPTHeader_LT.Reset();
                    ININVRPTHeader_LT.SetRange(ININVRPTHeader_LT."Event No.", EventNo_P);
                    if ININVRPTHeader_LT.Find('-') then begin
                        repeat
                            ININVRPTLine_LT.Reset();
                            ININVRPTLine_LT.SetRange("Document No.", ININVRPTHeader_LT."No.");
                            ININVRPTLine_LT.DeleteAll();
                        until ININVRPTHeader_LT.Next() = 0;
                        ININVRPTHeader_LT.DeleteAll();
                    end;
                end;
            Database::"BET FN IN ORDRSP Header":
                begin
                    INORDRSPHeader_LT.Reset();
                    INORDRSPHeader_LT.SetRange(INORDRSPHeader_LT."Event No.", EventNo_P);
                    if INORDRSPHeader_LT.Find('-') then begin
                        repeat
                            INORDRSPLine_LT.Reset();
                            INORDRSPLine_LT.SetRange("Document No.", INORDRSPHeader_LT."No.");
                            INORDRSPLine_LT.DeleteAll();
                        until INORDRSPHeader_LT.Next() = 0;
                        INORDRSPHeader_LT.DeleteAll();
                    end;
                end;
            Database::"BET FN IN INVOIC Header":
                begin
                    ININVOICHeader_LT.Reset();
                    ININVOICHeader_LT.SetRange(ININVOICHeader_LT."Event No.", EventNo_P);
                    if ININVOICHeader_LT.Find('-') then begin
                        repeat
                            ININVOICLine_LT.Reset();
                            ININVOICLine_LT.SetRange("Document No.", ININVOICHeader_LT."No.");
                            ININVOICLine_LT.DeleteAll();

                            if ININVOICHeaderExtension_LT.Get(ININVOICHeader_LT."No.") then
                                ININVOICHeaderExtension_LT.Delete();
                        until ININVOICHeader_LT.Next() = 0;
                        ININVOICHeader_LT.DeleteAll();
                    end;
                end;
            Database::"BET FN IN DESADV Header":
                begin
                    INDESADVHeader_LT.Reset();
                    INDESADVHeader_LT.SetRange(INDESADVHeader_LT."Event No.", EventNo_P);
                    if INDESADVHeader_LT.Find('-') then begin
                        repeat
                            INDESADVLine_LT.Reset();
                            INDESADVLine_LT.SetRange("Document No.", INDESADVHeader_LT."No.");
                            INDESADVLine_LT.DeleteAll();
                        until INDESADVHeader_LT.Next() = 0;
                        INDESADVHeader_LT.DeleteAll();
                    end;
                end;
        end;
    end;

    procedure SetSkipError(SetSkipError_P: Boolean)
    begin
        this.SkipError_G := SetSkipError_P;
    end;

    [Obsolete('#32318 Pending removal - Procedure SetSkipGetStamp(..) is useless - set paremeter newer used', '24.2')]
    procedure SetSkipGetStamp(NewSkipGetStamp_P: Boolean)
    begin
#pragma warning disable AA0206
        this.SkipGetStamp_G := NewSkipGetStamp_P;
#pragma warning restore AA0206
    end;

    procedure StartEdiBatchProcessMgt(SourceType_P: Text[6]; FromImport_P: Boolean; HideDialog_P: Boolean): Boolean
    var
        EDIProcessBatchMgt_LC: Codeunit "BET FN EDI Process Batch Mgt";
    begin
        //Startet die Verarbeitung von EDI-Nachrichten..
        Commit();
        Clear(EDIProcessBatchMgt_LC);
        EDIProcessBatchMgt_LC.SetSourceType(SourceType_P, FromImport_P, HideDialog_P);
        if EDIProcessBatchMgt_LC.Run() then begin
            Commit();
            exit(true);
        end;

        Commit();
        exit(false);
    end;

    procedure StartEdiProcessMgt(SourceType_P: Integer; SourceNo_P: Code[20]; SourceLineEntryNo_P: Integer; FromImport_P: Boolean; HideDialog_P: Boolean): Boolean
    var
        EDIProcessMgt_LC: Codeunit "BET FN EDI Process Mgt";
    begin
        //Startet die Verarbeitung von EDI-Nachrichten..
        Commit();
        Clear(EDIProcessMgt_LC);
        EDIProcessMgt_LC.SetParameter(SourceType_P, SourceNo_P, SourceLineEntryNo_P, FromImport_P, HideDialog_P);
        if EDIProcessMgt_LC.Run() then begin
            Commit();
            exit(true);
        end;

        Commit();
        exit(false);
    end;

    [Obsolete('#32422 The procedure is no longer needed.', '26.0')]
    procedure UpdateInboundConversions(VendorNo_P: Code[20]; EDIPartnerCode_P: Code[10])
    var
        EDIBrandConversion_LT: Record "BET FN EDI Brand Conversion";
        EDIColourConversion_LT: Record "BET FN EDI Colour Conversion";
#pragma warning disable AL0432
        EDIItemCategoryConversion: Record "BET FN EDI Item Category Conv";
#pragma warning restore AL0432
        EDIItemCategoryConversion_LT: Record "BET FN EDI Item Category Con";
        EDISeasonConversion_LT: Record "BET FN EDI Season Conversion";
        EDISizeConversion_LT: Record "BET FN EDI Size Conversion";
        BETFNFeatureKeyManagement: Codeunit "BET FN Feature Key Mgt";
    begin
        EDIColourConversion_LT.Reset();
        EDIColourConversion_LT.SetRange("Vendor No. internal", VendorNo_P);
        if not EDIColourConversion_LT.IsEmpty() then
            EDIColourConversion_LT.ModifyAll("EDI Partner Code", EDIPartnerCode_P);

        EDISizeConversion_LT.Reset();
        EDISizeConversion_LT.SetRange("Vendor No. internal", VendorNo_P);
        if not EDISizeConversion_LT.IsEmpty() then
            EDISizeConversion_LT.ModifyAll("EDI Partner Code", EDIPartnerCode_P);

        if BETFNFeatureKeyManagement.IsCronusEDIFieldLengthEnabled() = true then begin
            EDIItemCategoryConversion_LT.Reset();
            EDIItemCategoryConversion_LT.SetRange("Vendor No. internal", VendorNo_P);
            if not EDIItemCategoryConversion_LT.IsEmpty() then
                EDIItemCategoryConversion_LT.ModifyAll("EDI Partner Code", EDIPartnerCode_P);
        end else begin
            EDIItemCategoryConversion.Reset();
            EDIItemCategoryConversion.SetRange("Vendor No. internal", VendorNo_P);
            if not EDIItemCategoryConversion.IsEmpty() then
                EDIItemCategoryConversion.ModifyAll("EDI Partner Code", EDIPartnerCode_P);
        end;

        EDIBrandConversion_LT.Reset();
        EDIBrandConversion_LT.SetRange("Vendor No. internal", VendorNo_P);
        if not EDIBrandConversion_LT.IsEmpty() then
            EDIBrandConversion_LT.ModifyAll("EDI Partner Code", EDIPartnerCode_P);

        EDISeasonConversion_LT.Reset();
        EDISeasonConversion_LT.SetRange("Vendor No. internal", VendorNo_P);
        if not EDISeasonConversion_LT.IsEmpty() then
            EDISeasonConversion_LT.ModifyAll("EDI Partner Code", EDIPartnerCode_P);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetLastFieldNo(RecRef_LTR: RecordRef; var LastFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateLine(var RecRef_PTR: RecordRef; var Line_P: Text; StartFieldNo_P: Integer; EndFieldNo_P: Integer; ConstSeparator_P: Code[10]; AddBOM_P: Boolean; ConvertCharacters_P: Boolean; var EventPubReturn: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnMoveEDIRecordToArchiveElseCase(RecRefToMove: RecordRef)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnMoveEDIRecordManualToArchiveElseCase(RecRefToMove: RecordRef)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnGetEdiMessageTypeElseCase(MessageType: Text; BETFNEDISetup: Record "BET FN EDI Setup"; var Result: Enum "BET FN EDI Ev. Jnl. Doc. Type"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeConvertInternalPrice(InternalPrice: Decimal; var Result: Text[30]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetVATID(ParticipantType: Integer; InternalParticipantNo: Code[20]; ReturnOwnVATID: Boolean; var Result: Text[20]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckCustomerForOrderImport(Customer_PT: Record Customer; IsBilltoCustomer_P: Boolean; SourceType_P: Integer; SourceNo_P: Code[20]; SourceLineNo_P: Integer; var HasAtLeastOneError_P: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckCustomerForOrderImport(Customer_PT: Record Customer; IsBilltoCustomer_P: Boolean; SourceType_P: Integer; SourceNo_P: Code[20]; SourceLineNo_P: Integer; var HasAtLeastOneError_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckVendorBlockedChecked(VendorNo_P: Code[20]; var ErrorText_P: Text; var Return: Boolean; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('#33124 removed - The procedure is no longer needed.', '24.4')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetGLN(ParticipantType_P: Option; InternalParticipantNo_P: Code[20]; Ship_BillToCode_P: Code[10]; Parameter_P: Code[10]; var ErrorText_P: Text; var ReturnValue: Text[13]; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('#37238 Pending removal - Parameter_P is no longer needed, use local proc. "OnBeforeGetGLN3" instead', '25.4')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetGLN2(ParticipantType_P: Option; InternalParticipantNo_P: Code[20]; Ship_BillToCode_P: Code[10]; Parameter_P: Code[10]; var ErrorText_P: Text; SkipError_P: Boolean; var ReturnValue: Text[13]; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('#37690 Pending removal - option replaced by enum: use OnBeforeGetGLN.. instead', '25.5')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetGLN3(ParticipantType_P: Option; InternalParticipantNo_P: Code[20]; Ship_BillToCode_P: Code[10]; var ErrorText_P: Text; SkipError_P: Boolean; var ReturnValue: Text[13]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeRetrieveGLN(ParticipantType_P: Enum "BET FN EDI Source Part. Type"; InternalParticipantNo_P: Code[20];
                                                               Ship_BillToCode_P: Code[10]; var ErrorText_P: Text; SkipError_P: Boolean; var ReturnValue: Text[13]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateLineFieldWriteField(var RecRef_PTR: RecordRef; var Line_P: Text; ColIndex_L: Integer; ConstSeparator_P: Code[10]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeConvertEDIPrice(var EDIPriceString: Text; var CutToLength: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnGetGLNOnFilterGLNParticipants(var GLNParticipants: Record "BET FN GLN Participants"; ParticipantType_P: Enum "BET FN EDI Source Part. Type"; InternalParticipantNo: Code[20]; Ship_BillToCode: Code[10]; var SkipError: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnGetInternalParticipantNoOnFilterGLNParticipants(var GLNParticipants: Record "BET FN GLN Participants"; GLN: Code[13]; SourceType_P: Enum "BET FN EDI Source Part. Type")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnGetInternalParticipantNo2OnFilterGLNParticipants(var GLNParticipants: Record "BET FN GLN Participants"; GLN: Code[13]; SourceType_P: Enum "BET FN EDI Source Part. Type"; InternalParticipantNo: Code[20])
    begin
    end;
}