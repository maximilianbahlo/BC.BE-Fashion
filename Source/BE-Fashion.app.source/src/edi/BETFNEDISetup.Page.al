/// <summary>
/// 
/// Modules: [edi]
/// </summary>
page 5079440 "BET FN EDI Setup"
{
    // BEDAV USC 28.05.13 REMADV-Felder eingebaut
    // BEDAV USC 20.03.15 OUT RECADV-Felder eingebaut
    // BEDAV BL 22.03.2016 OnOpenPage Trigger
    // BEDAV BL 05.04.2016 Feld "Process IN ORDERS" eingefügt
    // 
    // BEDAV FL 09.02.17 - Register "Löschen Archivierter Daten" + Fkt. zum Löschen hist. Daten ---> ebenfalls Codeunit für NAS
    // beterna BL 16.03.2017 - Register "Löschen Archivierter Daten" IN ORDERS ergänzts

    ApplicationArea = All;
    Caption = 'BE-terna Fashion EDI Setup';
    PageType = Card;
    SourceTable = "BET FN EDI Setup";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("LCY Code ISO"; Rec."LCY Code ISO")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the local currency code using the ISO-format.';
                }
                field("Freight Charge Sign"; Rec."Freight Charge Sign")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Freight Charge Sign.';
                }
                field("Packaging Charge Sign"; Rec."Packaging Charge Sign")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Packaging Charge Sign.';
                }
                field("Discount Charge Sign"; Rec."Discount Charge Sign")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Charge Sign.';
                }
                field("OUT DESADV Source Type"; Rec."OUT DESADV Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT DESADV Source Type.';
                }
                field(Separator; Rec.Separator)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the separator in csv-files.';
                }
                field("Freight Item Charge"; Rec."Freight Item Charge")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Freight Item Charge.';
                    Visible = false;
                }
                field("Packaging Item Charge"; Rec."Packaging Item Charge")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Packaging Item Charge.';
                    Visible = false;
                }
                field("Create Master Data"; Rec."Create Master Data")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if master data will be created from EDI-documents.';
                }
                field("Purchase Price List Type"; Rec."Purchase Price List Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies which price list is used when a purchase price is created from an IN PRICAT-document.';
                }
                field("Sales Price List Type"; Rec."Sales Price List Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies which price list is used when a sales price is created from an IN PRICAT-document.';
                }
                field("Def. Return Reason Code"; Rec."Def. Return Reason Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Return Reason Code.';
                }
                field("Def. Order Type Purch. Diff"; Rec."Def. Order Type Purch. Diff")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Order Type that is used for Purchase Differences.';
                }
                field("Cancel Reason Not Avail. Qty."; Rec."Cancel Reason Not Avail. Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cancel Reason for not available quantity.';
                }
                field("Days Tolerance Delivery"; Rec."Days Tolerance Delivery")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Tolerance Days for Delivery.';
                    Visible = false;
                }
            }
            group("Directory Paths")
            {
                Caption = 'Directory Paths';
                field("Storage Provider"; Rec."Storage Provider")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Storage Provider.';
                }
                group("ABS Live System")
                {
                    Caption = 'Azure Blob Storage Live System';
                    field("ABS Shared Key"; Rec."ABS Shared Key")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the azure blob storage shared key for the storage account that is used for EDI-files.';
                        ObsoleteState = Pending;
                        ObsoleteReason = '#25413 Pending removal - field will be removed and replaced with Isolated Storage.';
                        ObsoleteTag = '22.0';
                        Visible = false;
                    }
                    field("Az Shared Access Signature"; Rec."ABS Shared Access Signature")
                    {
                        ToolTip = 'Specifies the SAS-Token (account level).';
                        ApplicationArea = All;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#25413 Pending removal - field will be removed and replaced with Isolated Storage.';
                        ObsoleteTag = '22.0';
                        Visible = false;
                    }
                    field("ABS Shared Key IS"; ABSSharedKeyImport)
                    {
                        Caption = 'ABS Shared Key Import IS';
                        ApplicationArea = All;
                        Tooltip = 'Specifies the azure blob storage shared key for the storage account that is used for EDI-files.';
                        Editable = PageEdit;
                        ExtendedDatatype = Masked;

                        trigger OnValidate()
                        begin
                            Rec.SetABSSharedKeyImport(ABSSharedKeyImport);
                        end;
                    }
                    field("Az Shared Access Signature IS"; ABSSAStoken)
                    {
                        Caption = 'ABS SAS-token IS';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the SAS-Token (account level).';
                        Editable = PageEdit;
                        ExtendedDatatype = Masked;

                        trigger OnValidate()
                        begin
                            Rec.SetABSSAStoken(ABSSAStoken);
                        end;
                    }
                    field("ABS StgAcc."; Rec."ABS StgAcc.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the azure blob storage account on which EDI-files to be processed are made available.';
                    }
                    field("ABS StgCnt. Import"; Rec."ABS StgCnt. Import")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the azure blob storage container on which EDI-files to be processed are made available.';
                    }
                    field("ABS StgCnt. Import Archive"; Rec."ABS StgCnt. Import Archive")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the azure blob storage container where processed EDI-files will be archived.';
                    }
                    field("ABS StgCnt. Export"; Rec."ABS StgCnt. Export")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the azure blob storage container where exported EDI-files will be provided.';
                    }
                    field("ABS StgCnt. Export Archive"; Rec."ABS StgCnt. Export Archive")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the azure blob storage container where exported EDI-files will be archived.';
                    }
                }
                group("Test System")
                {
                    Caption = 'Azure Blob Storage Test System';
                    field("ABS Shared Key Test"; Rec."ABS Shared Key Test")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the azure blob storage shared key for the storage account that is used for EDI-files.';
                        ObsoleteState = Pending;
                        ObsoleteReason = '#25413 Pending removal - field will be removed and replaced with Isolated Storage.';
                        ObsoleteTag = '22.0';
                        Visible = false;
                    }
                    field("ABS Shared Access Sign. Test"; Rec."ABS Shared Access Sign. Test")
                    {
                        ToolTip = 'Specifies the SAS-Token (account level) for the test system.';
                        ApplicationArea = All;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#25413 Pending removal - field will be removed and replaced with Isolated Storage.';
                        ObsoleteTag = '22.0';
                        Visible = false;
                    }
                    field("ABS Shared Key Test IS"; ABSSharedKeyImportTest)
                    {
                        Caption = 'ABS Shared Key Import Test IS';
                        ApplicationArea = All;
                        Tooltip = 'Specifies the azure blob storage shared key for the storage account that is used for EDI-files.';
                        Editable = PageEdit;
                        ExtendedDatatype = Masked;

                        trigger OnValidate()
                        begin
                            Rec.SetABSSharedKeyImportTest(ABSSharedKeyImportTest);
                        end;
                    }
                    field("ABS Shared Access Sign. Test IS"; ABSSAStokenTest)
                    {
                        Caption = 'ABS SAS-token Test IS';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the SAS-Token (account level) for the test system.';
                        Editable = PageEdit;
                        ExtendedDatatype = Masked;

                        trigger OnValidate()
                        begin
                            Rec.SetABSSAStokenTest(ABSSAStokenTest);
                        end;
                    }
                    field("ABS StgAcc. Test"; Rec."ABS StgAcc. Test")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the azure blob storage account on which EDI-files to be processed are made available.';
                    }
                    field("ABS StgCnt. Import Test"; Rec."ABS StgCnt. Import Test")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the azure blob storage account on which EDI-files to be processed are made available.';
                    }
                    field("ABS StgCnt. Imp. Archive Test"; Rec."ABS StgCnt. Imp. Archive Test")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the azure blob storage container where processed EDI-files will be archived.';
                    }
                    field("ABS StgCnt. Export Test"; Rec."ABS StgCnt. Export Test")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the azure blob storage container where exported EDI-files will be provided.';
                    }
                    field("ABS StgCnt. Exp. Archive Test"; Rec."ABS StgCnt. Exp. Archive Test")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the azure blob storage container where exported EDI-files will be archived.';
                    }
                }
                group("ABS Encoding")
                {
                    Caption = 'File Encoding';
                    field("Import File Encoding"; Rec."Import File Encoding")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the encoding of the import file';
                    }
                    field("Export File Encoding"; Rec."Export File Encoding")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the encoding of the export file.';
                    }
                    field("Export File Line Break"; Rec."Export File Line Break")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies which line break type (windows-style/unix-style) is used in the export file.';
                    }
                    field("Export File Add BOM"; Rec."Export File Add BOM")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if a byte order mark is added to the export file. This requires utf8-encoding';
                    }
                }
            }
            group(Journals)
            {
                Caption = 'Journals';
                Visible = false;
                field("SLSRPT Jounal Template"; Rec."SLSRPT Jounal Template")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the SLSRPT Jounal Template.';
                }
                field("SLSRPT Journal Name"; Rec."SLSRPT Journal Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the SLSRPT Journal Name.';
                }
                field("SLSRPT Failure Journal Name"; Rec."SLSRPT Failure Journal Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the SLSRPT Failure Journal Name.';
                }
                field("INVRPT Journal Template"; Rec."INVRPT Journal Template")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the INVRPT Journal Template.';
                }
                field("INVRPT Journal Name"; Rec."INVRPT Journal Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the INVRPT Journal Name.';
                }
                field("INVRPT Trans. Journal Template"; Rec."INVRPT Trans. Journal Template")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the INVRPT Transfer Journal Template.';
                }
                field("INVRPT Trans. Journal Name"; Rec."INVRPT Trans. Journal Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the INVRPT Transfer Journal Name.';
                }
            }
            group(Numbering)
            {
                Caption = 'Numbering';
                field("Event Nos."; Rec."Event Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event number series.';
                }
                field("IN PRICAT-Nos."; Rec."IN PRICAT-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN PRICAT number series.';
                }
                field("IN ORDERS-Nos."; Rec."IN ORDERS-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN ORDERS number series.';
                }
                field("IN ORDRSP-Nos."; Rec."IN ORDRSP-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN ORDRSP number series.';
                }
                field("IN DESADV-Nos."; Rec."IN DESADV-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN DESADV number series.';
                }
                field("IN SLSRPT-Nos."; Rec."IN SLSRPT-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN SLSRPT number series.';
                }
                field("IN INVOIC-Nos."; Rec."IN INVOIC-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN INVOIC number series.';
                }
                field("IN INVRPT-Nos."; Rec."IN INVRPT-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN INVRPT number series.';
                }
                field("EDI external address"; Rec."EDI external address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the external EDI address.';
                }
                field("OUT PRICAT-Nos."; Rec."OUT PRICAT-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT PRICAT number series.';
                }
                field("OUT ORDERS-Nos."; Rec."OUT ORDERS-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT ORDERS number series.';
                }
                field("OUT ORDRSP-Nos."; Rec."OUT ORDRSP-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT ORDRSP number series.';
                }
                field("OUT DESADV-Nos."; Rec."OUT DESADV-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT DESADV number series.';
                }
                field("OUT SLSRPT-Nos."; Rec."OUT SLSRPT-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT SLSRPT number series.';
                }
                field("OUT INVOIC-Nos."; Rec."OUT INVOIC-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT INVOIC number series.';
                }
                field("OUT INVRPT-Nos."; Rec."OUT INVRPT-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT INVRPT number series.';
                }
                field("IN REMADV-Nos."; Rec."IN REMADV-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN REMADV number series.';
                }
                field("OUT RECADV-Nos."; Rec."OUT RECADV-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT RECADV number series.';
                }
                field("EDI Export Nos."; Rec."EDI Export Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Export number series.';
                }
                field("Export Plan. Nos."; Rec."Export Plan. Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Export Planning number series.';
                }
            }
            group("Message Names")
            {
                Caption = 'Message Names';
                field("PRICAT Message Name"; Rec."PRICAT Message Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PRICAT Message Name.';
                }
                field("ORDERS Message name"; Rec."ORDERS Message name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the ORDERS Message name.';
                }
                field("ORDRSP Message name"; Rec."ORDRSP Message name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the ORDRSP Message name.';
                }
                field("DESADV Message name"; Rec."DESADV Message name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DESADV Message name.';
                }
                field("INVOIC Message name"; Rec."INVOIC Message name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the INVOIC Message name.';
                }
                field("SLSRPT Message name"; Rec."SLSRPT Message name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the SLSRPT Message name.';
                }
                field("INVRPT Message name"; Rec."INVRPT Message name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the INVRPT Message name.';
                }
                field("INVRPT Transfer Document Type"; Rec."INVRPT Transfer Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the INVRPT Transfer Document Type.';
                }
                field("INVRPT Inventory Document Type"; Rec."INVRPT Inventory Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the INVRPT Inventory Document Type.';
                }
                field("Check BTE Key Sequence"; Rec."Check BTE Key Sequence")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the BTE Key Sequence will be checked.';
                }
                field("<OUT DESADV Source Type_2>"; Rec."OUT DESADV Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT DESADV Source Type.';
                }
                field("Default EDI Order Type"; Rec."Default EDI Order Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Default EDI Order Type.';
                }
                field("Order Type Consignation"; Rec."Order Type Consignation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type for consignation documents.';
                }
                field("Return Reason Consignation"; Rec."Return Reason Consignation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Return Reason for Consignation.';
                }
                field("DESADV Return Receipt Flag"; Rec."DESADV Return Receipt Flag")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DESADV Return Receipt Flag.';
                }
                field("REMADV Message Name"; Rec."REMADV Message Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the REMADV Message Name.';
                }
                field("RECADV Message name"; Rec."RECADV Message name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RECADV Message name.';
                }
            }
            group("Immediately Export")
            {
                Caption = 'Immediately Export';
                field("OUT DESADV Immediately Export"; Rec."OUT DESADV Immediately Export")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if an outgoing DESADV is exported immediately.';
                }
                field("OUT INVOIC Immediately Export"; Rec."OUT INVOIC Immediately Export")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if an outgoing INVOIC is exported immediately.';
                }
                field("OUT ORDRSP Immediately Export"; Rec."OUT ORDRSP Immediately Export")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if an outgoing ORDRSP is exported immediately.';
                }
                field("OUT PRICAT Immediately Export"; Rec."OUT PRICAT Immediately Export")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if an outgoing PRICAT is exported immediately.';
                }
                field("OUT ORDERS Immediately Export"; Rec."OUT ORDERS Immediately Export")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if an outgoing ORDERS is exported immediately.';
                }
                field("OUT SLSRPT Immediately Export"; Rec."OUT SLSRPT Immediately Export")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if an outgoing SLSRPT is exported immediately.';
                }
                field("OUT INVRPT Immediately Export"; Rec."OUT INVRPT Immediately Export")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if an outgoing INVRPT is exported immediately.';
                }
                field("Summarize OUT Documents"; Rec."Summarize OUT Documents")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if outgoing documents will be summarized.';
                }
            }
            group("Process EDI Documents")
            {
                Caption = 'Process EDI Documents';
                field("Process IN PRICAT"; Rec."Process IN PRICAT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if incoming PRICAT-Documents will be processed.';
                }
                field("Process IN ORDRSP"; Rec."Process IN ORDRSP")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if incoming ORDRSP-Documents will be processed.';
                }
                field("Process IN DESADV"; Rec."Process IN DESADV")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if incoming DESADV-Documents will be processed.';
                }
                field("Process IN SLSRPT"; Rec."Process IN SLSRPT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if incoming SLSRPT-Documents will be processed.';
                }
                field("Process IN INVRPT"; Rec."Process IN INVRPT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if incoming INVRPT-Documents will be processed.';
                }
                field("Process IN INVOIC"; Rec."Process IN INVOIC")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if incoming INVOIC-Documents will be processed.';
                }
                field("Process IN ORDERS"; Rec."Process IN ORDERS")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if incoming ORDER-Documents will be processed.';
                }
            }
            group("Delete Archive Data")
            {
                Caption = 'Delete Archive Data';
                group("EDI Error Codes")
                {
                    Caption = 'EDI Error Codes';
                    field("Del. Date For. Error C. Arch."; Rec."Del. Date For. Error C. Arch.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Date Formular';

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field(CalcDateArchiv_EDIErrorCodes; Rec.CalcDateArchiv_EDIErrorCodes())
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Date Formula to delete data (starting from today)';
                        Caption = 'Detele Data to (from Today())';
                        Editable = false;
                    }
                }
                group("IN PRICAT")
                {
                    Caption = 'IN PRICAT';
                    field("Del. Date For. IN PRICAT Arch."; Rec."Del. Date For. IN PRICAT Arch.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Deletion Date for the IN PRICAT-archive.';

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field(CalcDateArchiv_INPRICAT; Rec.CalcDateArchiv_INPRICAT())
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Deletion Date.';
                        Caption = 'Detele Data to (from Today())';
                        Editable = false;
                    }
                }
                group("IN ORDRSP")
                {
                    Caption = 'IN ORDRSP';
                    field("Del. Date For. IN ORDRSP Arch."; Rec."Del. Date For. IN ORDRSP Arch.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Deletion Date.';

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field(CalcDateArchiv_INORDRSP; Rec.CalcDateArchiv_INORDRSP())
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Deletion Date.';
                        Caption = 'Detele Data to (from Today())';
                        Editable = false;
                    }
                }
                group("IN DESADV")
                {
                    Caption = 'IN DESADV';
                    field("Del. Date For. IN DESADV Arch."; Rec."Del. Date For. IN DESADV Arch.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Deletion Date.';

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field(CalcDateArchiv_INDESADV; Rec.CalcDateArchiv_INDESADV())
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Deletion Date.';
                        Caption = 'Detele Data to (from Today())';
                        Editable = false;
                    }
                }
                group("IN REMADV")
                {
                    Caption = 'IN REMADV';
                    field("Del. Date For. IN REMADV Arch."; Rec."Del. Date For. IN REMADV Arch.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Deletion Date.';

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field(CalcDateArchiv_INREMADV; Rec.CalcDateArchiv_INREMADV())
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Deletion Date.';
                        Caption = 'Detele Data to (from Today())';
                        Editable = false;
                    }
                }
                group("IN SLSRPT")
                {
                    Caption = 'IN SLSRPT';
                    field("Del. Date For. IN SLSRPT Arch."; Rec."Del. Date For. IN SLSRPT Arch.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Deletion Date.';

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field(CalcDateArchiv_INSLSRPT; Rec.CalcDateArchiv_INSLSRPT())
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Deletion Date.';
                        Caption = 'Detele Data to (from Today())';
                        Editable = false;
                    }
                }
                group("IN INVOICE")
                {
                    Caption = 'IN INVOIC';
                    field("Del. Date For. IN INVOICE Arch"; Rec."Del. Date For. IN INVOICE Arch")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Deletion Date.';

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field(CalcDateArchiv_ININVOICE; Rec.CalcDateArchiv_ININVOICE())
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Deletion Date.';
                        Caption = 'Detele Data to (from Today())';
                        Editable = false;
                    }
                }
                group("IN INVRPT")
                {
                    Caption = 'IN INVRPT';
                    field("Del. Date For. IN INVRPT Arch."; Rec."Del. Date For. IN INVRPT Arch.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Deletion Date.';

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field(CalcDateArchiv_INSINVRPT; Rec.CalcDateArchiv_INSINVRPT())
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Deletion Date.';
                        Caption = 'Detele Data to (from Today())';
                        Editable = false;
                    }
                }
                group("IN ORDERS")
                {
                    Caption = 'IN ORDERS';
                    field("Del. Date For. IN ORDERS Arch."; Rec."Del. Date For. IN ORDERS Arch.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Deletion Date.';

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field(CalcDateArchiv_INORDERS; Rec.CalcDateArchiv_INORDERS())
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Deletion Date';
                        Caption = 'Detele Data to (from Today())';
                        Editable = false;
                    }
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(INEDIMessageImpl)
            {
                ApplicationArea = All;
                Caption = 'IN EDI Message Implematations';
                RunObject = Page "BET FN IN EDI Message Setup";
                Image = Import;
            }
        }
        area(processing)
        {
            action("EDI Fehlercodes initialisieren")
            {
                ApplicationArea = All;
                Caption = 'Define EDI Error Codes';
                Tooltip = 'Define EDI Error Codes';
                Image = Default;
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#22609 Pending removal - action will be replaced by new action Define EDI Error Codes';
                ObsoleteTag = '21.3';

                trigger OnAction()
                var
                    TempEDIErrorCodes_LTT: Record "BET FN EDI Error Codes" temporary;
                begin
                    TempEDIErrorCodes_LTT.CreateEdiErrorCodes();
                end;
            }
            action("Define EDI Error Codes")
            {
                ApplicationArea = All;
                Caption = 'Define EDI Error Codes';
                Tooltip = 'Define EDI Error Codes';
                Image = Default;

                trigger OnAction()
                var
                    TempEDIErrorCodes_LTT: Record "BET FN EDI Error Codes" temporary;
                begin
                    TempEDIErrorCodes_LTT.CreateEdiErrorCodes();
                end;
            }
            action("Delete History Data")
            {
                ApplicationArea = All;
                Caption = 'Delete History Data';
                Tooltip = 'Delete History Data';
                Image = DeleteExpiredComponents;

                trigger OnAction()
                var
                    DeleteEDIDataArchive_LC: Codeunit "BET FN Delete EDI Data Archive";
                    DeleteHistDataContinueQst: Label 'Delete historical Data. Continue?';
                begin
                    // BEDAV FL 09.02.17...
                    if Confirm(DeleteHistDataContinueQst, false) then
                        DeleteEDIDataArchive_LC.Run();
                    // ...BEDAV FL 09.02.17
                end;
            }
            action(CheckConnection)
            {
                ApplicationArea = All;
                Caption = 'Check Storage Connection';
                ToolTip = 'Check Storage Connection.';
                Image = AboutNav;

                trigger OnAction()
                var
                    BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
                    FilePathsValidMsg: Label 'Successful.';
                begin
                    if BETFNEDIMgt.CheckStorageConnection() then
                        Message(FilePathsValidMsg);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';
#pragma warning disable AL0432
                actionref("EDI Fehlercodes initialisieren_Promoted"; "EDI Fehlercodes initialisieren")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22609 Pending removal - action will be replaced by new action Define EDI Error Codes';
                    ObsoleteTag = '21.3';
                }
#pragma warning disable AL0432
                actionref("Define EDI Error Codes_Promoted"; "Define EDI Error Codes")
                {
                }
                actionref("Delete History Data_Promoted"; "Delete History Data")
                {
                }
            }

            group(Category_Navigation)
            {
                Caption = 'Navigation';
                actionref(INEDIMessageImpl_Promoted; INEDIMessageImpl)
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        PageEdit := CurrPage.Editable;
        BETFNLicenseCheckMgt.CheckLicense();

        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;

    trigger OnAfterGetRecord()
    begin
        PageEdit := CurrPage.Editable;
        ABSSharedKeyImport := Rec.GetABSSharedKeyImport();
        ABSSAStoken := Rec.GetABSSAStoken();
        ABSSharedKeyImportTest := Rec.GetABSSharedKeyImportTest();
        ABSSAStokenTest := Rec.GetABSSAStokenTest();
    end;

    var
        ABSSharedKeyImport, ABSSharedKeyImportTest, ABSSAStoken, ABSSAStokenTest : Text;
        PageEdit: Boolean;

}