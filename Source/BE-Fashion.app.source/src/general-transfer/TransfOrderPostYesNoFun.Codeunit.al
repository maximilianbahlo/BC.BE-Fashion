codeunit 5138678 "TransfOrder-Post (Yes/No) Fun."
{
    // BEDAV USC 04.12.14 - CONFIRM bevor Posting Date auf WorkDate() gesetzt wird
    // beterna DAN 10.04.18 - Direct Transfer für FN
    // beterna CLI 02.07.19 - Objekt angelegt, ersetzt COD5706 TransferOrder-Post (Yes/No)


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure TransferOrderPostYesNo_FN(var TransHeader_PT: Record "Transfer Header"; var IsHandled_P: Boolean)
    var
        TransLine_LT: Record "Transfer Line";
        FashionSetup_LT: Record "Fashion Setup";
        TransferPostShipment_LC: Codeunit "TransferOrder-Post Shipment";
        TransferPostReceipt_LC: Codeunit "TransferOrder-Post Receipt";
        TransfOrderWithoutTransfer_LC: Codeunit "TransferOrder-Without Transfer";
        DefaultNumber_L: Integer;
        Selection_L: Option " ",Shipment,Receipt;
        ShipReceiveWithoutTransitLbl: Label '&Ship,&Receive,&Without Transit';
        PostDirectTransferWithoutTransitLocationQst: Label 'Post direct transfer without transit location?';
    begin
        // beterna CLI 02.07.19
        // ersetzt COD5706 TransferOrder-Post (Yes/No)
        with TransHeader_PT do begin
            if "In-Transit Code" = '' then
                DefaultNumber_L := 3
            else begin
                CheckInventoryType_FN(TransHeader_PT);
                TransLine_LT.SetRange("Document No.", "No.");
                if TransLine_LT.Find('-') then
                    repeat
                        if (TransLine_LT."Quantity Shipped" < TransLine_LT.Quantity) and
                           (DefaultNumber_L = 0)
                        then
                            DefaultNumber_L := 1;
                        if (TransLine_LT."Quantity Received" < TransLine_LT.Quantity) and
                           (DefaultNumber_L = 0)
                        then
                            DefaultNumber_L := 2;
                    until (TransLine_LT.Next() = 0) or (DefaultNumber_L > 0);
            end;
            if "Direct Transfer" then begin
                // beterna DAN 10.04.18..
                FashionSetup_LT.Get();
                if FashionSetup_LT."Post direct Transfer with FN" then begin
                    if Confirm(PostDirectTransferWithoutTransitLocationQst, true) then
                        TransfOrderWithoutTransfer_LC.Run(TransHeader_PT)
                end else begin
                    // ..beterna DAN 10.04.18
                    TransferPostShipment_LC.SetSuppressCommit(true);
                    TransferPostShipment_LC.Run(TransHeader_PT);
                    TransferPostReceipt_LC.SetSuppressCommit(true);
                    TransferPostReceipt_LC.Run(TransHeader_PT);
                end;    // beterna DAN 10.04.18
            end else begin
                if DefaultNumber_L = 0 then
                    DefaultNumber_L := 1;
                Selection_L := StrMenu(ShipReceiveWithoutTransitLbl, DefaultNumber_L);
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
                    3:
                        TransfOrderWithoutTransfer_LC.Run(TransHeader_PT);
                end;
            end;
        end;
        IsHandled_P := true;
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

