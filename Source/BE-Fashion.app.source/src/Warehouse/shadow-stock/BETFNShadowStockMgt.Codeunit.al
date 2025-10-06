/// <summary>
/// Modules: [shadow-stock]
/// </summary>
codeunit 5079384 "BET FN Shadow Stock Mgt."
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Identification Card" = r,
                      tabledata "Item" = r,
                      tabledata "Item Journal Line" = r,
                      tabledata "Item Ledger Entry" = r,
                      tabledata "Location" = r,
                      tabledata "Reservation Entry" = r,
                      tabledata "Return Receipt Header" = r,
                      tabledata "Return Receipt Line" = r,
                      tabledata "Sales Line" = r,
                      tabledata "Sales Shipment Header" = r,
                      tabledata "Sales Shipment Line" = r,
                      tabledata "Value Entry" = r;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";

    procedure SalesPostOnAfterPostSalesDoc(var SalesHeader: Record "Sales Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; SalesShptHdrNo: Code[20]; RetRcpHdrNo: Code[20]; SalesInvHdrNo: Code[20]; SalesCrMemoHdrNo: Code[20])
    var
        SalesShipmentHeader: Record "Sales Shipment Header";
    begin
        // Event OnAfterPostSalesDoc COD80
        if (SalesShptHdrNo <> '') and SalesHeader.Ship then begin
            SalesShipmentHeader.Get(SalesShptHdrNo);
            PostPosAdjFromPostedWhseShipment(SalesShipmentHeader);
        end;
    end;

    procedure PostPosAdjFromPostedWhseShipment(SalesShipmentHeader: Record "Sales Shipment Header")
    var
        SalesShipmentLine: Record "Sales Shipment Line";
        ItemJournalLine: Record "Item Journal Line";
        Location: Record Location;
        ItemJnlPostLine: Codeunit "Item Jnl.-Post Line";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        QtyToReduce: Decimal;
        IsHandled: Boolean;
        PosAdjPostLbl: Label 'Pos.Adj. Post', Comment = 'DEU=Zugang buchen.;ENU=Pos.Adj. Post';
        ValueMustNotBeEmptyErr: Label 'The value of the field "%1" of record "%2" must not be empty.', Comment = '%1 = FieldCaption, %2 = RecordId';
        ValueNotTrueErr: Label 'The value of the field "%1" of record "%2" must be true.', Comment = '%1 = FieldCaption, %2 = RecordId';
        ValueMustNotBeEmptyFashionSetupErr: Label 'The value of the field "%1" in "%2" must not be empty.', Comment = '%1 = Fieldcaption, %2 = TableCaption';
    begin
        //Schattenlager, gelieferte Positionen auf Schattenlager zubuchen
        if not SalesShipmentHeader."BET FN Shadow Loc Customer" then
            exit;

        if SalesShipmentHeader."BET FN Shadow Location Code" = '' then
            Error(ValueMustNotBeEmptyErr, SalesShipmentHeader.FieldCaption("BET FN Shadow Location Code"), SalesShipmentHeader.RecordId());
        Location.Get(SalesShipmentHeader."BET FN Shadow Location Code");
        if not Location."BET FN Shadow Location" then
            Error(ValueNotTrueErr, Location.FieldCaption("BET FN Shadow Location"), Location.RecordId());

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Pos.Adj.Shadow Inv.PostingGrp" = '' then
            Error(ValueMustNotBeEmptyFashionSetupErr, BETFNFashionSetup.FieldCaption("Pos.Adj.Shadow Inv.PostingGrp"), BETFNFashionSetup.TableCaption());
        if BETFNFashionSetup."Pos.Adj.Shadow Posting Group" = '' then
            Error(ValueMustNotBeEmptyFashionSetupErr, BETFNFashionSetup.FieldCaption("Pos.Adj.Shadow Posting Group"), BETFNFashionSetup.TableCaption());

        SalesShipmentLine.Reset();
        SalesShipmentLine.SetRange("Document No.", SalesShipmentHeader."No.");
        SalesShipmentLine.SetRange(Type, SalesShipmentLine.Type::Item);
        SalesShipmentLine.SetFilter(Quantity, '>%1', 0);

        if not SalesShipmentLine.FindSet(true) then
            //No error just exit because there could be e.g. only Ressource Lines to post
            //if there is no line at all to post there would be the nothing to post error anyway
            exit;

        BETFNDialogMgt.OpenDialog(SalesShipmentLine.Count(), PosAdjPostLbl);
        repeat
            BETFNDialogMgt.UpdateDialog(10);

            IsHandled := false;
            this.OnPostPosAdjFromPostedWhseShipmentOnBeforeCreateJnlLine(SalesShipmentLine, SalesShipmentHeader, IsHandled);
            if not IsHandled then begin
                QtyToReduce := SalesShipmentLine.Quantity;
                if QtyToReduce > 0 then begin
                    Clear(ItemJournalLine);
                    CreateItemJnlLinePosAdj(SalesShipmentLine,
                                            ItemJournalLine,
                                            '',
                                            QtyToReduce,
                                            SalesShipmentHeader."BET FN Shadow Location Code",
                                            BETFNFashionSetup."Pos.Adj.Shadow Posting Group",
                                            BETFNFashionSetup."Pos.Adj.Shadow Inv.PostingGrp");

                    OnPostPosAdjFromPostedWhseShipmentAfterCreateItemJnlLine(ItemJournalLine, SalesShipmentLine, QtyToReduce, SalesShipmentHeader);
                    Clear(ItemJnlPostLine);
                    ItemJnlPostLine.Run(ItemJournalLine);
                end;
            end;
        until SalesShipmentLine.Next() = 0;

        BETFNDialogMgt.CloseDialog();
    end;

    procedure CreateItemJnlLinePosAdj(SalesShipmentLine: Record "Sales Shipment Line"; var ItemJournalLine: Record "Item Journal Line"; ReasonCode: Code[10]; Quantity: Decimal; Location: Code[10]; GenBusPostingGroup: Code[20]; InvPostingGroup: Code[20])
    var
        Item: Record Item;
        ValueMustNotBeEmptyErr: Label 'The value of the field "%1" of record "%2" must not be empty.', Comment = '%1 = FieldCaption, %2 = RecordId';
    begin
        Clear(ItemJournalLine);
        ItemJournalLine.Reset();

        ItemJournalLine.Init();
        ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::"Positive Adjmt.");
        ItemJournalLine.Validate("Posting Date", WorkDate());
        ItemJournalLine.Validate("Document No.", SalesShipmentLine."Document No.");
        ItemJournalLine.Validate("Item No.", SalesShipmentLine."No.");

        if GenBusPostingGroup <> '' then
            ItemJournalLine.Validate("Gen. Bus. Posting Group", GenBusPostingGroup);

        ItemJournalLine.Validate("Location Code", Location);

        if InvPostingGroup <> '' then
            ItemJournalLine.Validate("Inventory Posting Group", InvPostingGroup);

        ItemJournalLine.Validate("Variant Code", SalesShipmentLine."Variant Code");
        ItemJournalLine.Validate(Quantity, Quantity);
        ItemJournalLine."Reason Code" := ReasonCode;
        ItemJournalLine."Document Line No." := SalesShipmentLine."Line No.";
        ItemJournalLine."BET FN GTIN Code" := SalesShipmentLine."BET FN GTIN Code";

        if ItemJournalLine."Location Code" = '' then
            Error(ValueMustNotBeEmptyErr, ItemJournalLine.FieldCaption("Location Code"), ItemJournalLine.RecordId());

        // Check for Serial and Lot No. Posting
        if Item.Get(ItemJournalLine."Item No.") and (Item."Item Tracking Code" <> '') then begin
            ItemJournalLine."Line No." := 10000;
            CheckAndAddIdentNoPosAdjustment(SalesShipmentLine, ItemJournalLine);
        end;
    end;

    procedure CheckAndAddIdentNoPosAdjustment(SalesShipmentLine: Record "Sales Shipment Line"; var ItemJournalLine: Record "Item Journal Line")
    var
        TempItemLedgerEntry: Record "Item Ledger Entry" temporary;
        BETFNIdentificationCard: Record "BET FN Identification Card";
        ItemTrackingDocManagement: Codeunit "Item Tracking Doc. Management";
        BETFNIdentificationNoMgt: Codeunit "BET FN Identification No Mgt";
        IdentNoQty: Decimal;
    begin
        // Get Serial and Lot No. Entries and create Reservation Lines
        ItemTrackingDocManagement.RetrieveEntriesFromShptRcpt(TempItemLedgerEntry, Database::"Sales Shipment Line", 0, SalesShipmentLine."Document No.", '', 0, SalesShipmentLine."Line No.");
        if TempItemLedgerEntry.FindSet(false) then
            repeat
                if TempItemLedgerEntry."Serial No." <> '' then
                    BETFNIdentificationCard.Get(TempItemLedgerEntry."Serial No.")
                else
                    BETFNIdentificationCard.Get(TempItemLedgerEntry."Lot No.");
                IdentNoQty := TempItemLedgerEntry.Quantity;
                BETFNIdentificationNoMgt.InsertReservationEntry(ItemJournalLine, BETFNIdentificationCard, IdentNoQty);
            until TempItemLedgerEntry.Next() = 0;
    end;

    procedure IsShadowLocation(LocationCode: Code[10]): Boolean
    var
        Location: Record Location;
    begin
        if not Location.Get(LocationCode) then
            exit(false);

        if not Location."BET FN Shadow Location" then
            exit(false);

        exit(true);
    end;

    procedure ShowPosAdjForeingWarehFromPostedWshShip(PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header")
    var
        SalesShipmentLine: Record "Sales Shipment Line";
        TempSalesShipmentHeader: Record "Sales Shipment Header" temporary;
        ValueEntry: Record "Value Entry";
        TempValueEntry: Record "Value Entry" temporary;
    begin
        if not PostedWhseShipmentHeader."BET FN Shadow Loc Customer" then
            exit;

        SalesShipmentLine.Reset();
        SalesShipmentLine.SetCurrentKey("BET FN Posted Whse Shpt No");
        SalesShipmentLine.SetRange("BET FN Posted Whse Shpt No", PostedWhseShipmentHeader."No.");
        SalesShipmentLine.FindSet();
        repeat
            if not TempSalesShipmentHeader.Get(SalesShipmentLine."Document No.") then begin
                TempSalesShipmentHeader.Init();
                TempSalesShipmentHeader."No." := SalesShipmentLine."Document No.";
                TempSalesShipmentHeader.Insert();
            end;
        until SalesShipmentLine.Next() = 0;

        TempSalesShipmentHeader.Reset();
        if TempSalesShipmentHeader.FindSet() then
            repeat
                ValueEntry.Reset();
                ValueEntry.SetCurrentKey("Document No.");
                ValueEntry.SetRange("Document No.", TempSalesShipmentHeader."No.");
                ValueEntry.SetRange("Item Ledger Entry Type", ValueEntry."Item Ledger Entry Type"::"Positive Adjmt.");
                ValueEntry.FindSet();
                repeat
                    TempValueEntry.Init();
                    TempValueEntry.TransferFields(ValueEntry);
                    TempValueEntry.Insert();
                until ValueEntry.Next() = 0;
            until TempSalesShipmentHeader.Next() = 0;

        TempValueEntry.Reset();
        Page.RunModal(0, TempValueEntry);
    end;

    [Obsolete('Not used anymore. Negative adj. for shadow inventory via function PostNegAdjFromReturnOrder', '24.4')]
    procedure PostNegAdjFromPostedReturnReceipt(ReturnReceiptHeader: Record "Return Receipt Header")
    var
        ReturnReceiptLine: Record "Return Receipt Line";
        ItemJournalLine: Record "Item Journal Line";
        Location: Record Location;
        ItemJnlPostLine: Codeunit "Item Jnl.-Post Line";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        QtyToReduce: Decimal;
        NoQuantityInPostedWhseShipmentErr: Label 'No Quantity in posted Whse. Shipment.', Comment = 'DEU=Keine geb. Mengen vorhanden.;ENU=No Quantity in posted Whse. Shipment.';
        NegAdjPostLbl: Label 'Neg.Adj. Post', Comment = 'DEU=Abgang buchen.;ENU=Neg.Adj. Post';
        ValueMustNotBeEmptyErr: Label 'The value of the field "%1" of record "%2" must not be empty.', Comment = '%1 = FieldCaption, %2 = RecordId';
        ValueNotTrueErr: Label 'The value of the field "%1" of record "%2" must be true.', Comment = '%1 = FieldCaption, %2 = RecordId';
        ValueMustNotBeEmptyFashionSetupErr: Label 'The value of the field "%1" in "%2" must not be empty.', Comment = '%1 = Fieldcaption, %2 = TableCaption';
    begin
        //Schattenlager, gelieferte Positionen auf Schattenlager zubuchen
        if not ReturnReceiptHeader."BET FN Shadow Loc Customer" then
            exit;

        // ReturnReceiptHeader_PT.TestField("BET FN Shadow Location Code");
        if ReturnReceiptHeader."BET FN Shadow Location Code" = '' then
            Error(ValueMustNotBeEmptyErr, ReturnReceiptHeader.FieldCaption("BET FN Shadow Location Code"), ReturnReceiptHeader.RecordId());
        Location.Get(ReturnReceiptHeader."BET FN Shadow Location Code");
        if not Location."BET FN Shadow Location" then
            Error(ValueNotTrueErr, Location.FieldCaption("BET FN Shadow Location"), Location.RecordId());
        //Location_LT.TestField("No Check Unit Cost necessary",true);   //Damit EP  = 0 validiert werden kann!

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Neg.Adj.Shadow Inv.PostingGrp" = '' then
            Error(ValueMustNotBeEmptyFashionSetupErr, BETFNFashionSetup.FieldCaption("Neg.Adj.Shadow Inv.PostingGrp"), BETFNFashionSetup.TableCaption());
        if BETFNFashionSetup."Neg.Adj.Shadow Posting Group" = '' then
            Error(ValueMustNotBeEmptyFashionSetupErr, BETFNFashionSetup.FieldCaption("Neg.Adj.Shadow Posting Group"), BETFNFashionSetup.TableCaption());

        ReturnReceiptLine.Reset();
        ReturnReceiptLine.SetRange("Document No.", ReturnReceiptHeader."No.");
        ReturnReceiptLine.SetRange(Type, ReturnReceiptLine.Type::Item);
        ReturnReceiptLine.SetFilter(Quantity, '>%1', 0);

        if not ReturnReceiptLine.FindSet(true) then
            Error(NoQuantityInPostedWhseShipmentErr);

        BETFNDialogMgt.OpenDialog(ReturnReceiptLine.Count(), NegAdjPostLbl);
        repeat
            BETFNDialogMgt.UpdateDialog(10);
            QtyToReduce := ReturnReceiptLine.Quantity;

            //Abgang der Fehlmengen buchen
            if QtyToReduce > 0 then begin
                Clear(ItemJournalLine);
#pragma warning disable AL0432
                CreateItemJnlLineNegAdj(ReturnReceiptLine,
                                        ItemJournalLine,
                                        '',
                                        QtyToReduce,
                                        ReturnReceiptHeader."BET FN Shadow Location Code",
                                        BETFNFashionSetup."Neg.Adj.Shadow Posting Group",
                                        BETFNFashionSetup."Neg.Adj.Shadow Inv.PostingGrp");
#pragma warning restore AL0432
#pragma warning disable AL0432
                OnPostNegAdjFromPostedReturnReceiptAfterCreateItemJnlLine(ItemJournalLine, ReturnReceiptLine, QtyToReduce, ReturnReceiptHeader);
#pragma warning restore AL0432
                Clear(ItemJnlPostLine);
                ItemJnlPostLine.Run(ItemJournalLine);
            end;
        until ReturnReceiptLine.Next() = 0;

        BETFNDialogMgt.CloseDialog();
    end;

    procedure PostNegAdjFromReturnOrder(var SalesHeader: Record "Sales Header"; var TempSalesLineGlobal: Record "Sales Line" temporary)
    var
        ItemJournalLine: Record "Item Journal Line";
        Location: Record Location;
        TempSalesLineBuffer: Record "Sales Line" temporary;
        ItemJnlPostLine: Codeunit "Item Jnl.-Post Line";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        QtyToReduce: Decimal;
        IsHandled: Boolean;
        NegAdjPostLbl: Label 'Neg.Adj. Post', Comment = 'DEU=Abgang buchen.;ENU=Neg.Adj. Post';
        ValueMustNotBeEmptyErr: Label 'The value of the field "%1" of record "%2" must not be empty.', Comment = '%1 = FieldCaption, %2 = RecordId';
        ValueNotTrueErr: Label 'The value of the field "%1" of record "%2" must be true.', Comment = '%1 = FieldCaption, %2 = RecordId';
        ValueMustNotBeEmptyFashionSetupErr: Label 'The value of the field "%1" in "%2" must not be empty.', Comment = '%1 = Fieldcaption, %2 = TableCaption';
    begin
        //Schattenlager, gelieferte Positionen auf Schattenlager zubuchen
        if not SalesHeader."BET FN Shadow Loc Customer" then
            exit;
        if SalesHeader."Document Type" <> SalesHeader."Document Type"::"Return Order" then
            exit;
        TempSalesLineBuffer.Copy(TempSalesLineGlobal, true);

        if SalesHeader."BET FN Shadow Location Code" = '' then
            Error(ValueMustNotBeEmptyErr, SalesHeader.FieldCaption("BET FN Shadow Location Code"), SalesHeader.RecordId());
        Location.Get(SalesHeader."BET FN Shadow Location Code");
        if not Location."BET FN Shadow Location" then
            Error(ValueNotTrueErr, Location.FieldCaption("BET FN Shadow Location"), Location.RecordId());

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Neg.Adj.Shadow Inv.PostingGrp" = '' then
            Error(ValueMustNotBeEmptyFashionSetupErr, BETFNFashionSetup.FieldCaption("Neg.Adj.Shadow Inv.PostingGrp"), BETFNFashionSetup.TableCaption());
        if BETFNFashionSetup."Neg.Adj.Shadow Posting Group" = '' then
            Error(ValueMustNotBeEmptyFashionSetupErr, BETFNFashionSetup.FieldCaption("Neg.Adj.Shadow Posting Group"), BETFNFashionSetup.TableCaption());

        TempSalesLineBuffer.Reset();
        TempSalesLineBuffer.SetRange(Type, TempSalesLineBuffer.Type::Item);
        TempSalesLineBuffer.SetFilter("Return Qty. to Receive", '>%1', 0);
        if TempSalesLineBuffer.IsEmpty() then
            //No error just exit because there could be e.g. only Ressource Lines to post
            //if there is no line at all to post there would be the nothing to post error anyway
            exit;

        if TempSalesLineBuffer.FindSet(false) then begin
            BETFNDialogMgt.OpenDialog(TempSalesLineBuffer.Count(), NegAdjPostLbl);
            repeat
                BETFNDialogMgt.UpdateDialog(10);

                IsHandled := false;
                this.OnPostNegAdjFromReturnOrderOnBeforeCreateJnlLine(TempSalesLineGlobal, SalesHeader, IsHandled);
                if not IsHandled then begin
                    QtyToReduce := TempSalesLineBuffer."Return Qty. to Receive";

                    if QtyToReduce > 0 then begin
                        Clear(ItemJournalLine);
                        CreateItemJnlLineNegAdj(TempSalesLineBuffer,
                                                ItemJournalLine,
                                                '',
                                                QtyToReduce,
                                                SalesHeader."BET FN Shadow Location Code",
                                                BETFNFashionSetup."Neg.Adj.Shadow Posting Group",
                                                BETFNFashionSetup."Neg.Adj.Shadow Inv.PostingGrp");

                        OnPostNegAdjFromSalesLineAfterCreateItemJnlLine(ItemJournalLine, TempSalesLineBuffer, QtyToReduce, SalesHeader);

                        Clear(ItemJnlPostLine);
                        ItemJnlPostLine.Run(ItemJournalLine);
                    end;
                end;
            until TempSalesLineBuffer.Next() = 0;
            BETFNDialogMgt.CloseDialog();
        end;
    end;

    [Obsolete('Not used anymore. Negative adj. for shadow inventory via function PostNegAdjFromReturnOrder with other parameters for function CreateItemJnlLineNegAdj', '24.4')]
    procedure CreateItemJnlLineNegAdj(ReturnReceiptLine: Record "Return Receipt Line"; var ItemJournalLine: Record "Item Journal Line"; ReasonCode: Code[10]; Quantity: Decimal; Location: Code[10]; GenBusPostingGroup: Code[20]; InvPostingGroup: Code[20])
    var
        ValueMustNotBeEmptyErr: Label 'The value of the field "%1" of record "%2" must not be empty.', Comment = '%1 = FieldCaption, %2 = RecordId';
    begin
        Clear(ItemJournalLine);
        ItemJournalLine.Reset();

        ItemJournalLine.Init();
        ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::"Negative Adjmt.");
        ItemJournalLine.Validate("Posting Date", WorkDate());
        ItemJournalLine.Validate("Document No.", ReturnReceiptLine."Document No.");
        ItemJournalLine.Validate("Item No.", ReturnReceiptLine."No.");

        if GenBusPostingGroup <> '' then
            ItemJournalLine.Validate("Gen. Bus. Posting Group", GenBusPostingGroup);

        ItemJournalLine.Validate("Location Code", Location);

        if InvPostingGroup <> '' then
            ItemJournalLine.Validate("Inventory Posting Group", InvPostingGroup);

        ItemJournalLine.Validate("Variant Code", ReturnReceiptLine."Variant Code");
        ItemJournalLine.Validate(Quantity, Quantity);
        ItemJournalLine."Reason Code" := ReasonCode;
        ItemJournalLine."Document Line No." := ReturnReceiptLine."Line No.";
        ItemJournalLine."BET FN EAN Code" := ReturnReceiptLine."BET FN EAN Code";

        if ItemJournalLine."Location Code" = '' then
            Error(ValueMustNotBeEmptyErr, ItemJournalLine.FieldCaption("Location Code"), ItemJournalLine.RecordId());
    end;

    procedure CreateItemJnlLineNegAdj(SalesLine: Record "Sales Line"; var ItemJournalLine: Record "Item Journal Line"; ReasonCode: Code[10]; Quantity: Decimal; Location: Code[10]; GenBusPostingGroup: Code[20]; InvPostingGroup: Code[20])
    var
        Item: Record Item;
        LocationCodeMustNotBeEmptyErr: Label 'The value of the field "%1" of record "%2" must not be empty.', Comment = '%1 = FieldCaption, %2 = RecordId';
    begin
        Clear(ItemJournalLine);
        ItemJournalLine.Reset();

        ItemJournalLine.Init();
        ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::"Negative Adjmt.");
        ItemJournalLine.Validate("Posting Date", WorkDate());
        ItemJournalLine.Validate("Document No.", SalesLine."Document No.");
        ItemJournalLine.Validate("Item No.", SalesLine."No.");

        if GenBusPostingGroup <> '' then
            ItemJournalLine.Validate("Gen. Bus. Posting Group", GenBusPostingGroup);

        ItemJournalLine.Validate("Location Code", Location);

        if InvPostingGroup <> '' then
            ItemJournalLine.Validate("Inventory Posting Group", InvPostingGroup);

        ItemJournalLine.Validate("Variant Code", SalesLine."Variant Code");
        ItemJournalLine.Validate(Quantity, Quantity);
        ItemJournalLine."Reason Code" := ReasonCode;
        ItemJournalLine."Document Line No." := SalesLine."Line No.";
        ItemJournalLine."BET FN GTIN Code" := SalesLine."BET FN GTIN Code";

        if ItemJournalLine."Location Code" = '' then
            Error(LocationCodeMustNotBeEmptyErr, ItemJournalLine.FieldCaption("Location Code"), ItemJournalLine.RecordId());

        // Check for Serial and Lot No. Posting
        if Item.Get(ItemJournalLine."Item No.") and (Item."Item Tracking Code" <> '') then begin
            ItemJournalLine."Line No." := 10000;
            CheckAndAddIdentNoNegAdjustment(SalesLine, ItemJournalLine);
        end;
    end;

    procedure CheckAndAddIdentNoNegAdjustment(SalesLine: Record "Sales Line"; var ItemJournalLine: Record "Item Journal Line")
    var
        ReservationEntry: Record "Reservation Entry";
        BETFNIdentificationCard: Record "BET FN Identification Card";
        BETFNIdentificationNoMgt: Codeunit "BET FN Identification No Mgt";
        SalesLineReserve: Codeunit "Sales Line-Reserve";
        IdentNoQty: Decimal;
    begin
        if SalesLineReserve.FindReservEntry(SalesLine, ReservationEntry) then begin
            ReservationEntry.FindSet(true);
            repeat
                if ReservationEntry."Serial No." <> '' then
                    BETFNIdentificationCard.Get(ReservationEntry."Serial No.")
                else
                    BETFNIdentificationCard.Get(ReservationEntry."Lot No.");
                IdentNoQty := ReservationEntry.Quantity;
                BETFNIdentificationNoMgt.InsertReservationEntry(ItemJournalLine, BETFNIdentificationCard, IdentNoQty);
            until ReservationEntry.Next() = 0;
        end;
    end;

    procedure ShowNegAdjFromPostedReturnReceipt(ReturnReceiptHeader: Record "Return Receipt Header")
    var
        ReturnReceiptLine: Record "Return Receipt Line";
        TempReturnReceiptHeader: Record "Return Receipt Header" temporary;
        ValueEntry: Record "Value Entry";
        TempValueEntry: Record "Value Entry" temporary;
    begin
        if not ReturnReceiptHeader."BET FN Shadow Loc Customer" then
            exit;

        ReturnReceiptLine.Reset();
        ReturnReceiptLine.SetRange("Document No.", ReturnReceiptHeader."No.");
        ReturnReceiptLine.FindSet();
        repeat
            if not TempReturnReceiptHeader.Get(ReturnReceiptLine."Document No.") then begin
                TempReturnReceiptHeader.Init();
                TempReturnReceiptHeader."No." := ReturnReceiptLine."Document No.";
                TempReturnReceiptHeader.Insert();
            end;
        until ReturnReceiptLine.Next() = 0;

        TempReturnReceiptHeader.Reset();
        if TempReturnReceiptHeader.FindSet() then
            repeat
                ValueEntry.Reset();
                ValueEntry.SetCurrentKey("Document No.");
                ValueEntry.SetRange("Document No.", TempReturnReceiptHeader."No.");
                ValueEntry.SetRange("Item Ledger Entry Type", ValueEntry."Item Ledger Entry Type"::"Negative Adjmt.");
                ValueEntry.FindSet();
                repeat
                    TempValueEntry.Init();
                    TempValueEntry.TransferFields(ValueEntry);
                    TempValueEntry.Insert();
                until ValueEntry.Next() = 0;
            until TempReturnReceiptHeader.Next() = 0;

        TempValueEntry.Reset();
        Page.RunModal(0, TempValueEntry);
    end;

    #region Events
    [IntegrationEvent(false, false)]
    [Obsolete('Not used anymore. Negative adj. for shadow inventory via new event OnPostNegAdjFromSalesLineAfterCreateItemJnlLine', '24.4')]
    local procedure OnPostNegAdjFromPostedReturnReceiptAfterCreateItemJnlLine(var ItemJournalLine: Record "Item Journal Line"; var ReturnReceiptLine: Record "Return Receipt Line"; QtyToReduce: Decimal; ReturnReceiptHeader: Record "Return Receipt Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPostPosAdjFromPostedWhseShipmentAfterCreateItemJnlLine(var ItemJournalLine: Record "Item Journal Line"; var SalesShipmentLine: Record "Sales Shipment Line"; QtyToReduce: Decimal; SalesShipmentHeader: Record "Sales Shipment Header")
    begin
    end;
    #endregion

    [IntegrationEvent(false, false)]
    local procedure OnPostNegAdjFromSalesLineAfterCreateItemJnlLine(var ItemJournalLine: Record "Item Journal Line"; var SalesLine: Record "Sales Line"; QtyToReduce: Decimal; SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnPostPosAdjFromPostedWhseShipmentOnBeforeCreateJnlLine(var SalesShipmentLine: Record "Sales Shipment Line"; SalesShipmentHeader: Record "Sales Shipment Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnPostNegAdjFromReturnOrderOnBeforeCreateJnlLine(var SalesLine: Record "Sales Line"; var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    begin
    end;
}