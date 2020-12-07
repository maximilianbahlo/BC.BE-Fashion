/// <summary>
/// [edi]
/// Modules: 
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

    Caption = 'EDI Setup';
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
                field("LCY Code ISO"; "LCY Code ISO")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the local currency code using the ISO-format.';
                }
                field("Freight Charge Sign"; "Freight Charge Sign")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Freight Charge Sign.';
                }
                field("Packaging Charge Sign"; "Packaging Charge Sign")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Packaging Charge Sign.';
                }
                field("Discount Charge Sign"; "Discount Charge Sign")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Charge Sign.';
                }
                field("OUT DESADV Source Type"; "OUT DESADV Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT DESADV Source Type.';
                }
                field(Separator; Separator)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the separator in csv-files.';
                }
                field("Freight Item Charge"; "Freight Item Charge")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Freight Item Charge.';
                    Visible = false;
                }
                field("Packaging Item Charge"; "Packaging Item Charge")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Packaging Item Charge.';
                    Visible = false;
                }
                field("Create Master Data"; "Create Master Data")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if master data will be created from EDI-documents.';
                }
                field("Use UTF-8 Files"; "Use UTF-8 Files")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if UTF-8 Files are used.';
                }
                field("Def. Return Reason Code"; "Def. Return Reason Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Return Reason Code.';
                }
                field("Def. Order Type Purch. Diff"; "Def. Order Type Purch. Diff")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Order Type that is used for Purchase Differences.';
                }
                field("Cancel Reason Not Avail. Qty."; "Cancel Reason Not Avail. Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cancel Reason for not available quantity.';
                }
            }
            group("File Paths")
            {
                Caption = 'File Paths';
                group(Produktiv)
                {
                    Caption = 'Live System';
                    field("EDI Import Path"; "EDI Import Path")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the import path for EDI-documents.';
                    }
                    field("EDI Import Archive Path"; "EDI Import Archive Path")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the path where imported EDI-documents will be archived.';
                    }
                    field("EDI Export Path"; "EDI Export Path")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the export path for EDI-documents.';
                    }
                    field("EDI Export Archive Path"; "EDI Export Archive Path")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the path where exported EDI-documents will be archived.';
                    }
                    field("Days Tolerance Delivery"; "Days Tolerance Delivery")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the number of Tolerance Days for Delivery.';
                        Visible = false;
                    }
                }
                group(Test)
                {
                    Caption = 'Test System';
                    field("EDI Test Import Path"; "EDI Test Import Path")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the import path for EDI-documents.';
                    }
                    field("EDI Test Import Archive Path"; "EDI Test Import Archive Path")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the path where imported EDI-documents will be archived.';
                    }
                    field("EDI Test Export Path"; "EDI Test Export Path")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the path where exported EDI-documents will be archived.';
                    }
                    field("EDI Test Export Archive Path"; "EDI Test Export Archive Path")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the number of Tolerance Days for Delivery.';
                    }
                }
            }
            group(Journals)
            {
                Caption = 'Journals';
                Visible = false;
                field("SLSRPT Jounal Template"; "SLSRPT Jounal Template")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the SLSRPT Jounal Template.';
                }
                field("SLSRPT Journal Name"; "SLSRPT Journal Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the SLSRPT Journal Name.';
                }
                field("SLSRPT Failure Journal Name"; "SLSRPT Failure Journal Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the SLSRPT Failure Journal Name.';
                }
                field("INVRPT Journal Template"; "INVRPT Journal Template")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the INVRPT Journal Template.';
                }
                field("INVRPT Journal Name"; "INVRPT Journal Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the INVRPT Journal Name.';
                }
                field("INVRPT Trans. Journal Template"; "INVRPT Trans. Journal Template")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the INVRPT Transfer Journal Template.';
                }
                field("INVRPT Trans. Journal Name"; "INVRPT Trans. Journal Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the INVRPT Transfer Journal Name.';
                }
            }
            group(Numbering)
            {
                Caption = 'Numbering';
                field("Event Nos."; "Event Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event number series.';
                }
                field("IN PRICAT-Nos."; "IN PRICAT-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN PRICAT number series.';
                }
                field("IN ORDERS-Nos."; "IN ORDERS-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN ORDERS number series.';
                }
                field("IN ORDRSP-Nos."; "IN ORDRSP-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN ORDRSP number series.';
                }
                field("IN DESADV-Nos."; "IN DESADV-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN DESADV number series.';
                }
                field("IN SLSRPT-Nos."; "IN SLSRPT-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN SLSRPT number series.';
                }
                field("IN INVOIC-Nos."; "IN INVOIC-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN INVOIC number series.';
                }
                field("IN INVRPT-Nos."; "IN INVRPT-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN INVRPT number series.';
                }
                field("EDI external address"; "EDI external address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the external EDI address.';
                }
                field("OUT PRICAT-Nos."; "OUT PRICAT-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT PRICAT number series.';
                }
                field("OUT ORDERS-Nos."; "OUT ORDERS-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT ORDERS number series.';
                }
                field("OUT ORDRSP-Nos."; "OUT ORDRSP-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT ORDRSP number series.';
                }
                field("OUT DESADV-Nos."; "OUT DESADV-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT DESADV number series.';
                }
                field("OUT SLSRPT-Nos."; "OUT SLSRPT-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT SLSRPT number series.';
                }
                field("OUT INVOIC-Nos."; "OUT INVOIC-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT INVOIC number series.';
                }
                field("OUT INVRPT-Nos."; "OUT INVRPT-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT INVRPT number series.';
                }
                field("IN REMADV-Nos."; "IN REMADV-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN REMADV number series.';
                }
                field("OUT RECADV-Nos."; "OUT RECADV-Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT RECADV number series.';
                }
                field("EDI Export Nos."; "EDI Export Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Export number series.';
                }
                field("Export Plan. Nos."; "Export Plan. Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Export Planning number series.';
                }
            }
            group("Message Names")
            {
                Caption = 'Message Names';
                field("PRICAT Message Name"; "PRICAT Message Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PRICAT Message Name.';
                }
                field("ORDERS Message name"; "ORDERS Message name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the ORDERS Message name.';
                }
                field("ORDRSP Message name"; "ORDRSP Message name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the ORDRSP Message name.';
                }
                field("DESADV Message name"; "DESADV Message name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DESADV Message name.';
                }
                field("INVOIC Message name"; "INVOIC Message name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the INVOIC Message name.';
                }
                field("SLSRPT Message name"; "SLSRPT Message name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the SLSRPT Message name.';
                }
                field("INVRPT Message name"; "INVRPT Message name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the INVRPT Message name.';
                }
                field("INVRPT Transfer Document Type"; "INVRPT Transfer Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the INVRPT Transfer Document Type.';
                }
                field("INVRPT Inventory Document Type"; "INVRPT Inventory Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the INVRPT Inventory Document Type.';
                }
                field("Check BTE Key Sequence"; "Check BTE Key Sequence")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the BTE Key Sequence will be checked.';
                }
                field("<OUT DESADV Source Type_2>"; "OUT DESADV Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT DESADV Source Type.';
                }
                field("Default EDI Order Type"; "Default EDI Order Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Default EDI Order Type.';
                }
                field("Order Type Consignation"; "Order Type Consignation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type for consignation documents.';
                }
                field("Return Reason Consignation"; "Return Reason Consignation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Return Reason for Consignation.';
                }
                field("DESADV Return Receipt Flag"; "DESADV Return Receipt Flag")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DESADV Return Receipt Flag.';
                }
                field("REMADV Message Name"; "REMADV Message Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the REMADV Message Name.';
                }
                field("RECADV Message name"; "RECADV Message name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RECADV Message name.';
                }
            }
            group("Immediately Export")
            {
                Caption = 'Immediately Export';
                field("OUT DESADV Immediately Export"; "OUT DESADV Immediately Export")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if an outgoing DESADV is exported immediately.';
                }
                field("OUT INVOIC Immediately Export"; "OUT INVOIC Immediately Export")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if an outgoing INVOIC is exported immediately.';
                }
                field("OUT ORDRSP Immediately Export"; "OUT ORDRSP Immediately Export")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if an outgoing ORDRSP is exported immediately.';
                }
                field("OUT PRICAT Immediately Export"; "OUT PRICAT Immediately Export")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if an outgoing PRICAT is exported immediately.';
                }
                field("OUT ORDERS Immediately Export"; "OUT ORDERS Immediately Export")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if an outgoing ORDERS is exported immediately.';
                }
                field("OUT SLSRPT Immediately Export"; "OUT SLSRPT Immediately Export")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if an outgoing SLSRPT is exported immediately.';
                }
                field("OUT INVRPT Immediately Export"; "OUT INVRPT Immediately Export")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if an outgoing INVRPT is exported immediately.';
                }
                field("Summarize OUT Documents"; "Summarize OUT Documents")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if outgoing documents will be summarized.';
                }
            }
            group("Process EDI Documents")
            {
                Caption = 'Process EDI Documents';
                field("Process IN PRICAT"; "Process IN PRICAT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if incoming PRICAT-Documents will be processed.';
                }
                field("Process IN ORDRSP"; "Process IN ORDRSP")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if incoming ORDRSP-Documents will be processed.';
                }
                field("Process IN DESADV"; "Process IN DESADV")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if incoming DESADV-Documents will be processed.';
                }
                field("Process IN SLSRPT"; "Process IN SLSRPT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if incoming SLSRPT-Documents will be processed.';
                }
                field("Process IN INVRPT"; "Process IN INVRPT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if incoming INVRPT-Documents will be processed.';
                }
                field("Process IN INVOIC"; "Process IN INVOIC")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if incoming INVOIC-Documents will be processed.';
                }
                field("Process IN ORDERS"; "Process IN ORDERS")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if incoming ORDER-Documents will be processed.';
                }
            }
            group("Delete Archiv Data")
            {
                Caption = 'Delete Archiv Data';
                group("EDI Error Codes")
                {
                    Caption = 'EDI Error Codes';
                    field("Del. Date For. Error C. Arch."; "Del. Date For. Error C. Arch.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Date Formular';

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field(CalcDateArchiv_EDIErrorCodes; CalcDateArchiv_EDIErrorCodes())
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
                    field("Del. Date For. IN PRICAT Arch."; "Del. Date For. IN PRICAT Arch.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Deletion Date for the IN PRICAT-archive.';

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field(CalcDateArchiv_INPRICAT; CalcDateArchiv_INPRICAT())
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
                    field("Del. Date For. IN ORDRSP Arch."; "Del. Date For. IN ORDRSP Arch.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Deletion Date.';

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field(CalcDateArchiv_INORDRSP; CalcDateArchiv_INORDRSP())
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
                    field("Del. Date For. IN DESADV Arch."; "Del. Date For. IN DESADV Arch.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Deletion Date.';

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field(CalcDateArchiv_INDESADV; CalcDateArchiv_INDESADV())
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
                    field("Del. Date For. IN REMADV Arch."; "Del. Date For. IN REMADV Arch.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Deletion Date.';

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field(CalcDateArchiv_INREMADV; CalcDateArchiv_INREMADV())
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
                    field("Del. Date For. IN SLSRPT Arch."; "Del. Date For. IN SLSRPT Arch.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Deletion Date.';

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field(CalcDateArchiv_INSLSRPT; CalcDateArchiv_INSLSRPT())
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Deletion Date.';
                        Caption = 'Detele Data to (from Today())';
                        Editable = false;
                    }
                }
                group("IN INVOICE")
                {
                    Caption = 'IN INVOICE';
                    field("Del. Date For. IN INVOICE Arch"; "Del. Date For. IN INVOICE Arch")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Deletion Date.';

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field(CalcDateArchiv_ININVOICE; CalcDateArchiv_ININVOICE())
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
                    field("Del. Date For. IN INVRPT Arch."; "Del. Date For. IN INVRPT Arch.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Deletion Date.';

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field(CalcDateArchiv_INSINVRPT; CalcDateArchiv_INSINVRPT())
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
                    field("Del. Date For. IN ORDERS Arch."; "Del. Date For. IN ORDERS Arch.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Deletion Date.';

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field(CalcDateArchiv_INORDERS; CalcDateArchiv_INORDERS())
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
        area(processing)
        {
            action("EDI Fehlercodes initialisieren")
            {
                ApplicationArea = All;
                Caption = 'Define EDI Error Codes';
                Tooltip = 'Define EDI Error Codes';
                Image = Default;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    EDIErrorCodes_LTT: Record "BET FN EDI Error Codes" temporary;
                begin
                    EDIErrorCodes_LTT.CreateEdiErrorCodes();
                end;
            }
            action("Delete History Data")
            {
                ApplicationArea = All;
                Caption = 'Delete History Data';
                Tooltip = 'Delete History Data';
                Image = DeleteExpiredComponents;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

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
        }
    }

    trigger OnOpenPage()
    begin
        //BEDAV BL 22.03.2016
        Reset();
        if not Get() then begin
            Init();
            Insert();
        end;
    end;
}

