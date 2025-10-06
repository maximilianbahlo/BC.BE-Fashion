/// <summary>
/// 
/// Modules: [edi]
/// </summary>
page 5079440 "BET FN EDI Setup"
{
    ApplicationArea = All;
    Caption = 'BE-terna Fashion EDI Setup';
    PageType = Card;
    SourceTable = "BET FN EDI Setup";
    UsageCategory = Administration;
    Extensible = true;
    Permissions = tabledata "BET FN EDI Error Codes" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("LCY Code ISO"; Rec."LCY Code ISO")
                {
                }
                field("Freight Charge Sign"; Rec."Freight Charge Sign")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37398 Pending - no longer needed.';
                    ObsoleteTag = '25.5';
                }
                field("Packaging Charge Sign"; Rec."Packaging Charge Sign")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37398 Pending - no longer needed.';
                    ObsoleteTag = '25.5';
                }
                field("Discount Charge Sign"; Rec."Discount Charge Sign")
                {
                }
                field("INVRPT Transfer Document Type"; Rec."INVRPT Transfer Document Type")
                {
                }
                field("INVRPT Inventory Document Type"; Rec."INVRPT Inventory Document Type")
                {
                }
                field("Check BTE Key Sequence"; Rec."Check BTE Key Sequence")
                {
                }
                field("OUT DESADV Source Type"; Rec."OUT DESADV Source Type")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37921 Pending - Replaced by enum: use OUT DESADV SourceType instead (Removed-On-Version)';
                    ObsoleteTag = '26.0';
                }
                field("OUT DESADV SourceType"; Rec."OUT DESADV SourceType")
                {
                }
                field("Default EDI Order Type"; Rec."Default EDI Order Type")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37398 Pending - no longer needed.';
                    ObsoleteTag = '25.5';
                }
                field("Order Type Consignation"; Rec."Order Type Consignation")
                {
                }
                field("Return Reason Consignation"; Rec."Return Reason Consignation")
                {
                }
                field("DESADV Return Receipt Flag"; Rec."DESADV Return Receipt Flag")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37398 Pending - no longer needed.';
                    ObsoleteTag = '25.5';
                }
                field("Freight Item Charge"; Rec."Freight Item Charge")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37398 Pending - no longer needed.';
                    ObsoleteTag = '25.5';
                }
                field("Packaging Item Charge"; Rec."Packaging Item Charge")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37398 Pending - no longer needed.';
                    ObsoleteTag = '25.5';
                }
                field("Create Master Data"; Rec."Create Master Data")
                {
                }
                field("Purchase Price List Type"; Rec."Purchase Price List Type")
                {
                }
                field("Sales Price List Type"; Rec."Sales Price List Type")
                {
                }
                field("Def. Return Reason Code"; Rec."Def. Return Reason Code")
                {
                }
                field("Def. Order Type Purch. Diff"; Rec."Def. Order Type Purch. Diff")
                {
                }
                field("Cancel Reason Not Avail. Qty."; Rec."Cancel Reason Not Avail. Qty.")
                {
                }
                field("Days Tolerance Delivery"; Rec."Days Tolerance Delivery")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37398 Pending - no longer needed.';
                    ObsoleteTag = '25.5';
                }
                field("EDI external address"; Rec."EDI external address")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37398 Pending - no longer needed.';
                    ObsoleteTag = '25.5';
                }
                field("Overwrite Purchase Prices"; Rec."Overwrite Purchase Prices")
                {
                }
            }
            group("Directory Paths")
            {
                Caption = 'Directory Paths';
                field("Storage Provider"; Rec."Storage Provider")
                {
                }
                group("ABS Live System")
                {
                    Caption = 'Azure Blob Storage Live System';

                    field("ABS Shared Key IS"; ABSSharedKeyImport)
                    {
                        Caption = 'Az Shared Key Test live system';
                        ToolTip = 'Specifies the azure blob storage shared key for the storage account that is used for EDI-files.';
                        Editable = PageEdit;
                        ExtendedDatatype = Masked;

                        trigger OnValidate()
                        begin
                            Rec.SetABSSharedKeyImport(ABSSharedKeyImport);
                        end;
                    }
                    field("Az Shared Access Signature IS"; ABSSAStoken)
                    {
                        Caption = 'Az Shared Access Signature live system';
                        ToolTip = 'Please enter the Blob shared access token. The token is generated on azure and needs the following permissions: Read, Add, Create, Write, Delete and List.';
                        Editable = PageEdit;
                        ExtendedDatatype = Masked;

                        trigger OnValidate()
                        begin
                            Rec.SetABSSAStoken(ABSSAStoken);
                        end;
                    }
                    field("ABS SAS Expiry Date"; Rec."ABS SAS Expiry Date")
                    {
                        ObsoleteState = Pending;
                        ObsoleteReason = '#35642 Pending removal - field will be removed not needed for AZ shared access signature.';
                        ObsoleteTag = '25.2';
                        Visible = false;
                    }
                    field("ABS StgAcc."; Rec."ABS StgAcc.")
                    {
                    }
                    field("ABS StgCnt. Import"; Rec."ABS StgCnt. Import")
                    {
                    }
                    field("ABS StgCnt. Import Archive"; Rec."ABS StgCnt. Import Archive")
                    {
                    }
                    field("ABS StgCnt. Export"; Rec."ABS StgCnt. Export")
                    {
                    }
                    field("ABS StgCnt. Export Archive"; Rec."ABS StgCnt. Export Archive")
                    {
                    }
                }
                group("Test System")
                {
                    Caption = 'Azure Blob Storage Test System';
                    field("ABS Shared Key Test IS"; ABSSharedKeyImportTest)
                    {
                        Caption = 'Az Shared Key Test';
                        ToolTip = 'Specifies the azure blob storage shared key for the storage account that is used for EDI-files.';
                        Editable = PageEdit;
                        ExtendedDatatype = Masked;

                        trigger OnValidate()
                        begin
                            Rec.SetABSSharedKeyImportTest(ABSSharedKeyImportTest);
                        end;
                    }
                    field("ABS Shared Access Sign. Test IS"; ABSSAStokenTest)
                    {
                        Caption = 'Az Shared Access Signature Test';
                        ToolTip = 'Please enter the Blob shared access token. The token is generated on azure and needs the following permissions: Read, Add, Create, Write, Delete and List.';
                        Editable = PageEdit;
                        ExtendedDatatype = Masked;

                        trigger OnValidate()
                        begin
                            Rec.SetABSSAStokenTest(ABSSAStokenTest);
                        end;
                    }
                    field("ABS SAS Expiry Date Test"; Rec."ABS SAS Expiry Date Test")
                    {
                        ObsoleteState = Pending;
                        ObsoleteReason = '#35642 Pending removal - field will be removed not needed for AZ shared access signature.';
                        ObsoleteTag = '25.2';
                        Visible = false;
                    }
                    field("ABS StgAcc. Test"; Rec."ABS StgAcc. Test")
                    {
                    }
                    field("ABS StgCnt. Import Test"; Rec."ABS StgCnt. Import Test")
                    {
                    }
                    field("ABS StgCnt. Imp. Archive Test"; Rec."ABS StgCnt. Imp. Archive Test")
                    {
                    }
                    field("ABS StgCnt. Export Test"; Rec."ABS StgCnt. Export Test")
                    {
                    }
                    field("ABS StgCnt. Exp. Archive Test"; Rec."ABS StgCnt. Exp. Archive Test")
                    {
                    }
                }
                group("ABS Encoding")
                {
                    Caption = 'File Encoding';
                    field("Import File Encoding"; Rec."Import File Encoding")
                    {
                        ObsoleteState = Pending;
                        ObsoleteReason = '#37882 Pending - Replace by enum: use ImportFileEncoding instead (Removed-On-Version)';
                        ObsoleteTag = '26.0';
                        Visible = false;
                    }
                    field(ImportFileEncoding; Rec."ImportFileEncoding")
                    {
                    }
                    field("Export File Encoding"; Rec."Export File Encoding")
                    {
                        ObsoleteState = Pending;
                        ObsoleteReason = '#37882 Pending - Replace by enum: use ExportFileEncoding instead (Removed-On-Version)';
                        ObsoleteTag = '26.0';
                        Visible = false;
                    }
                    field(ExportFileEncoding; Rec."ExportFileEncoding")
                    {
                    }
                    field("Export File Line Break"; Rec."Export File Line Break")
                    {
                        ObsoleteState = Pending;
                        ObsoleteReason = '#37883 Pending - Replaced by enum: use ExportFileLineBreak instead (Removed-On-Version)';
                        ObsoleteTag = '26.0';
                        Visible = false;
                    }
                    field(ExportFileLineBreak; Rec."ExportFileLineBreak")
                    {
                    }
                    field("Export File Add BOM"; Rec."Export File Add BOM")
                    {
                    }
                    field(Separator; Rec.Separator)
                    {
                    }
                }
            }
            group(Journals)
            {
                Caption = 'Journals';
                Visible = false;
                field("SLSRPT Jounal Template"; Rec."SLSRPT Jounal Template")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37398 Pending - no longer needed.';
                    ObsoleteTag = '25.5';
                }
                field("SLSRPT Journal Name"; Rec."SLSRPT Journal Name")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37398 Pending - no longer needed.';
                    ObsoleteTag = '25.5';
                }
                field("SLSRPT Failure Journal Name"; Rec."SLSRPT Failure Journal Name")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37398 Pending - no longer needed.';
                    ObsoleteTag = '25.5';
                }
                field("INVRPT Journal Template"; Rec."INVRPT Journal Template")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37398 Pending - no longer needed.';
                    ObsoleteTag = '25.5';
                }
                field("INVRPT Journal Name"; Rec."INVRPT Journal Name")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37398 Pending - no longer needed.';
                    ObsoleteTag = '25.5';
                }
                field("INVRPT Trans. Journal Template"; Rec."INVRPT Trans. Journal Template")
                {
                }
                field("INVRPT Trans. Journal Name"; Rec."INVRPT Trans. Journal Name")
                {
                }
            }
            group(Numbering)
            {
                Caption = 'Numbering';
                field("Event Nos."; Rec."Event Nos.")
                {
                }
                field("IN PRICAT-Nos."; Rec."IN PRICAT-Nos.")
                {
                }
                field("IN ORDERS-Nos."; Rec."IN ORDERS-Nos.")
                {
                }
                field("IN ORDRSP-Nos."; Rec."IN ORDRSP-Nos.")
                {
                }
                field("IN DESADV-Nos."; Rec."IN DESADV-Nos.")
                {
                }
                field("IN SLSRPT-Nos."; Rec."IN SLSRPT-Nos.")
                {
                }
                field("IN INVOIC-Nos."; Rec."IN INVOIC-Nos.")
                {
                }
                field("IN INVRPT-Nos."; Rec."IN INVRPT-Nos.")
                {
                }
                field("OUT PRICAT-Nos."; Rec."OUT PRICAT-Nos.")
                {
                }
                field("OUT ORDERS-Nos."; Rec."OUT ORDERS-Nos.")
                {
                }
                field("OUT ORDRSP-Nos."; Rec."OUT ORDRSP-Nos.")
                {
                }
                field("OUT DESADV-Nos."; Rec."OUT DESADV-Nos.")
                {
                }
                field("OUT SLSRPT-Nos."; Rec."OUT SLSRPT-Nos.")
                {
                }
                field("OUT INVOIC-Nos."; Rec."OUT INVOIC-Nos.")
                {
                }
                field("OUT INVRPT-Nos."; Rec."OUT INVRPT-Nos.")
                {
                }
#pragma warning disable AL0432 // Task#37394 
                field("IN REMADV-Nos."; Rec."IN REMADV-Nos.")
#pragma warning restore AL0432 // Task#37394 
                {
                }
                field("OUT RECADV-Nos."; Rec."OUT RECADV-Nos.")
                {
                    Enabled = false;
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37393 Pending - OUT RECADV message will be omitted from the system.';
                    ObsoleteTag = '25.5';
                }
                field("EDI Export Nos."; Rec."EDI Export Nos.")
                {
                }
                field("Export Plan. Nos."; Rec."Export Plan. Nos.")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37398 Pending - no longer needed.';
                    ObsoleteTag = '25.5';
                }
                field("OUT INVRPT Full Export-Nos."; Rec."OUT INVRPT Full Export-Nos.")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#31911 Pending removal - field will be removed.';
                    ObsoleteTag = '24.1';
                }
            }
            group("Message Names")
            {
                Caption = 'Message Names';
                field("PRICAT Message Name"; Rec."PRICAT Message Name")
                {
                }
                field("ORDERS Message name"; Rec."ORDERS Message name")
                {
                }
                field("ORDRSP Message name"; Rec."ORDRSP Message name")
                {
                }
                field("DESADV Message name"; Rec."DESADV Message name")
                {
                }
                field("INVOIC Message name"; Rec."INVOIC Message name")
                {
                }
                field("SLSRPT Message name"; Rec."SLSRPT Message name")
                {
                }
                field("INVRPT Message name"; Rec."INVRPT Message name")
                {
                }
#pragma warning disable AL0432 // Task#37394 
                field("REMADV Message Name"; Rec."REMADV Message Name")
#pragma warning restore AL0432 // Task#37394 
                {
                }
                field("RECADV Message name"; Rec."RECADV Message name")
                {
                    Enabled = false;
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37393 Pending - OUT RECADV message will be omitted from the system.';
                    ObsoleteTag = '25.5';
                }
            }
            group("Immediately Export")
            {
                Caption = 'Immediately Export';
                field("OUT DESADV Immediately Export"; Rec."OUT DESADV Immediately Export")
                {
                }
                field("OUT INVOIC Immediately Export"; Rec."OUT INVOIC Immediately Export")
                {
                }
                field("OUT ORDRSP Immediately Export"; Rec."OUT ORDRSP Immediately Export")
                {
                }
                field("OUT PRICAT Immediately Export"; Rec."OUT PRICAT Immediately Export")
                {
                }
                field("OUT ORDERS Immediately Export"; Rec."OUT ORDERS Immediately Export")
                {
                }
                field("OUT SLSRPT Immediately Export"; Rec."OUT SLSRPT Immediately Export")
                {
                }
                field("OUT INVRPT Immediately Export"; Rec."OUT INVRPT Immediately Export")
                {
                }
                field("Summarize OUT Documents"; Rec."Summarize OUT Documents")
                {
                }
            }
            group("Process EDI Documents")
            {
                Caption = 'Process EDI Documents';
                field("Process IN PRICAT"; Rec."Process IN PRICAT")
                {
                }
                field("Process IN ORDRSP"; Rec."Process IN ORDRSP")
                {
                }
                field("Process IN DESADV"; Rec."Process IN DESADV")
                {
                }
                field("Process IN SLSRPT"; Rec."Process IN SLSRPT")
                {
                }
                field("Process IN INVRPT"; Rec."Process IN INVRPT")
                {
                }
                field("Process IN INVOIC"; Rec."Process IN INVOIC")
                {
                }
                field("Process IN ORDERS"; Rec."Process IN ORDERS")
                {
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
                    }
                    field(CalcDateArchiv_EDIErrorCodes; Rec.CalcDateArchiv_EDIErrorCodes())
                    {
                        ToolTip = 'Specifies the Date Formula to delete data (starting from today)';
                        Caption = 'Delete Data to (from Today())';
                        Editable = false;
                    }
                }
                group("IN PRICAT")
                {
                    Caption = 'IN PRICAT';
                    field("Del. Date For. IN PRICAT Arch."; Rec."Del. Date For. IN PRICAT Arch.")
                    {
                    }
                    field(CalcDateArchiv_INPRICAT; Rec.CalcDateArchiv_INPRICAT())
                    {
                        ToolTip = 'Specifies the Deletion Date.';
                        Caption = 'Delete Data to (from Today())';
                        Editable = false;
                    }
                }
                group("IN ORDRSP")
                {
                    Caption = 'IN ORDRSP';
                    field("Del. Date For. IN ORDRSP Arch."; Rec."Del. Date For. IN ORDRSP Arch.")
                    {
                    }
                    field(CalcDateArchiv_INORDRSP; Rec.CalcDateArchiv_INORDRSP())
                    {
                        ToolTip = 'Specifies the Deletion Date.';
                        Caption = 'Delete Data to (from Today())';
                        Editable = false;
                    }
                }
                group("IN DESADV")
                {
                    Caption = 'IN DESADV';
                    field("Del. Date For. IN DESADV Arch."; Rec."Del. Date For. IN DESADV Arch.")
                    {
                    }
                    field(CalcDateArchiv_INDESADV; Rec.CalcDateArchiv_INDESADV())
                    {
                        ToolTip = 'Specifies the Deletion Date.';
                        Caption = 'Delete Data to (from Today())';
                        Editable = false;
                    }
                }
                group("IN REMADV")
                {
                    Caption = 'IN REMADV';
#pragma warning disable AL0432 // Task#37394 
                    field("Del. Date For. IN REMADV Arch."; Rec."Del. Date For. IN REMADV Arch.")
#pragma warning restore AL0432 // Task#37394 
                    {
                    }
#pragma warning disable AL0432 // Task#37394 
                    field(CalcDateArchiv_INREMADV; Rec.CalcDateArchiv_INREMADV())
#pragma warning restore AL0432 // Task#37394 
                    {
                        ToolTip = 'Specifies the Deletion Date.';
                        Caption = 'Delete Data to (from Today())';
                        Editable = false;
                    }
                }
                group("IN SLSRPT")
                {
                    Caption = 'IN SLSRPT';
                    field("Del. Date For. IN SLSRPT Arch."; Rec."Del. Date For. IN SLSRPT Arch.")
                    {
                    }
                    field(CalcDateArchiv_INSLSRPT; Rec.CalcDateArchiv_INSLSRPT())
                    {
                        ToolTip = 'Specifies the Deletion Date.';
                        Caption = 'Delete Data to (from Today())';
                        Editable = false;
                    }
                }
                group("IN INVOICE")
                {
                    Caption = 'IN INVOIC';
                    field("Del. Date For. IN INVOICE Arch"; Rec."Del. Date For. IN INVOICE Arch")
                    {
                    }
                    field(CalcDateArchiv_ININVOICE; Rec.CalcDateArchiv_ININVOICE())
                    {
                        ToolTip = 'Specifies the Deletion Date.';
                        Caption = 'Delete Data to (from Today())';
                        Editable = false;
                    }
                }
                group("IN INVRPT")
                {
                    Caption = 'IN INVRPT';
                    field("Del. Date For. IN INVRPT Arch."; Rec."Del. Date For. IN INVRPT Arch.")
                    {
                    }
                    field(CalcDateArchiv_INSINVRPT; Rec.CalcDateArchiv_INSINVRPT())
                    {
                        ToolTip = 'Specifies the Deletion Date.';
                        Caption = 'Delete Data to (from Today())';
                        Editable = false;
                    }
                }
                group("IN ORDERS")
                {
                    Caption = 'IN ORDERS';
                    field("Del. Date For. IN ORDERS Arch."; Rec."Del. Date For. IN ORDERS Arch.")
                    {
                    }
                    field(CalcDateArchiv_INORDERS; Rec.CalcDateArchiv_INORDERS())
                    {
                        ToolTip = 'Specifies the Deletion Date';
                        Caption = 'Delete Data to (from Today())';
                        Editable = false;
                    }
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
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
                Caption = 'EDI Message Implementations';
                RunObject = page "BET FN IN EDI Message Setup";
                Image = Import;
                ToolTip = 'EDI Message Implementations';
            }
        }
        area(Processing)
        {
            action("Define EDI Error Codes")
            {
                Caption = 'Define EDI Error Codes';
                ToolTip = 'Define EDI Error Codes';
                Image = Default;

                trigger OnAction()
                var
                    TempEDIErrorCodes_LTT: Record "BET FN EDI Error Codes" temporary;
                    InitializationSuccessfulMsg: Label 'The initialization was successful.';
                begin
                    TempEDIErrorCodes_LTT.CreateEdiErrorCodes();
                    Message(InitializationSuccessfulMsg);
                end;
            }
            action("Delete History Data")
            {
                Caption = 'Delete History Data';
                ToolTip = 'Delete History Data';
                Image = DeleteExpiredComponents;

                trigger OnAction()
                var
                    DeleteEDIDataArchive_LC: Codeunit "BET FN Delete EDI Data Archive";
                    ConfirmManagement: Codeunit "Confirm Management";
                    DeleteHistDataContinueQst: Label 'Delete historical Data. Continue?';
                begin
                    if ConfirmManagement.GetResponse(DeleteHistDataContinueQst, false) then
                        DeleteEDIDataArchive_LC.Run();
                end;
            }
            action(CheckConnection)
            {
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

            action(DeleteABSConnectionInfo)
            {
                Caption = 'Delete Storage Connection information';
                ToolTip = 'Deletes Storage Connection information (Token and Shared Key).';
                Image = AboutNav;

                trigger OnAction()
                var
                    BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
                begin
                    BETFNEDIMgt.DeleteABSStorageConnection();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';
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
    end;

    var
        PageEdit: Boolean;
        ABSSAStoken, ABSSAStokenTest, ABSSharedKeyImport, ABSSharedKeyImportTest : Text;

}