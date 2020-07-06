codeunit 5079417 "Warehouse Journal Line Buffer"
{
    // Single Instance Lagerplatzbuchung
    // 
    // beterna SKe 06.06.2019 - erstellt.

    SingleInstance = true;

    trigger OnRun()
    begin
    end;

    var
        WhseJournalLine_GTT: Record "Warehouse Journal Line" temporary;
        TempWhseJnlLine_GT: Record "Warehouse Journal Line" temporary;
        FashionSetup_GT: Record "Fashion Setup";
        BEWarehouseSetup_GT: Record "BE.Warehouse Setup";
        ItemUnitOfMeasure_GT: Record "Item Unit of Measure";
        GotFashionSetup_G: Boolean;
        GotBEWarehouseSetup_G: Boolean;
        ItemEntryRelationCreated_G: Boolean;

    [Scope('OnPrem')]
    procedure FashionWhsePostingForWhseShipment_FN(var PostedWhseShptLine: Record "Posted Whse. Shipment Line"; var TempHandlingSpecification: Record "Tracking Specification"; var IsPosted: Boolean)
    var
        Location_LT: Record Location;
        TempWhseJnlLine_LTT: Record "Warehouse Journal Line" temporary;
        TempWhseJnlLine2_LTT: Record "Warehouse Journal Line" temporary;
        WMSMgt_LC: Codeunit "WMS Management";
        ItemTrackingMgt_LC: Codeunit "Item Tracking Management";
        NextLineNo_L: Integer;
    begin
        // beterna SKe 06.06.2019
        // Nachgelagerte Whse Buchung: Buffer füllen für WA-Buchung. Aufruf erfolgt in Sales-Post
        // Analog "Whse.-Post Shipment" PostWhseJnlLine()
        GetBEWarehouseSetupSetup();
        if not BEWarehouseSetup_GT."Fashion Whse. Entry Posting" then begin
            IsPosted := false;
            exit;
        end;

        IsPosted := true;

        Location_LT.Get(PostedWhseShptLine."Location Code");
        if Location_LT."Bin Mandatory" then begin
            CreateWhseJnlLineForWhseShipment_FN(TempWhseJnlLine_LTT, PostedWhseShptLine);
            WMSMgt_LC.CheckWhseJnlLine(TempWhseJnlLine_LTT, 0, 0, false);

            ItemTrackingMgt_LC.SplitWhseJnlLine(TempWhseJnlLine_LTT, TempWhseJnlLine2_LTT, TempHandlingSpecification, false);
            if TempWhseJnlLine2_LTT.Find('-') then
                WhseJournalLine_GTT.Reset();
            if WhseJournalLine_GTT.FindLast() then
                NextLineNo_L := WhseJournalLine_GTT."Line No." + 10000
            else
                NextLineNo_L := 10000;
            repeat
                WhseJournalLine_GTT := TempWhseJnlLine2_LTT;
                WhseJournalLine_GTT."Line No." := NextLineNo_L;
                NextLineNo_L := NextLineNo_L + 10000;
                WhseJournalLine_GTT.Insert();
            until TempWhseJnlLine2_LTT.Next() = 0;
        end;
    end;

    local procedure CreateWhseJnlLineForWhseShipment_FN(var WhseJnlLine: Record "Warehouse Journal Line"; PostedWhseShptLine: Record "Posted Whse. Shipment Line")
    var
        SourceCodeSetup: Record "Source Code Setup";
        WhsePostShipmentFN_LC: Codeunit "Whse.-Post Shipment FN";
    begin
        // beterna SKe 13.06.2019
        // Analog" Whse.-Post Shipment" CreateWhseJnlLine()
        with PostedWhseShptLine do begin
            WhseJnlLine.Init();
            WhseJnlLine."Entry Type" := WhseJnlLine."Entry Type"::"Negative Adjmt.";
            WhseJnlLine."Location Code" := "Location Code";
            WhseJnlLine."From Zone Code" := "Zone Code";
            WhseJnlLine."From Bin Code" := "Bin Code";
            WhseJnlLine."Item No." := "Item No.";
            WhseJnlLine.Description := Description;
            WhseJnlLine."Qty. (Absolute)" := Quantity;
            WhseJnlLine."Qty. (Absolute, Base)" := "Qty. (Base)";
            WhseJnlLine."User ID" := UserId();
            WhseJnlLine."Variant Code" := "Variant Code";
            WhseJnlLine."Unit of Measure Code" := "Unit of Measure Code";
            WhseJnlLine."Qty. per Unit of Measure" := "Qty. per Unit of Measure";
            WhseJnlLine.SetSource("Source Type", "Source Subtype", "Source No.", "Source Line No.", 0);
            WhseJnlLine."Source Document" := "Source Document";
            WhseJnlLine.SetWhseDoc(WhseJnlLine."Whse. Document Type"::Shipment, "No.", "Line No.");
            GetItemUnitOfMeasure_FN("Item No.", "Unit of Measure Code");
            WhseJnlLine.Cubage := WhseJnlLine."Qty. (Absolute)" * ItemUnitOfMeasure_GT.Cubage;
            WhseJnlLine.Weight := WhseJnlLine."Qty. (Absolute)" * ItemUnitOfMeasure_GT.Weight;
            WhseJnlLine."Reference No." := PostedWhseShptLine."Posted Source No.";
            WhseJnlLine."Registering Date" := PostedWhseShptLine."Posting Date";
            //WhseJnlLine."Registering No. Series" := WhseShptHeader."Shipping No. Series";
            SourceCodeSetup.Get();
            case "Source Document" of
                "Source Document"::"Purchase Order":
                    begin
                        WhseJnlLine."Source Code" := SourceCodeSetup.Purchases;
                        WhseJnlLine."Reference Document" := WhseJnlLine."Reference Document"::"Posted Rcpt.";
                    end;
                "Source Document"::"Sales Order":
                    begin
                        WhseJnlLine."Source Code" := SourceCodeSetup.Sales;
                        WhseJnlLine."Reference Document" := WhseJnlLine."Reference Document"::"Posted Shipment";
                    end;
                "Source Document"::"Service Order":
                    begin
                        WhseJnlLine."Source Code" := SourceCodeSetup."Service Management";
                        WhseJnlLine."Reference Document" := WhseJnlLine."Reference Document"::"Posted Shipment";
                    end;
                "Source Document"::"Purchase Return Order":
                    begin
                        WhseJnlLine."Source Code" := SourceCodeSetup.Purchases;
                        WhseJnlLine."Reference Document" := WhseJnlLine."Reference Document"::"Posted Rtrn. Shipment";
                    end;
                "Source Document"::"Sales Return Order":
                    begin
                        WhseJnlLine."Source Code" := SourceCodeSetup.Sales;
                        WhseJnlLine."Reference Document" := WhseJnlLine."Reference Document"::"Posted Rtrn. Rcpt.";
                    end;
                "Source Document"::"Outbound Transfer":
                    begin
                        WhseJnlLine."Source Code" := SourceCodeSetup.Transfer;
                        WhseJnlLine."Reference Document" := WhseJnlLine."Reference Document"::"Posted T. Shipment";
                    end;
            end;
        end;

        // analog COD5763 CreateWhseJnlLine():
        WhsePostShipmentFN_LC.FillFNFieldsOnWarehouseJournalLine(WhseJnlLine, PostedWhseShptLine);
    end;

    local procedure GetItemUnitOfMeasure_FN(ItemNo: Code[20]; UOMCode: Code[10])
    begin
        if (ItemUnitOfMeasure_GT."Item No." <> ItemNo) or
           (ItemUnitOfMeasure_GT.Code <> UOMCode)
        then
            if not ItemUnitOfMeasure_GT.Get(ItemNo, UOMCode) then
                ItemUnitOfMeasure_GT.Init();
    end;

    [Scope('OnPrem')]
    procedure FashionWhsePostingForWhseReceive_FN(var PostedWhseReceiptHeader_PT: Record "Posted Whse. Receipt Header"; var PostedWhseReceiptLine_PT: Record "Posted Whse. Receipt Line"; var WhseReceiptLine_PT: Record "Warehouse Receipt Line"; var TempTrackingSpecification_PTT: Record "Tracking Specification" temporary; var IsHandled_P: Boolean)
    var
        Location_LT: Record Location;
        TempWhseJnlLine2_LTT: Record "Warehouse Journal Line";
        ItemTrackingMgt_LC: Codeunit "Item Tracking Management";
        NextLineNo_L: Integer;
    begin
        // beterna SKe 14.06.2019
        // Nachgelagerte Whse Buchung: Buffer füllen für WA-Buchung. Aufruf erfolgt in Purch-Post
        // Analog "Whse.-Post Receipt" PostWhseJnlLine()
        GetBEWarehouseSetupSetup();
        if not BEWarehouseSetup_GT."Fashion Whse. Entry Posting" then begin
            IsHandled_P := false;
            exit;
        end;

        IsHandled_P := true;

        with PostedWhseReceiptLine_PT do begin
            Location_LT.Get("Location Code");
            InsertWhseItemEntryRelation_FN(PostedWhseReceiptHeader_PT, PostedWhseReceiptLine_PT, TempTrackingSpecification_PTT);

            if Location_LT."Bin Mandatory" then begin
                InsertTempWhseJnlLine_FN(PostedWhseReceiptLine_PT);

                TempWhseJnlLine_GT.Get('', '', "Location Code", "Line No.");
                TempWhseJnlLine_GT."Line No." := 0;
                TempWhseJnlLine_GT."Reference No." := PostedWhseReceiptLine_PT."Posted Source No."; // ToDo
                TempWhseJnlLine_GT."Registering Date" := PostedWhseReceiptLine_PT."Posting Date";
                TempWhseJnlLine_GT."Whse. Document Type" := TempWhseJnlLine_GT."Whse. Document Type"::Receipt;
                TempWhseJnlLine_GT."Whse. Document No." := "No.";
                TempWhseJnlLine_GT."Whse. Document Line No." := "Line No.";
                TempWhseJnlLine_GT."Registering No. Series" := PostedWhseReceiptHeader_PT."No. Series";

                ItemTrackingMgt_LC.SplitWhseJnlLine(TempWhseJnlLine_GT, TempWhseJnlLine2_LTT, TempTrackingSpecification_PTT, false);
                if TempWhseJnlLine2_LTT.Find('-') then
                    WhseJournalLine_GTT.Reset();
                if WhseJournalLine_GTT.FindLast() then
                    NextLineNo_L := WhseJournalLine_GTT."Line No." + 10000
                else
                    NextLineNo_L := 10000;
                repeat
                    WhseJournalLine_GTT := TempWhseJnlLine2_LTT;
                    WhseJournalLine_GTT."Line No." := NextLineNo_L;
                    NextLineNo_L := NextLineNo_L + 10000;
                    WhseJournalLine_GTT.Insert();
                until TempWhseJnlLine2_LTT.Next() = 0;
            end;
        end;

        TempWhseJnlLine_GT.Reset();
        TempWhseJnlLine_GT.DeleteAll();
    end;

    local procedure InsertWhseItemEntryRelation_FN(var PostedWhseRcptHeader_PT: Record "Posted Whse. Receipt Header"; var PostedWhseRcptLine_PT: Record "Posted Whse. Receipt Line"; var TempWhseSplitSpecification_PT: Record "Tracking Specification" temporary)
    var
        WhseItemEntryRelation_LT: Record "Whse. Item Entry Relation";
        TempWhseItemEntryRelation_LT: Record "Whse. Item Entry Relation" temporary;
    begin
        // beterna SKe 14.06.2019
        // Analog "Whse.-Post Receipt" InsertWhseItemEntryRelation()
        // ToDo: in originalfkt. prüfen, wann ItemEntryRelationCreated true ist
        if ItemEntryRelationCreated_G then begin
            if TempWhseItemEntryRelation_LT.Find('-') then begin
                repeat
                    WhseItemEntryRelation_LT := TempWhseItemEntryRelation_LT;
                    WhseItemEntryRelation_LT.SetSource(
                      Database::"Posted Whse. Receipt Line", 0, PostedWhseRcptHeader_PT."No.", PostedWhseRcptLine_PT."Line No.");
                    WhseItemEntryRelation_LT.Insert();
                until TempWhseItemEntryRelation_LT.Next() = 0;
                ItemEntryRelationCreated_G := false;
            end;
            exit;
        end;
        TempWhseSplitSpecification_PT.Reset();
        if TempWhseSplitSpecification_PT.Find('-') then
            repeat
                WhseItemEntryRelation_LT.InitFromTrackingSpec(TempWhseSplitSpecification_PT);
                WhseItemEntryRelation_LT.SetSource(
                  Database::"Posted Whse. Receipt Line", 0, PostedWhseRcptHeader_PT."No.", PostedWhseRcptLine_PT."Line No.");
                WhseItemEntryRelation_LT.Insert();
            until TempWhseSplitSpecification_PT.Next() = 0;
    end;

    local procedure InsertTempWhseJnlLine_FN(PostedWhseRcptLine_PT: Record "Posted Whse. Receipt Line")
    var
        WhsePostReceiptFN_LC: Codeunit "Whse.-Post Receipt FN";
        SourceCodeSetup_LT: Record "Source Code Setup";
        Location: Record Location;
        ItemTrackingMgt_LC: Codeunit "Item Tracking Management";
        WMSMgt_LC: Codeunit "WMS Management";
        SNRequired: Boolean;
        LNRequired: Boolean;
    begin
        // beterna SKe 14.06.2019
        // Analog "Whse.-Post Receipt" InsertTempWhseJnlLine()
        with PostedWhseRcptLine_PT do begin
            TempWhseJnlLine_GT.Init();
            TempWhseJnlLine_GT."Entry Type" := TempWhseJnlLine_GT."Entry Type"::"Positive Adjmt.";
            TempWhseJnlLine_GT."Line No." := "Line No.";
            TempWhseJnlLine_GT."Location Code" := "Location Code";
            TempWhseJnlLine_GT."To Zone Code" := "Zone Code";
            TempWhseJnlLine_GT."To Bin Code" := "Bin Code";
            TempWhseJnlLine_GT."Item No." := "Item No.";
            TempWhseJnlLine_GT.Description := Description;
            Location.Get("Location Code");
            if Location."Directed Put-away and Pick" then begin
                TempWhseJnlLine_GT."Qty. (Absolute)" := Quantity;
                TempWhseJnlLine_GT."Unit of Measure Code" := "Unit of Measure Code";
                TempWhseJnlLine_GT."Qty. per Unit of Measure" := "Qty. per Unit of Measure";
                GetItemUnitOfMeasure_FN("Item No.", "Unit of Measure Code");
                TempWhseJnlLine_GT.Cubage := Abs(TempWhseJnlLine_GT."Qty. (Absolute)") * ItemUnitOfMeasure_GT.Cubage;
                TempWhseJnlLine_GT.Weight := Abs(TempWhseJnlLine_GT."Qty. (Absolute)") * ItemUnitOfMeasure_GT.Weight;
            end else begin
                TempWhseJnlLine_GT."Qty. (Absolute)" := "Qty. (Base)";
                TempWhseJnlLine_GT."Unit of Measure Code" := WMSMgt_LC.GetBaseUOM("Item No.");
                TempWhseJnlLine_GT."Qty. per Unit of Measure" := 1;
            end;

            TempWhseJnlLine_GT."Qty. (Absolute, Base)" := "Qty. (Base)";
            TempWhseJnlLine_GT."User ID" := UserId();
            TempWhseJnlLine_GT."Variant Code" := "Variant Code";
            TempWhseJnlLine_GT.SetSource("Source Type", "Source Subtype", "Source No.", "Source Line No.", 0);
            TempWhseJnlLine_GT."Source Document" := "Source Document";
            SourceCodeSetup_LT.Get();
            case "Source Document" of
                "Source Document"::"Purchase Order":
                    begin
                        TempWhseJnlLine_GT."Source Code" := SourceCodeSetup_LT.Purchases;
                        TempWhseJnlLine_GT."Reference Document" :=
                          TempWhseJnlLine_GT."Reference Document"::"Posted Rcpt.";
                    end;
                "Source Document"::"Sales Order":
                    begin
                        TempWhseJnlLine_GT."Source Code" := SourceCodeSetup_LT.Sales;
                        TempWhseJnlLine_GT."Reference Document" :=
                          TempWhseJnlLine_GT."Reference Document"::"Posted Shipment";
                    end;
                "Source Document"::"Purchase Return Order":
                    begin
                        TempWhseJnlLine_GT."Source Code" := SourceCodeSetup_LT.Purchases;
                        TempWhseJnlLine_GT."Reference Document" :=
                          TempWhseJnlLine_GT."Reference Document"::"Posted Rtrn. Shipment";
                    end;
                "Source Document"::"Sales Return Order":
                    begin
                        TempWhseJnlLine_GT."Source Code" := SourceCodeSetup_LT.Sales;
                        TempWhseJnlLine_GT."Reference Document" :=
                          TempWhseJnlLine_GT."Reference Document"::"Posted Rtrn. Rcpt.";
                    end;
                "Source Document"::"Inbound Transfer":
                    begin
                        TempWhseJnlLine_GT."Source Code" := SourceCodeSetup_LT.Transfer;
                        TempWhseJnlLine_GT."Reference Document" :=
                          TempWhseJnlLine_GT."Reference Document"::"Posted T. Receipt";
                    end;
            end;

            // analog COD5760 CreateWhseJnlLine
            WhsePostReceiptFN_LC.FillFNFieldsOnWarehouseJournalLine(TempWhseJnlLine_GT, PostedWhseRcptLine_PT);

            ItemTrackingMgt_LC.CheckWhseItemTrkgSetup("Item No.", SNRequired, LNRequired, false);
            if SNRequired then
                TestField("Qty. per Unit of Measure", 1);

            WMSMgt_LC.CheckWhseJnlLine(TempWhseJnlLine_GT, 0, 0, false);
            TempWhseJnlLine_GT.Insert();
        end;
    end;

    [Scope('OnPrem')]
    procedure FashionWhsePosting_FN(var TempWhseJnlLine_PTT: Record "Warehouse Journal Line" temporary; var TempWhseTrackingSpecification: Record "Tracking Specification" temporary; var IsHandled: Boolean)
    var
        NextLineNo_L: Integer;
    begin
        // beterna SKe 06.06.2019
        // Nachgelagerte Whse Buchung COD80
        GetBEWarehouseSetupSetup();
        if not BEWarehouseSetup_GT."Fashion Whse. Entry Posting" then begin
            IsHandled := false;
            exit;
        end;

        IsHandled := true;

        WhseJournalLine_GTT.Reset();
        if WhseJournalLine_GTT.FindLast() then
            NextLineNo_L := WhseJournalLine_GTT."Line No." + 10000
        else
            NextLineNo_L := 10000;

        WhseJournalLine_GTT := TempWhseJnlLine_PTT;
        WhseJournalLine_GTT."Line No." := NextLineNo_L;
        WhseJournalLine_GTT.Insert();
    end;

    [Scope('OnPrem')]
    procedure GetWhseJnlLinesFromBuffer_FN(var WarehouseJournalLine_PTT: Record "Warehouse Journal Line" temporary)
    begin
        // beterna SKe 06.06.2019
        // Globalen Buffer zurückgeben        
        if not BEWarehouseSetup_GT."Fashion Whse. Entry Posting" then
            exit;

        WhseJournalLine_GTT.Reset();
        if WhseJournalLine_GTT.FindSet() then
            repeat
                WarehouseJournalLine_PTT := WhseJournalLine_GTT;
                WarehouseJournalLine_PTT.Insert();
            until WhseJournalLine_GTT.Next() = 0;
    end;

    local procedure GetFashionSetup()
    begin
        // beterna SKe 06.06.2019
        // Fashion Setup
        if not GotFashionSetup_G then begin
            FashionSetup_GT.Get();
            GotFashionSetup_G := true;
        end;
    end;

    local procedure GetBEWarehouseSetupSetup()
    begin
        // beterna SKe 06.06.2019
        // BE.Warehouse Setup
        if not GotBEWarehouseSetup_G then begin
            BEWarehouseSetup_GT.Get();
            GotBEWarehouseSetup_G := true;
        end;
    end;

    [Scope('OnPrem')]
    procedure ClearBuffer()
    begin
        // beterna SKe 07.06.2019
        // Clear global buffer
        if not BEWarehouseSetup_GT."Fashion Whse. Entry Posting" then
            exit;

        WhseJournalLine_GTT.Reset();
        WhseJournalLine_GTT.DeleteAll();

        TempWhseJnlLine_GT.Reset();
        TempWhseJnlLine_GT.DeleteAll();

        Clear(FashionSetup_GT);
        Clear(BEWarehouseSetup_GT);
        Clear(ItemUnitOfMeasure_GT);
        Clear(GotFashionSetup_G);
        Clear(GotBEWarehouseSetup_G);
        Clear(ItemEntryRelationCreated_G);
    end;
}

