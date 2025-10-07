/// <summary>
/// [general-transfer]
/// Modules: 
/// </summary>
codeunit 5138678 "BET FN TransOrd PostYesNo Func"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "Location" = r,
                      tabledata "Transfer Line" = r;

    procedure TransferOrderPostYesNo_FN(var TransHeader_PT: Record "Transfer Header"; var IsHandled_P: Boolean)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        TransferLine_LT: Record "Transfer Line";
        BETFNScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
        BETFNICTransferOrder: Codeunit "BET FN IC Transfer Order";
        TransfOrderWithoutTransfer_LC: Codeunit "BET FN TransfOrd Without Trans";
        BETFNTransOrdPostRcptFct: Codeunit "BET FN Trans Ord Post Rcpt Fct";
        BETFNTransOrdPostShptFct: Codeunit "BET FN Trans Ord Post Shpt Fct";
        ConfirmManagement: Codeunit "Confirm Management";
        DefaultNumber_L: Integer;
        PostDirectTransferWithoutTransitLocationQst: Label 'Post direct transfer without transit location?';
        ShipReceiveWithoutTransitLbl: Label '&Ship,&Receive,&Without Transit';
        Selection_L: Option " ",Shipment,Receipt;
    begin
        OnBeforeTransferOrderPostYesNo(IsHandled_P, TransHeader_PT);
        if IsHandled_P then
            exit;

        IsHandled_P := true;    // must be done here, otherwise the exit after the cancel would cause a second question in the base app

        // [scancheck] Check if scan header exists   
        BETFNScanCheckMgt.ExistsScanDocumentPostAbout(TransHeader_PT."No.", true);

        // [intercompany] Check on IC Transfer Order if direct transfer.
        BETFNICTransferOrder.CheckDirectTransfer(TransHeader_PT);

        if TransHeader_PT."In-Transit Code" = '' then
            DefaultNumber_L := 3
        else begin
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
            FashionSetup_LT.Get();
            if FashionSetup_LT."Post direct Transfer with FN" then begin
                if ConfirmManagement.GetResponse(PostDirectTransferWithoutTransitLocationQst, true) then
                    TransfOrderWithoutTransfer_LC.Run(TransHeader_PT)
            end else begin
                Clear(BETFNTransOrdPostShptFct);
                BETFNTransOrdPostShptFct.CallTransOrdPostShipmentWithSupressedCommit(TransHeader_PT);
                Clear(BETFNTransOrdPostRcptFct);
                BETFNTransOrdPostRcptFct.CallTransOrdPostReceiptWithSupressedCommit(TransHeader_PT);
            end;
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

    [Obsolete('#39897 - will be removed in the future', '26.5')]
    procedure CheckInventoryType_FN(var TransHeader_PT: Record "Transfer Header")
    var
        ToLoca_LT: Record Location;
        TransitLoca_LT: Record Location;
    begin
        TransitLoca_LT.Get(TransHeader_PT."In-Transit Code");
        ToLoca_LT.Get(TransHeader_PT."Transfer-to Code");
        TransitLoca_LT.TestField("BET FN Type", ToLoca_LT."BET FN Type");
    end;

    [Obsolete('#33510 - not in use - will be removed in the future', '24.4')]
    [IntegrationEvent(false, false)]
    local procedure OnAfterPost(var TransHeader: Record "Transfer Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTransferOrderPostYesNo(var IsHandled: Boolean; var TransferHeader: Record "Transfer Header")
    begin
    end;
}

