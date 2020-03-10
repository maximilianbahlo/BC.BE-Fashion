page 5079440 "EDI Setup"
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
    SourceTable = "EDI Setup";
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
                }
                field("Freight Charge Sign"; "Freight Charge Sign")
                {
                }
                field("Packaging Charge Sign"; "Packaging Charge Sign")
                {
                }
                field("Discount Charge Sign"; "Discount Charge Sign")
                {
                }
                field("OUT DESADV Source Type"; "OUT DESADV Source Type")
                {
                }
                field(Separator; Separator)
                {
                }
                field("Freight Item Charge"; "Freight Item Charge")
                {
                    Visible = false;
                }
                field("Packaging Item Charge"; "Packaging Item Charge")
                {
                    Visible = false;
                }
                field("Create Master Data"; "Create Master Data")
                {
                }
                field("Use UTF-8 Files"; "Use UTF-8 Files")
                {
                }
                field("Def. Return Reason Code"; "Def. Return Reason Code")
                {
                }
                field("Def. Order Type Purch. Diff"; "Def. Order Type Purch. Diff")
                {
                }
                field("Cancel Reason Not Avail. Qty."; "Cancel Reason Not Avail. Qty.")
                {
                }
            }
            group("File Paths")
            {
                Caption = 'File Paths';
                group(Produktiv)
                {
                    Caption = 'Produktivumgebung';
                    field("EDI Import Path"; "EDI Import Path")
                    {
                    }
                    field("EDI Import Archive Path"; "EDI Import Archive Path")
                    {
                    }
                    field("EDI Export Path"; "EDI Export Path")
                    {
                    }
                    field("EDI Export Archive Path"; "EDI Export Archive Path")
                    {
                    }
                    field("Days Tolerance Delivery"; "Days Tolerance Delivery")
                    {
                        Visible = false;
                    }
                }
                group(Test)
                {
                    Caption = 'Testumgebung';
                    field("EDI Test Import Path"; "EDI Test Import Path")
                    {
                    }
                    field("EDI Test Import Archive Path"; "EDI Test Import Archive Path")
                    {
                    }
                    field("EDI Test Export Path"; "EDI Test Export Path")
                    {
                    }
                    field("EDI Test Export Archive Path"; "EDI Test Export Archive Path")
                    {
                    }
                }
            }
            group(Journals)
            {
                Caption = 'Journals';
                Visible = false;
                field("SLSRPT Jounal Template"; "SLSRPT Jounal Template")
                {
                }
                field("SLSRPT Journal Name"; "SLSRPT Journal Name")
                {
                }
                field("SLSRPT Failure Journal Name"; "SLSRPT Failure Journal Name")
                {
                }
                field("INVRPT Journal Template"; "INVRPT Journal Template")
                {
                }
                field("INVRPT Journal Name"; "INVRPT Journal Name")
                {
                }
                field("INVRPT Trans. Journal Template"; "INVRPT Trans. Journal Template")
                {
                }
                field("INVRPT Trans. Journal Name"; "INVRPT Trans. Journal Name")
                {
                }
            }
            group(Numbering)
            {
                Caption = 'Numbering';
                field("Event Nos."; "Event Nos.")
                {
                }
                field("IN PRICAT-Nos."; "IN PRICAT-Nos.")
                {
                }
                field("IN ORDERS-Nos."; "IN ORDERS-Nos.")
                {
                }
                field("IN ORDRSP-Nos."; "IN ORDRSP-Nos.")
                {
                }
                field("IN DESADV-Nos."; "IN DESADV-Nos.")
                {
                }
                field("IN SLSRPT-Nos."; "IN SLSRPT-Nos.")
                {
                }
                field("IN INVOIC-Nos."; "IN INVOIC-Nos.")
                {
                }
                field("IN INVRPT-Nos."; "IN INVRPT-Nos.")
                {
                }
                field("EDI external address"; "EDI external address")
                {
                }
                field("OUT PRICAT-Nos."; "OUT PRICAT-Nos.")
                {
                }
                field("OUT ORDERS-Nos."; "OUT ORDERS-Nos.")
                {
                }
                field("OUT ORDRSP-Nos."; "OUT ORDRSP-Nos.")
                {
                }
                field("OUT DESADV-Nos."; "OUT DESADV-Nos.")
                {
                }
                field("OUT SLSRPT-Nos."; "OUT SLSRPT-Nos.")
                {
                }
                field("OUT INVOIC-Nos."; "OUT INVOIC-Nos.")
                {
                }
                field("OUT INVRPT-Nos."; "OUT INVRPT-Nos.")
                {
                }
                field("IN REMADV-Nos."; "IN REMADV-Nos.")
                {
                }
                field("OUT RECADV-Nos."; "OUT RECADV-Nos.")
                {
                }
                field("EDI Export Nos."; "EDI Export Nos.")
                {
                }
                field("Export Plan. Nos."; "Export Plan. Nos.")
                {
                }
            }
            group("Message Names")
            {
                Caption = 'Message Names';
                field("PRICAT Message Name"; "PRICAT Message Name")
                {
                }
                field("ORDERS Message name"; "ORDERS Message name")
                {
                }
                field("ORDRSP Message name"; "ORDRSP Message name")
                {
                }
                field("DESADV Message name"; "DESADV Message name")
                {
                }
                field("INVOIC Message name"; "INVOIC Message name")
                {
                }
                field("SLSRPT Message name"; "SLSRPT Message name")
                {
                }
                field("INVRPT Message name"; "INVRPT Message name")
                {
                }
                field("INVRPT Transfer Document Type"; "INVRPT Transfer Document Type")
                {
                }
                field("INVRPT Inventory Document Type"; "INVRPT Inventory Document Type")
                {
                }
                field("Check BTE Key Sequence"; "Check BTE Key Sequence")
                {
                }
                field("<OUT DESADV Source Type_2>"; "OUT DESADV Source Type")
                {
                }
                field("Default EDI Order Type"; "Default EDI Order Type")
                {
                }
                field("Order Type Consignation"; "Order Type Consignation")
                {
                }
                field("Return Reason Consignation"; "Return Reason Consignation")
                {
                }
                field("DESADV Return Receipt Flag"; "DESADV Return Receipt Flag")
                {
                }
                field("REMADV Message Name"; "REMADV Message Name")
                {
                }
                field("RECADV Message name"; "RECADV Message name")
                {
                }
            }
            group("Immediately Export")
            {
                Caption = 'Immediately Export';
                field("OUT DESADV Immediately Export"; "OUT DESADV Immediately Export")
                {
                }
                field("OUT INVOIC Immediately Export"; "OUT INVOIC Immediately Export")
                {
                }
                field("OUT ORDRSP Immediately Export"; "OUT ORDRSP Immediately Export")
                {
                }
                field("OUT PRICAT Immediately Export"; "OUT PRICAT Immediately Export")
                {
                }
                field("OUT ORDERS Immediately Export"; "OUT ORDERS Immediately Export")
                {
                }
                field("OUT SLSRPT Immediately Export"; "OUT SLSRPT Immediately Export")
                {
                }
                field("OUT INVRPT Immediately Export"; "OUT INVRPT Immediately Export")
                {
                }
                field("Summarize OUT Documents"; "Summarize OUT Documents")
                {
                }
            }
            group("Process EDI Documents")
            {
                Caption = 'Process EDI Documents';
                field("Process IN PRICAT"; "Process IN PRICAT")
                {
                }
                field("Process IN ORDRSP"; "Process IN ORDRSP")
                {
                }
                field("Process IN DESADV"; "Process IN DESADV")
                {
                }
                field("Process IN SLSRPT"; "Process IN SLSRPT")
                {
                }
                field("Process IN INVRPT"; "Process IN INVRPT")
                {
                }
                field("Process IN INVOIC"; "Process IN INVOIC")
                {
                }
                field("Process IN ORDERS"; "Process IN ORDERS")
                {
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

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field(CalcDateArchiv_EDIErrorCodes; CalcDateArchiv_EDIErrorCodes())
                    {
                        Caption = 'Detele Data to (from Today())';
                        Editable = false;
                    }
                }
                group("IN PRICAT")
                {
                    Caption = 'IN PRICAT';
                    field("Del. Date For. IN PRICAT Arch."; "Del. Date For. IN PRICAT Arch.")
                    {

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field(CalcDateArchiv_INPRICAT; CalcDateArchiv_INPRICAT())
                    {
                        Caption = 'Detele Data to (from Today())';
                        Editable = false;
                    }
                }
                group("IN ORDRSP")
                {
                    Caption = 'IN ORDRSP';
                    field("Del. Date For. IN ORDRSP Arch."; "Del. Date For. IN ORDRSP Arch.")
                    {

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field(CalcDateArchiv_INORDRSP; CalcDateArchiv_INORDRSP())
                    {
                        Caption = 'Detele Data to (from Today())';
                        Editable = false;
                    }
                }
                group("IN DESADV")
                {
                    Caption = 'IN DESADV';
                    field("Del. Date For. IN DESADV Arch."; "Del. Date For. IN DESADV Arch.")
                    {

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field(CalcDateArchiv_INDESADV; CalcDateArchiv_INDESADV())
                    {
                        Caption = 'Detele Data to (from Today())';
                        Editable = false;
                    }
                }
                group("IN REMADV")
                {
                    Caption = 'IN REMADV';
                    field("Del. Date For. IN REMADV Arch."; "Del. Date For. IN REMADV Arch.")
                    {

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field(CalcDateArchiv_INREMADV; CalcDateArchiv_INREMADV())
                    {
                        Caption = 'Detele Data to (from Today())';
                        Editable = false;
                    }
                }
                group("IN SLSRPT")
                {
                    Caption = 'IN SLSRPT';
                    field("Del. Date For. IN SLSRPT Arch."; "Del. Date For. IN SLSRPT Arch.")
                    {

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field(CalcDateArchiv_INSLSRPT; CalcDateArchiv_INSLSRPT())
                    {
                        Caption = 'Detele Data to (from Today())';
                        Editable = false;
                    }
                }
                group("IN INVOICE")
                {
                    Caption = 'IN INVOICE';
                    field("Del. Date For. IN INVOICE Arch"; "Del. Date For. IN INVOICE Arch")
                    {

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field(CalcDateArchiv_ININVOICE; CalcDateArchiv_ININVOICE())
                    {
                        Caption = 'Detele Data to (from Today())';
                        Editable = false;
                    }
                }
                group("IN INVRPT")
                {
                    Caption = 'IN INVRPT';
                    field("Del. Date For. IN INVRPT Arch."; "Del. Date For. IN INVRPT Arch.")
                    {

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field(CalcDateArchiv_INSINVRPT; CalcDateArchiv_INSINVRPT())
                    {
                        Caption = 'Detele Data to (from Today())';
                        Editable = false;
                    }
                }
                group("IN ORDERS")
                {
                    Caption = 'IN ORDERS';
                    field("Del. Date For. IN ORDERS Arch."; "Del. Date For. IN ORDERS Arch.")
                    {

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field(CalcDateArchiv_INORDERS; CalcDateArchiv_INORDERS())
                    {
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
        area(processing)
        {
            action("EDI Fehlercodes initialisieren")
            {
                Caption = 'Define EDI Error Codes';
                Image = Default;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    EDIErrorCodes_LTT: Record "EDI Error Codes" temporary;
                begin
                    EDIErrorCodes_LTT.CreateEdiErrorCodes();
                end;
            }
            action("Delete History Data")
            {
                Caption = 'Delete History Data';
                Image = DeleteExpiredComponents;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    DeleteEDIDataArchive_LC: Codeunit "Delete EDI Data Archive";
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

