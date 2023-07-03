/// <summary>
/// [general-transfer]
/// Modules: 
/// </summary>
codeunit 5138678 "BET FN TransOrd PostYesNo Func"
{
    // BEDAV USC 04.12.14 - CONFIRM bevor Posting Date auf WorkDate() gesetzt wird
    // beterna DAN 10.04.18 - Direct Transfer für FN
    // beterna CLI 02.07.19 - Objekt angelegt, ersetzt COD5706 TransferOrder-Post (Yes/No)


    trigger OnRun()
    begin
    end;

    procedure TransferOrderPostYesNo_FN(var TransHeader_PT: Record "Transfer Header"; var IsHandled_P: Boolean)
    var
        TransferLine_LT: Record "Transfer Line";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        BETFNScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
        TransferPostShipment_LC: Codeunit "TransferOrder-Post Shipment";
        TransferPostReceipt_LC: Codeunit "TransferOrder-Post Receipt";
        TransfOrderWithoutTransfer_LC: Codeunit "BET FN TransfOrd Without Trans";
        BETFNTransOrdPostShptFct: Codeunit "BET FN Trans Ord Post Shpt Fct";
        BETFNTransOrdPostRcptFct: Codeunit "BET FN Trans Ord Post Rcpt Fct";
        DefaultNumber_L: Integer;
        Selection_L: Option " ",Shipment,Receipt;
        ShipReceiveWithoutTransitLbl: Label '&Ship,&Receive,&Without Transit';
        PostDirectTransferWithoutTransitLocationQst: Label 'Post direct transfer without transit location?';
    begin
        // beterna CLI 02.07.19
        // ersetzt COD5706 TransferOrder-Post (Yes/No)

        IsHandled_P := true;    // must be done here, otherwise the exit after the cancel would cause a second question in the base app

        // [scancheck] Check if scan header exists   
        BETFNScanCheckMgt.ExistsScanDocumentPostAbout(TransHeader_PT."No.", true);

        if TransHeader_PT."In-Transit Code" = '' then
            DefaultNumber_L := 3
        else begin
            CheckInventoryType_FN(TransHeader_PT);
            TransferLine_LT.SetRange("Document No.", TransHeader_PT."No.");
            if TransferLine_LT.Find('-') then
                repeat
                    if (TransferLine_LT."Quantity Shipped" < TransferLine_LT.Quantity) and
                       (DefaultNumber_L = 0)
                    then
                        DefaultNumber_L := 1;
                    if (TransferLine_LT."Quantity Received" < TransferLine_LT.Quantity) and
                       (DefaultNumber_L = 0)
                    then
                        DefaultNumber_L := 2;
                until (TransferLine_LT.Next() = 0) or (DefaultNumber_L > 0);
        end;
        if TransHeader_PT."Direct Transfer" then begin
            // beterna DAN 10.04.18..
            FashionSetup_LT.Get();
            if FashionSetup_LT."Post direct Transfer with FN" then begin
                if Confirm(PostDirectTransferWithoutTransitLocationQst, true) then
                    TransfOrderWithoutTransfer_LC.Run(TransHeader_PT)
            end else begin
                // ..beterna DAN 10.04.18
                Clear(BETFNTransOrdPostShptFct);
                BETFNTransOrdPostShptFct.CallTransOrdPostShipmentWithSupressedCommit(TransHeader_PT);
                Clear(BETFNTransOrdPostRcptFct);
                BETFNTransOrdPostRcptFct.CallTransOrdPostReceiptWithSupressedCommit(TransHeader_PT);
            end;
            // beterna DAN 10.04.18
        end else begin
            if DefaultNumber_L = 0 then
                DefaultNumber_L := 1;
            Selection_L := StrMenu(ShipReceiveWithoutTransitLbl, DefaultNumber_L);
            case Selection_L of
                0:
                    exit;
                Selection_L::Shipment:
                    begin
                        Clear(BETFNTransOrdPostShptFct);
                        BETFNTransOrdPostShptFct.CallTransOrdPostShipmentWithSupressedCommit(TransHeader_PT);
                    end;
                Selection_L::Receipt:
                    begin
                        Clear(BETFNTransOrdPostRcptFct);
                        BETFNTransOrdPostRcptFct.CallTransOrdPostReceiptWithSupressedCommit(TransHeader_PT);
                    end;
                3:
                    TransfOrderWithoutTransfer_LC.Run(TransHeader_PT);
            end;
        end;
    end;

    procedure CheckInventoryType_FN(var TransHeader_PT: Record "Transfer Header")
    var
        TransitLoca_LT: Record Location;
        ToLoca_LT: Record Location;
    begin
        TransitLoca_LT.Get(TransHeader_PT."In-Transit Code");
        ToLoca_LT.Get(TransHeader_PT."Transfer-to Code");
        TransitLoca_LT.TestField("BET FN Type", ToLoca_LT."BET FN Type");
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterPost(var TransHeader: Record "Transfer Header")
    begin
    end;
}

