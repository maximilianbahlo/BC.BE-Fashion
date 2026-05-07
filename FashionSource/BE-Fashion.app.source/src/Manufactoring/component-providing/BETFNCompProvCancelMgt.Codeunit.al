codeunit 5407595 "BET FN Comp. Prov. Cancel Mgt."
{
    Access = Public;
    Permissions =
        tabledata "BET FN Component Providing Hdr" = rm,
        tabledata "BET FN Providing Setup" = r,
        tabledata "BET FN Purchase Component Line" = rm,
        tabledata "Purchase Header" = r,
        tabledata "Transfer Header" = rim,
        tabledata "Transfer Line" = rim,
        tabledata "Transfer Shipment Header" = r,
        tabledata "Transfer Shipment Line" = r;
    procedure CancelComponentProviding(PurchaseHeader: Record "Purchase Header")
    var
        TransferHeader: Record "Transfer Header";
        ErrorText: Text;
        ErrorInfo: ErrorInfo;
    begin
        if not CheckCancelComponentProviding(PurchaseHeader, ErrorText) then begin
            ErrorInfo.Message(ErrorText);
            Error(ErrorInfo);
        end;

        // aus allen zur Bestellung gebuchten KBS-Umlagerungsausgängen wird ein neuer UA erstellt (gleich KBS "Storniert" setzen):
        if CreateTransferHeader(PurchaseHeader, TransferHeader) then
            PostTransferHeader(TransferHeader);

        // Mengen auf Bestellkomponentenzeilen zurücksetzen:
        ResetQuantityOnPurchaseComponentLines(PurchaseHeader);
    end;

    local procedure CheckCancelComponentProviding(PurchaseHeader: Record "Purchase Header"; var ErrorText: Text): Boolean
    var
        BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line";
        BETFNComponentProvidingHdr: Record "BET FN Component Providing Hdr";
        TransferHeader: Record "Transfer Header";
        NoComponentLinesErr: Label 'No purchase component lines found';
        OpenCompProvErr: Label 'There are open component providings';
        ConsumedQtyExistErr: Label 'There are already consumed quantities';
        UnregisteredErr: Label 'There is an unregistered component providing: %1', Comment = '%1';
        TransferHeaderExistErr: Label 'There is an unposted transfer header: %1', Comment = '%1';
    begin
        // keine Bestellkomponentenzeilen gefunden:
        BETFNPurchaseComponentLine.Reset();
        BETFNPurchaseComponentLine.SetRange("Document Type", PurchaseHeader."Document Type");
        BETFNPurchaseComponentLine.SetRange("Document No.", PurchaseHeader."No.");
        if BETFNPurchaseComponentLine.IsEmpty() then begin
            ErrorText := NoComponentLinesErr;
            exit(false);
        end;

        // noch offene Bereitstellungen vorhanden:
        BETFNPurchaseComponentLine.SetRange("In Providing Document", true);
        if not BETFNPurchaseComponentLine.IsEmpty() then begin
            ErrorText := OpenCompProvErr;
            exit(false);
        end;

        // bereits verbrauchte Mengen vorhanden:
        BETFNPurchaseComponentLine.SetRange("In Providing Document");
        BETFNPurchaseComponentLine.SetFilter("Consumed Quantity", '<>0');
        if not BETFNPurchaseComponentLine.IsEmpty() then begin
            ErrorText := ConsumedQtyExistErr;
            exit(false);
        end;

        // es gibt noch zugehörige, nicht registrierte KBS-Belege:
        BETFNComponentProvidingHdr.Reset();
        BETFNComponentProvidingHdr.SetRange("Purchase Order No.", PurchaseHeader."No.");
        BETFNComponentProvidingHdr.SetRange("Providing Registered", false);
        if BETFNComponentProvidingHdr.FindFirst() then begin
            ErrorText := StrSubstNo(UnregisteredErr, BETFNComponentProvidingHdr."No.");
            exit(false);
        end;

        // es gibt noch ungebuchte Umlagerungsaufträge:
        BETFNComponentProvidingHdr.Reset();
        BETFNComponentProvidingHdr.SetRange("Purchase Order No.", PurchaseHeader."No.");
        BETFNComponentProvidingHdr.SetRange("Providing Registered", true);
        if BETFNComponentProvidingHdr.FindSet(false) then
            repeat
                TransferHeader.Reset();
                TransferHeader.SetRange("BET FN Source Type", Database::"BET FN Component Providing Hdr");
                TransferHeader.SetRange("BET FN Source No", BETFNComponentProvidingHdr."No.");
                if TransferHeader.FindFirst() then begin
                    ErrorText := StrSubstNo(TransferHeaderExistErr, TransferHeader."No.");
                    exit(false);
                end;
            until BETFNComponentProvidingHdr.Next() = 0;

        exit(true);
    end;

    local procedure CreateTransferHeader(PurchaseHeader: Record "Purchase Header"; var TransferHeader: Record "Transfer Header"): Boolean
    var
        BETFNComponentProvidingHdr: Record "BET FN Component Providing Hdr";
        TransferShipmentHeader: Record "Transfer Shipment Header";
        LineNo: Integer;
    begin
        Clear(TransferHeader);

        BETFNComponentProvidingHdr.Reset();
        BETFNComponentProvidingHdr.SetRange("Purchase Order No.", PurchaseHeader."No.");
        BETFNComponentProvidingHdr.SetRange("Providing Registered", true);
        BETFNComponentProvidingHdr.SetRange("Canceled", false);
        if BETFNComponentProvidingHdr.FindSet(true) then
            repeat
                TransferShipmentHeader.Reset();
                TransferShipmentHeader.SetRange("BET FN Source Type", Database::"BET FN Component Providing Hdr");
                TransferShipmentHeader.SetRange("BET FN Source No", BETFNComponentProvidingHdr."No.");
                if TransferShipmentHeader.FindSet(false) then begin
                    if TransferHeader."No." = '' then begin
                        CreateNewTransferHeader(PurchaseHeader, TransferShipmentHeader, TransferHeader);
                        LineNo := 0;
                    end;
                    repeat
                        InsertTransferLines(TransferShipmentHeader, TransferHeader, LineNo);
                    until TransferShipmentHeader.Next() = 0;
                end;

                // KBS-Beleg als "Storniert" kennzeichnen:
                BETFNComponentProvidingHdr."Canceled" := true;
                BETFNComponentProvidingHdr.Modify();
            until BETFNComponentProvidingHdr.Next() = 0;
        exit(TransferHeader."No." <> '');
    end;

    local procedure PostTransferHeader(TransferHeader: Record "Transfer Header")
    begin
        // UA freigeben:
        if TransferHeader.Status <> TransferHeader.Status::Released then
            Codeunit.Run(Codeunit::"Release Transfer Document", TransferHeader);

        // UA buchen:
        Codeunit.Run(Codeunit::"TransferOrder-Post (Yes/No)", TransferHeader);
    end;

    local procedure CreateNewTransferHeader(PurchaseHeader: Record "Purchase Header"; TransferShipmentHeader: Record "Transfer Shipment Header"; var TransferHeader: Record "Transfer Header")
    var
        BETFNProvidingSetup: Record "BET FN Providing Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        TransferHeader.Init();
        TransferHeader."No." := '';
        TransferHeader.Insert(true);

        TransferHeader.Validate("Transfer-from Code", TransferShipmentHeader."Transfer-to Code");
        TransferHeader.Validate("Transfer-to Code", TransferShipmentHeader."Transfer-from Code");
        TransferHeader.Validate("Shipment Date", WorkDate());

        TransferHeader."BET FN Source Type" := Database::"Purchase Header";
        TransferHeader."BET FN Source Subtype" := PurchaseHeader."Document Type".AsInteger();
        TransferHeader."BET FN Source No" := PurchaseHeader."No.";

        BETFNProvidingSetup.Get();
        if BETFNProvidingSetup."Comp. Transfer GenB.Post. Grp." = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Providing Setup", BETFNProvidingSetup.FieldNo("Comp. Transfer GenB.Post. Grp."));
        TransferHeader.Validate("BET FN General Bus Post Gr", BETFNProvidingSetup."Comp. Transfer GenB.Post. Grp.");

        TransferHeader.Modify();
    end;

    local procedure InsertTransferLines(TransferShipmentHeader: Record "Transfer Shipment Header"; TransferHeader: Record "Transfer Header"; var LineNo: Integer)
    var
        TransferShipmentLine: Record "Transfer Shipment Line";
        TransferLine: Record "Transfer Line";
    //BETFNComponentProvidingLn: Record "BET FN Component Providing Ln";
    begin
        TransferShipmentLine.Reset();
        TransferShipmentLine.SetRange("Document No.", TransferShipmentHeader."No.");
        if TransferShipmentLine.FindSet(false) then
            repeat
                TransferLine.Init();
                TransferLine."Document No." := TransferHeader."No.";
                LineNo += 10000;
                TransferLine."Line No." := LineNo;
                TransferLine.Insert(true);

                TransferLine.Validate("Item No.", TransferShipmentLine."Item No.");
                TransferLine.Validate("Variant Code", TransferShipmentLine."Variant Code");
                TransferLine.Validate("Shipment Date", TransferHeader."Shipment Date");
                TransferLine.Validate("Unit of Measure Code", TransferShipmentLine."Unit of Measure Code");
                TransferLine.Validate(Quantity, TransferShipmentLine.Quantity);
                TransferLine.Validate("Qty. to Ship", TransferShipmentLine.Quantity);

                // Charge von KBS-Zeile holen:
                // TODO-KBS-2.0: Chargen berücksichtigen
                //if BETFNComponentProvidingLn.Get(TransferShipmentLine."BET FN Source No", TransferShipmentLine."BET FN Source Line No") then
                //    if BETFNComponentProvidingLn."Lot No." <> '' then
                //        TransferLine.Validate("BET FN Lot No.", BETFNComponentProvidingLn."Lot No.");

                TransferLine."BET FN Source Type" := Database::"Transfer Shipment Line";
                TransferLine."BET FN Source No" := TransferShipmentLine."Document No.";
                TransferLine."BET FN Source Line No" := TransferShipmentLine."Line No.";

                TransferLine.Modify();
            until TransferShipmentLine.Next() = 0;
    end;

    local procedure ResetQuantityOnPurchaseComponentLines(PurchaseHeader: Record "Purchase Header")
    var
        BETFNPurchaseComponentLine, BETFNPurchaseComponentLine2 : Record "BET FN Purchase Component Line";
    begin
        BETFNPurchaseComponentLine.Reset();
        BETFNPurchaseComponentLine.SetRange("Document Type", PurchaseHeader."Document Type");
        BETFNPurchaseComponentLine.SetRange("Document No.", PurchaseHeader."No.");
        BETFNPurchaseComponentLine.SetFilter("Quantity Provided", '<>0');
        if BETFNPurchaseComponentLine.FindSet(true) then
            repeat
                // zur Sicherheit:
                BETFNPurchaseComponentLine.TestField("Consumed Quantity", 0);
                BETFNPurchaseComponentLine.TestField("In Providing Document", false);

                BETFNPurchaseComponentLine2.Get(BETFNPurchaseComponentLine."Document Type", BETFNPurchaseComponentLine."Document No.", BETFNPurchaseComponentLine."Document Line No.", BETFNPurchaseComponentLine."Line No.");
                BETFNPurchaseComponentLine2.Validate("Quantity Provided not Consumed", 0);
                BETFNPurchaseComponentLine2.Validate("Quantity Provided", 0);
                BETFNPurchaseComponentLine2.Validate("Additional Prov. Qty.", 0);
                BETFNPurchaseComponentLine2.Modify();
            until BETFNPurchaseComponentLine.Next() = 0;
    end;
}
