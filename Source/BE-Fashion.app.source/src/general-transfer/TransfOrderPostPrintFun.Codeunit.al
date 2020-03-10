codeunit 5138679 "TransfOrder-Post + Print Fun."
{
    // FN BEDAV USC 02.10.15 Anpassung an CU 11
    // BEDAV TK 16.10.2016 Ticket 559
    // beterna CLI 02.07.19 Objekt angelegt, ersetzt COD5707 TransferOrder-Post + Print


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure TransferOrderPostPrint_FN(var TransHeader_PT: Record "Transfer Header"; var IsHandled_P: Boolean)
    var
        TransLine_LT: Record "Transfer Line";
        FashionSetup_LT: Record "Fashion Setup";
        TransferPostShipment_LC: Codeunit "TransferOrder-Post Shipment";
        TransferPostReceipt_LC: Codeunit "TransferOrder-Post Receipt";
        TransfOrderWithoutTransfer_LC: Codeunit "TransferOrder-Without Transfer";
        DefaultNumber_L: Integer;
        Selection_L: Option " ",Shipment,Receipt,WithoutTransit;
        ShipReceiveWithoutTransitTxt: Label '&Ship,&Receive,&Without Transit';
        PostPrintWithoutTransitLocationQst: Label 'Post and print direct transfer without transit location?';
    begin
        // beterna CLI 02.07.19
        // ersetzt COD5707 TransferOrder-Post + Print

        // BEDAV USC  02.10.15: Selection Option WithoutTransit ergänzt
        with TransHeader_PT do begin
            if "In-Transit Code" = '' then
                DefaultNumber_L := Selection_L::WithoutTransit
            else begin
                CheckInventoryType_FN(TransHeader_PT);
                TransLine_LT.SetRange("Document No.", "No.");
                if TransLine_LT.Find('-') then
                    repeat
                        if (TransLine_LT."Quantity Shipped" < TransLine_LT.Quantity) and
                           (DefaultNumber_L = 0)
                        then
                            DefaultNumber_L := Selection_L::Shipment;
                        if (TransLine_LT."Quantity Received" < TransLine_LT.Quantity) and
                           (DefaultNumber_L = 0)
                        then
                            DefaultNumber_L := Selection_L::Receipt;
                    until (TransLine_LT.Next() = 0) or (DefaultNumber_L > 0);
            end;
            if "Direct Transfer" then begin
                // beterna DAN 10.04.18..
                FashionSetup_LT.Get();
                if FashionSetup_LT."Post direct Transfer with FN" then begin
                    if Confirm(PostPrintWithoutTransitLocationQst, true) then begin
                        TransfOrderWithoutTransfer_LC.Run(TransHeader_PT);
                        PrintReport(TransHeader_PT, Selection_L::WithoutTransit);
                    end;
                end else begin
                    // ..beterna DAN 10.04.18
                    TransferPostShipment_LC.SetSuppressCommit(true);
                    TransferPostShipment_LC.Run(TransHeader_PT);
                    TransferPostReceipt_LC.SetSuppressCommit(true);
                    TransferPostReceipt_LC.Run(TransHeader_PT);
                    PrintReport(TransHeader_PT, Selection_L::Receipt);
                end;    // beterna DAN 10.04.18
            end else begin
                if DefaultNumber_L = 0 then
                    DefaultNumber_L := Selection_L::Shipment;
                Selection_L := StrMenu(ShipReceiveWithoutTransitTxt, DefaultNumber_L);
                case Selection_L of
                    0:
                        exit;
                    Selection_L::Shipment:
                        begin
                            TransferPostShipment_LC.SetSuppressCommit(true);
                            TransferPostShipment_LC.Run(TransHeader_PT);
                        end;
                    Selection_L::Receipt:
                        begin
                            TransferPostReceipt_LC.SetSuppressCommit(true);
                            TransferPostReceipt_LC.Run(TransHeader_PT);
                        end;
                    Selection_L::WithoutTransit:
                        TransfOrderWithoutTransfer_LC.Run(TransHeader_PT);
                end;
                PrintReport(TransHeader_PT, Selection_L);
            end;
        end;

        IsHandled_P := true;
    end;

    procedure PrintReport(TransHeaderSource: Record "Transfer Header"; Selection: Option " ",Shipment,Receipt,WithoutTransit)
    begin
        // BEDAV USC  02.10.15: Selection Option WithoutTransit ergänzt
        Commit(); //BEDAV TK 16.10.2016 Ticket 559

        with TransHeaderSource do
            case Selection of
                Selection::Shipment, Selection::WithoutTransit:  // BEDAV USC 02.10.15 Selection::WithoutTransit ergänzt
                    PrintShipment("Last Shipment No.");
                Selection::Receipt:
                    PrintReceipt("Last Receipt No.");
            end;
    end;

    local procedure PrintShipment(DocNo: Code[20])
    var
        TransShptHeader: Record "Transfer Shipment Header";
    begin
        if TransShptHeader.Get(DocNo) then begin
            TransShptHeader.SetRecFilter();
            TransShptHeader.PrintRecords(false);
        end;
    end;

    local procedure PrintReceipt(DocNo: Code[20])
    var
        TransRcptHeader: Record "Transfer Receipt Header";
    begin
        if TransRcptHeader.Get(DocNo) then begin
            TransRcptHeader.SetRecFilter();
            TransRcptHeader.PrintRecords(false);
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckInventoryType_FN(var TransHeader_PT: Record "Transfer Header")
    var
        TransitLoca_LT: Record Location;
        ToLoca_LT: Record Location;
    begin
        TransitLoca_LT.Get(TransHeader_PT."In-Transit Code");
        ToLoca_LT.Get(TransHeader_PT."Transfer-to Code");
        TransitLoca_LT.TestField(Type, ToLoca_LT.Type);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterPost(var TransHeader: Record "Transfer Header")
    begin
    end;
}

