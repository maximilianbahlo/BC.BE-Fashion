/// <summary>
/// [restacking]
/// Modules: 
/// </summary>
codeunit 5581070 "BET FN Item Restg Mgt"
{

    trigger OnRun()
    var
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        BETFNItemRestgFirstRcptD_LT: Record "BET FN Item Restg First Rcpt D";
    begin
        ItemLedgerEntry_LT.Reset();
        if ItemLedgerEntry_LT.Find('-') then
            repeat
                BETFNItemRestgFirstRcptD_LT.UpdateStatistic(ItemLedgerEntry_LT);
            until ItemLedgerEntry_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CalculateSalesMargin(var BETFNItemRestgFromLoc_PT: Record "BET FN Item Restg From Loc"; StartDate_P: Date; EndDate_P: Date; ShowMessage_P: Boolean)
    var
        ValueEntry_LT: Record "Value Entry";
        SalesValue_P: Decimal;
        PurchValue_P: Decimal;
        SalesMargin_Msg: Label 'Sales Margin last 30 Days =\(Sales Value - Purch. Value) / Sales Value * 100\%1 = (%2 - %3) / %2 * 100\\From Date: %4\To Date: %5', Comment = '%1 = "BET FN Restg From Location"."Sales Margin last 30 Days", %2 = SalesValue, %3 = PurchValue, %4 = StartDate, %5 = EndDate';
    begin
        // Handelsspanne der letzten 30 Tage
        BETFNItemRestgFromLoc_PT.TestField("Source Company");
        BETFNItemRestgFromLoc_PT."Sales Margin last 30 Days" := 0;

        SalesValue_P := 0;
        ValueEntry_LT.Reset();
        ValueEntry_LT.ChangeCompany(BETFNItemRestgFromLoc_PT."Source Company");
        ValueEntry_LT.SetCurrentKey("Item No.", "Posting Date", "Item Ledger Entry Type", "Entry Type", "Variance Type", "Item Charge No.", "Location Code", "Variant Code");
        ValueEntry_LT.SetFilter("Location Code", BETFNItemRestgFromLoc_PT."Location Code");
        ValueEntry_LT.SetRange("Item Ledger Entry Type", ValueEntry_LT."Item Ledger Entry Type"::Sale);
        ValueEntry_LT.SetRange("Posting Date", StartDate_P, EndDate_P);
        ValueEntry_LT.SetRange("BET FN Is Intercompany Sale", false);
        if not ValueEntry_LT.IsEmpty then begin
            ValueEntry_LT.CalcSums("Sales Amount (Expected)", "Sales Amount (Actual)");
            SalesValue_P := ValueEntry_LT."Sales Amount (Expected)" + ValueEntry_LT."Sales Amount (Actual)";
        end;

        ValueEntry_LT.Reset();
        ValueEntry_LT.ChangeCompany(BETFNItemRestgFromLoc_PT."Source Company");
        ValueEntry_LT.SetCurrentKey("Item No.", "Posting Date", "Item Ledger Entry Type", "Entry Type", "Variance Type", "Item Charge No.", "Location Code", "Variant Code");
        ValueEntry_LT.SetFilter("Location Code", BETFNItemRestgFromLoc_PT."Location Code");
        ValueEntry_LT.SetRange("Item Ledger Entry Type", ValueEntry_LT."Item Ledger Entry Type"::Purchase);
        ValueEntry_LT.SetRange("Posting Date", StartDate_P, EndDate_P);
        ValueEntry_LT.SetRange("BET FN Is Intercompany Sale", false);
        if not ValueEntry_LT.IsEmpty then begin
            ValueEntry_LT.CalcSums("Cost Amount (Actual)", "Cost Amount (Expected)");
            PurchValue_P := ValueEntry_LT."Cost Amount (Actual)" + ValueEntry_LT."Cost Amount (Expected)";
        end;

        if SalesValue_P > 0 then
            BETFNItemRestgFromLoc_PT."Sales Margin last 30 Days" := (SalesValue_P - PurchValue_P) / SalesValue_P * 100;

        if BETFNItemRestgFromLoc_PT."Sales Margin last 30 Days" < 0 then
            BETFNItemRestgFromLoc_PT."Sales Margin last 30 Days" := 0;

        if ShowMessage_P then
            Message(SalesMargin_Msg, BETFNItemRestgFromLoc_PT."Sales Margin last 30 Days", SalesValue_P, PurchValue_P, StartDate_P, EndDate_P);
    end;

    [Scope('OnPrem')]
    procedure CalculateValuesFromLocation(var BETFNItemRestgFromLoc_PT: Record "BET FN Item Restg From Loc"; CalculationDate_P: Date)
    begin
        if BETFNItemRestgFromLoc_PT."Location Code" <> '' then begin
            BETFNItemRestgFromLoc_PT."Sales Quantity last 10 Days" := -GetSalesQuantityFromLocation(BETFNItemRestgFromLoc_PT, CalculationDate_P - 10, CalculationDate_P);
            BETFNItemRestgFromLoc_PT."Sales Quantity last 20 Days" := -GetSalesQuantityFromLocation(BETFNItemRestgFromLoc_PT, CalculationDate_P - 20, CalculationDate_P);
            BETFNItemRestgFromLoc_PT."Sales Quantity last 30 Days" := -GetSalesQuantityFromLocation(BETFNItemRestgFromLoc_PT, CalculationDate_P - 30, CalculationDate_P);
        end else begin
            BETFNItemRestgFromLoc_PT."Sales Quantity last 10 Days" := 0;
            BETFNItemRestgFromLoc_PT."Sales Quantity last 20 Days" := 0;
            BETFNItemRestgFromLoc_PT."Sales Quantity last 30 Days" := 0;
        end;
        CalculateSalesMargin(BETFNItemRestgFromLoc_PT, CalculationDate_P - 30, CalculationDate_P, false);
    end;

    [Scope('OnPrem')]
    procedure GetSalesQuantityFromLocation(BETFNItemRestgFromLoc_PT: Record "BET FN Item Restg From Loc"; StartDate_P: Date; EndDate_P: Date) Return: Decimal
    var
        BETFNItemRestgKeyDataMgt_LC: Codeunit "BET FN Item Restg Key Data Mgt";
    begin
        //Abverkaufszahlen
        Return := BETFNItemRestgKeyDataMgt_LC.GetItemLedgerQty(BETFNItemRestgFromLoc_PT."Source Company",
                                                        BETFNItemRestgFromLoc_PT."Location Code",
                                                        '',
                                                        '',
                                                        '',
                                                        '',
                                                        '',
                                                        1,
                                                        StartDate_P,
                                                        EndDate_P);

        if Return > 0 then   //Retouren
            Return := 0;
    end;

    [Scope('OnPrem')]
    procedure GetItemColours(var BETFNItemRestgHeader_PT: Record "BET FN Item Restg Header")
    var
        BETFNItemRestgItemColours_LR: Report "BET FN Item Restg Item Colours";
        Status_Err: Label 'Status must be "%1"!', Comment = '%1 = Status::Open';
    begin
        //Artikelfarben holen
        if not (BETFNItemRestgHeader_PT.Status in [BETFNItemRestgHeader_PT.Status::Open]) then
            Error(Status_Err, BETFNItemRestgHeader_PT.Status::Open);

        Clear(BETFNItemRestgItemColours_LR);
        BETFNItemRestgItemColours_LR.SetRestackingHeader(BETFNItemRestgHeader_PT);
        BETFNItemRestgItemColours_LR.RunModal();
    end;

    [Scope('OnPrem')]
    procedure GetFromLocations(var BETFNItemRestgHeader_PT: Record "BET FN Item Restg Header")
    var
        BETFNItemRestgLocations_LR: Report "BET FN Item Restg Locations";
        Status_Err: Label 'Status must be "%1"!', Comment = '%1 = Status::Open';
    begin
        //Abgebende Lagerorte holen
        if not (BETFNItemRestgHeader_PT.Status in [BETFNItemRestgHeader_PT.Status::Open]) then
            Error(Status_Err, BETFNItemRestgHeader_PT.Status::Open);

        Clear(BETFNItemRestgLocations_LR);
        BETFNItemRestgLocations_LR.SetParameters(BETFNItemRestgHeader_PT, true, false);
        BETFNItemRestgLocations_LR.RunModal();
    end;

    [Scope('OnPrem')]
    procedure GetToLocations(var BETFNItemRestgHeader_PT: Record "BET FN Item Restg Header")
    var
        BETFNItemRestgLocations_LR: Report "BET FN Item Restg Locations";
        Status_Err: Label 'Status must be "%1" or "%2"!', Comment = '%1 = Status::Open, %2 = Status::"Give Away Locations and Outbound Quantities calculated"';
    begin
        //Empfangende Lagerorte holen
        if not (BETFNItemRestgHeader_PT.Status in [BETFNItemRestgHeader_PT.Status::Open, BETFNItemRestgHeader_PT.Status::"Give Away Locations and Outbound Quantities calculated"]) then
            Error(Status_Err, BETFNItemRestgHeader_PT.Status::Open, BETFNItemRestgHeader_PT.Status::"Give Away Locations and Outbound Quantities calculated");

        Clear(BETFNItemRestgLocations_LR);
        BETFNItemRestgLocations_LR.SetParameters(BETFNItemRestgHeader_PT, false, true);
        BETFNItemRestgLocations_LR.RunModal();
    end;

    [Scope('OnPrem')]
    procedure CalculateColourFromLocation(var BETFNItemRestgHeader_PT: Record "BET FN Item Restg Header")
    var
        BETFNItemRestgFromLoc_LT: Record "BET FN Item Restg From Loc";
        Location_LT: Record Location;
        BETFNItemRestgItemColour_LT: Record "BET FN Item Restg Item Colour";
        BETFNItemRestgOutboundQty_LT: Record "BET FN Item Restg Outbound Qty";
        BETFNDialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        GiveAwayQty_L: Decimal;
        NextLineNo_L: Integer;
        SortingOfSequence_L: Integer;
        CalcGiveAwayLocs_Qst: Label 'Do you want to calculate the give away locations ans outbound quantities?';
        Status_Err: Label 'Status must be "%1" or "%2"!', Comment = '%1 = Status::Open, %2 = Status::"Give Away Locations and Outbound Quantities calculated"';
        CalcSequence_Lbl: Label 'Calculate sorting sequence...\';
        CalcCombinationColour_Lbl: Label 'Calculate combination colour and give away location';
        OutboundQtiesDefined_Qst: Label 'Outbound quantities are still defined. The existing values will be deleted.';
        GiveAwayLocsDefined_Qst: Label 'Give away locations are still defined. The existing values will be deleted.';
    begin
        if BETFNItemRestgHeader_PT."Ending Date Sales Rate" = 0D then
            BETFNItemRestgHeader_PT."Ending Date Sales Rate" := WorkDate();
        if BETFNItemRestgHeader_PT."Starting Date Sales Rate" = 0D then
            BETFNItemRestgHeader_PT."Starting Date Sales Rate" := BETFNItemRestgHeader_PT."Ending Date Sales Rate" - 30;

        if not Confirm(CalcGiveAwayLocs_Qst) then
            exit;

        if not (BETFNItemRestgHeader_PT.Status in [BETFNItemRestgHeader_PT.Status::Open,
                                               BETFNItemRestgHeader_PT.Status::"Give Away Locations and Outbound Quantities calculated"]) then
            Error(Status_Err, BETFNItemRestgHeader_PT.Status::Open, BETFNItemRestgHeader_PT.Status::"Give Away Locations and Outbound Quantities calculated");

        BETFNItemRestgOutboundQty_LT.Reset();
        BETFNItemRestgOutboundQty_LT.SetRange("Document No.", BETFNItemRestgHeader_PT."No.");
        if not BETFNItemRestgOutboundQty_LT.IsEmpty then begin
            if not Confirm(OutboundQtiesDefined_Qst, true) then
                exit;

            BETFNItemRestgOutboundQty_LT.DeleteAll();
        end;

        BETFNItemRestgFromLoc_LT.Reset();
        BETFNItemRestgFromLoc_LT.SetRange("Document No.", BETFNItemRestgHeader_PT."No.");
        if not BETFNItemRestgFromLoc_LT.IsEmpty then begin
            if not Confirm(GiveAwayLocsDefined_Qst, true) then
                exit;

            BETFNItemRestgFromLoc_LT.DeleteAll();
        end;

        BETFNItemRestgItemColour_LT.Reset();
        BETFNItemRestgItemColour_LT.SetRange("Document No.", BETFNItemRestgHeader_PT."No.");
        //RestackingFromLocation_LT.RESET;
        //RestackingFromLocation_LT.SETRANGE("Document No.",RestackingHeader_PT."No.");
        //DialogMgt_LC.OpenDialog(RestackingItemColour_LT.COUNT * RestackingFromLocation_LT.COUNT,Text004_L);

        Location_LT.Reset();
        Location_LT.SetRange("BET FN Attached to Company", CompanyName);
        Location_LT.SetRange("Use As In-Transit", false);
        Location_LT.SetRange("BET FN Shop", true);

        NextLineNo_L := 0;

        if BETFNItemRestgItemColour_LT.Find('-') then begin
            BETFNDialogMgt_LC.OpenDialog(BETFNItemRestgItemColour_LT.Count * Location_LT.Count, CalcCombinationColour_Lbl);
            repeat
                if Location_LT.Find('-') then
                    repeat
                        BETFNDialogMgt_LC.UpdateDialog(200);

                        BETFNItemRestgOutboundQty_LT.Init();
                        BETFNItemRestgOutboundQty_LT."Document No." := BETFNItemRestgHeader_PT."No.";
                        BETFNItemRestgOutboundQty_LT."Line No." := NextLineNo_L;
                        BETFNItemRestgOutboundQty_LT."Item No." := BETFNItemRestgItemColour_LT."Item No.";
                        BETFNItemRestgOutboundQty_LT.Colour := BETFNItemRestgItemColour_LT.Colour;
                        BETFNItemRestgOutboundQty_LT."Location Code" := Location_LT.Code;
                        BETFNItemRestgOutboundQty_LT."Source Company" := Location_LT."BET FN Attached to Company";
                        BETFNItemRestgOutboundQty_LT."Cust. Price Group" := Location_LT."BET FN Location Price Group";
                        BETFNItemRestgOutboundQty_LT."To Ignore" := not UpdateColourFromLocation(BETFNItemRestgHeader_PT, BETFNItemRestgOutboundQty_LT);

                        //IF (RestackingOutboundQuantity_LT."Sales Rate Colour" < RestackingHeader_PT."Sales Rate lower then") or
                        //   (RestackingHeader_PT."Sales Rate lower then" = 0) THEN BEGIN
                        //IF NOT RestackingOutboundQuantity_LT."To Ignore" THEN BEGIN
                        if BETFNItemRestgOutboundQty_LT."Quantity to Give Away (calc.)" <> 0 then begin
                            if not BETFNItemRestgFromLoc_LT.Get(BETFNItemRestgOutboundQty_LT."Document No.", BETFNItemRestgOutboundQty_LT."Location Code") then begin
                                BETFNItemRestgFromLoc_LT.Init();
                                BETFNItemRestgFromLoc_LT."Document No." := BETFNItemRestgOutboundQty_LT."Document No.";
                                BETFNItemRestgFromLoc_LT.Validate("Location Code", BETFNItemRestgOutboundQty_LT."Location Code");
                                BETFNItemRestgFromLoc_LT.Insert(true);
                            end;

                            BETFNItemRestgOutboundQty_LT.Insert();

                            NextLineNo_L := NextLineNo_L + 100;
                        end;
                    until Location_LT.Next() = 0;
            until BETFNItemRestgItemColour_LT.Next() = 0;
            BETFNDialogMgt_LC.CloseDialog();
        end;

        /*
        RestackingGiveAwayLocation_LQ.SETRANGE(Document_No_Filter,RestackingHeader_PT."No.");
        RestackingGiveAwayLocation_LQ.OPEN;
        WHILE RestackingGiveAwayLocation_LQ.READ DO BEGIN
          DialogMgt_LC.UpdateDialog(200);
        
          NextLineNo_L := NextLineNo_L + 100;
        
          RestackingOutboundQuantity_LT.INIT;
          RestackingOutboundQuantity_LT."Document No."       := RestackingHeader_PT."No.";
          RestackingOutboundQuantity_LT."Line No."           := NextLineNo_L;
          RestackingOutboundQuantity_LT."Item No."           := RestackingGiveAwayLocation_LQ.Item_No;
          RestackingOutboundQuantity_LT.Colour               := RestackingGiveAwayLocation_LQ.Colour;
          RestackingOutboundQuantity_LT."Location Code"      := RestackingGiveAwayLocation_LQ.Location_Code;
          RestackingOutboundQuantity_LT."Source Company"     := RestackingGiveAwayLocation_LQ.Source_Company;
          RestackingOutboundQuantity_LT."Cust. Price Group"  := RestackingGiveAwayLocation_LQ.Customer_Price_Group;
          RestackingOutboundQuantity_LT."To Ignore"          := NOT UpdateColourFromLocation(RestackingHeader_PT,RestackingOutboundQuantity_LT);
          RestackingOutboundQuantity_LT.INSERT;
        END;
        DialogMgt_LC.CloseDialog;
        */

        BETFNItemRestgOutboundQty_LT.Reset();
        BETFNItemRestgOutboundQty_LT.SetRange("Document No.", BETFNItemRestgHeader_PT."No.");
        BETFNItemRestgOutboundQty_LT.SetCurrentKey(Inventory);
        BETFNItemRestgOutboundQty_LT.Ascending(false);
        if BETFNItemRestgOutboundQty_LT.FindSet(true, false) then begin
            SortingOfSequence_L := 10;
            Clear(BETFNDialogMgt_LC);
            BETFNDialogMgt_LC.OpenDialog(BETFNItemRestgOutboundQty_LT.Count, CalcSequence_Lbl);
            repeat
                BETFNDialogMgt_LC.UpdateDialog(200);
                if BETFNItemRestgOutboundQty_LT."Location Code" <> BETFNItemRestgFromLoc_LT."Location Code" then
                    BETFNItemRestgFromLoc_LT.Get(BETFNItemRestgHeader_PT."No.", BETFNItemRestgOutboundQty_LT."Location Code");
                GiveAwayQty_L := GetOutboundQty(BETFNItemRestgFromLoc_LT, BETFNItemRestgOutboundQty_LT);         // Abgabemenge berechnen
                BETFNItemRestgOutboundQty_LT.Validate("Quantity to Give Away", GiveAwayQty_L);
                BETFNItemRestgOutboundQty_LT."Sequence of Sorting" := SortingOfSequence_L;                     // Absortierreihenfolge initalisieren
                BETFNItemRestgOutboundQty_LT.Modify();
                if BETFNItemRestgOutboundQty_LT.Inventory > 0 then
                    SortingOfSequence_L += 10;
            until BETFNItemRestgOutboundQty_LT.Next() = 0;
            BETFNDialogMgt_LC.CloseDialog();
        end;

        BETFNItemRestgHeader_PT.Status := BETFNItemRestgHeader_PT.Status::"Give Away Locations and Outbound Quantities calculated";
        BETFNItemRestgHeader_PT.Modify();

    end;

    [Scope('OnPrem')]
    procedure UpdateColourFromLocation(BETFNItemRestgHeader_PT: Record "BET FN Item Restg Header"; var BETFNItemRestgOutboundQty_PT: Record "BET FN Item Restg Outbound Qty") Return: Boolean
    var
        TempPurchaseLine_LTT: Record "Purchase Line" temporary;
        SalesLine_LT: Record "Sales Line";
        TransferLine_LT: Record "Transfer Line";
        ItemVariant_LT: Record "Item Variant";
        Item_LT: Record Item;
        BETFNItemRestgFirstRcptD_LT: Record "BET FN Item Restg First Rcpt D";
        BETFNItemRestgKeyDataMgt_LC: Codeunit "BET FN Item Restg Key Data Mgt";
        BETFNSalesPriceCalcFuncs_LC: Codeunit "BET FN Sales Price Calc Funcs";
        BETFNPurchasePrCalcFuncs_LC: Codeunit "BET FN Purchase Pr Calc Funcs";
        VendorNo_L: Code[20];
        AVQEndDate_L: Date;
        MinQtyOk_L: Boolean;
        MaxQtyOk_L: Boolean;
    begin
        Return := true;
        BETFNItemRestgOutboundQty_PT.TestField("Cust. Price Group");
        // Bestand
        BETFNItemRestgOutboundQty_PT.Inventory := BETFNItemRestgKeyDataMgt_LC.GetItemLedgerQty(BETFNItemRestgOutboundQty_PT."Source Company",
                                                                                         BETFNItemRestgOutboundQty_PT."Location Code",
                                                                                         BETFNItemRestgOutboundQty_PT."Item No.",
                                                                                         '',
                                                                                         BETFNItemRestgOutboundQty_PT.Colour,
                                                                                         '',
                                                                                         '',
                                                                                         0,
                                                                                         0D,
                                                                                         WorkDate());

        //Rest-Menge in Umlagerung
        TransferLine_LT.Reset();
        TransferLine_LT.ChangeCompany(BETFNItemRestgOutboundQty_PT."Source Company");
        TransferLine_LT.SetCurrentKey("Item No.", "Transfer-from Code", "BET FN Colour");
        TransferLine_LT.SetRange("Transfer-from Code", BETFNItemRestgOutboundQty_PT."Location Code");
        TransferLine_LT.SetRange("Item No.", BETFNItemRestgOutboundQty_PT."Item No.");
        TransferLine_LT.SetRange("BET FN Colour", BETFNItemRestgOutboundQty_PT.Colour);
        if not TransferLine_LT.IsEmpty then
            TransferLine_LT.CalcSums("Outstanding Qty. (Base)");

        BETFNItemRestgOutboundQty_PT."Qty. in Transfer" := TransferLine_LT."Outstanding Qty. (Base)";

        //Menge zu verteilen
        BETFNItemRestgOutboundQty_PT."Quantity to Give Away (calc.)" := BETFNItemRestgOutboundQty_PT.Inventory - BETFNItemRestgOutboundQty_PT."Qty. in Transfer";
        if BETFNItemRestgOutboundQty_PT."Quantity to Give Away (calc.)" < 0 then
            BETFNItemRestgOutboundQty_PT."Quantity to Give Away (calc.)" := 0;
        if BETFNItemRestgOutboundQty_PT."Quantity to Give Away (calc.)" <= 0 then
            //Wenn die abzugebende Menge bereits 0 ist, kann die Finktion an dieser Stelle verlassen werden
            exit(false);
        //statt: Return := FALSE;

        //min. und max. Absortiermenge prüfen
        case true of
            (BETFNItemRestgHeader_PT."Item Colour Inv. lower then" > 0) and
            (BETFNItemRestgHeader_PT."Item Colour Inv. greater then" = 0):
                begin
                    MinQtyOk_L := BETFNItemRestgOutboundQty_PT."Quantity to Give Away (calc.)" < BETFNItemRestgHeader_PT."Item Colour Inv. lower then";
                    MaxQtyOk_L := false;
                end;
            (BETFNItemRestgHeader_PT."Item Colour Inv. lower then" = 0) and
            (BETFNItemRestgHeader_PT."Item Colour Inv. greater then" > 0):
                begin
                    MinQtyOk_L := false;
                    MaxQtyOk_L := BETFNItemRestgOutboundQty_PT."Quantity to Give Away (calc.)" > BETFNItemRestgHeader_PT."Item Colour Inv. greater then";
                end;
            (BETFNItemRestgHeader_PT."Item Colour Inv. lower then" > 0) and
          (BETFNItemRestgHeader_PT."Item Colour Inv. greater then" > 0):
                if BETFNItemRestgHeader_PT."Item Colour Inv. lower then" <=
                   BETFNItemRestgHeader_PT."Item Colour Inv. greater then" then begin
                    MinQtyOk_L := BETFNItemRestgOutboundQty_PT."Quantity to Give Away (calc.)" < BETFNItemRestgHeader_PT."Item Colour Inv. lower then";
                    MaxQtyOk_L := BETFNItemRestgOutboundQty_PT."Quantity to Give Away (calc.)" > BETFNItemRestgHeader_PT."Item Colour Inv. greater then";
                end else begin
                    MinQtyOk_L := (BETFNItemRestgOutboundQty_PT."Quantity to Give Away (calc.)" < BETFNItemRestgHeader_PT."Item Colour Inv. lower then") and
                                  (BETFNItemRestgOutboundQty_PT."Quantity to Give Away (calc.)" > BETFNItemRestgHeader_PT."Item Colour Inv. greater then");
                    MaxQtyOk_L := MinQtyOk_L;
                end;
            else
                MinQtyOk_L := true;
                MaxQtyOk_L := true;
        end;
        if (MinQtyOk_L = false) and (MaxQtyOk_L = false) then
            Return := false;

        BETFNItemRestgFirstRcptD_LT.Reset();
        BETFNItemRestgFirstRcptD_LT.ChangeCompany(BETFNItemRestgOutboundQty_PT."Source Company");
        BETFNItemRestgFirstRcptD_LT.SetCurrentKey("Item No.", "Colour Code", "Location Code");
        BETFNItemRestgFirstRcptD_LT.SetRange("Item No.", BETFNItemRestgOutboundQty_PT."Item No.");
        BETFNItemRestgFirstRcptD_LT.SetRange("Colour Code", BETFNItemRestgOutboundQty_PT.Colour);
        BETFNItemRestgFirstRcptD_LT.SetRange("Location Code", BETFNItemRestgOutboundQty_PT."Location Code");
        if BETFNItemRestgFirstRcptD_LT.Findfirst() then
            BETFNItemRestgOutboundQty_PT."First Receipt Date" := BETFNItemRestgFirstRcptD_LT."First Receipt Date"
        else
            BETFNItemRestgOutboundQty_PT."First Receipt Date" := 0D;

        if BETFNItemRestgOutboundQty_PT."First Receipt Date" <> 0D then begin
            if (BETFNItemRestgHeader_PT."Receipt before Date" <> 0D) and
               (BETFNItemRestgOutboundQty_PT."First Receipt Date" >= BETFNItemRestgHeader_PT."Receipt before Date") then
                Return := false;
            BETFNItemRestgOutboundQty_PT."No. of Weeks First Receipt" := Round((WorkDate() - BETFNItemRestgOutboundQty_PT."First Receipt Date") / 7, 1);
        end;

        AVQEndDate_L := BETFNItemRestgHeader_PT."Ending Date Sales Rate";                  // AVQ der Farbe
        if AVQEndDate_L = 0D then
            AVQEndDate_L := WorkDate();

        BETFNItemRestgOutboundQty_PT."Sales Rate Colour" := BETFNItemRestgKeyDataMgt_LC.CalcAVQ(BETFNItemRestgOutboundQty_PT."Source Company",
                                                                                          BETFNItemRestgOutboundQty_PT."Item No.",
                                                                                          '',
                                                                                          BETFNItemRestgOutboundQty_PT.Colour,
                                                                                          '',
                                                                                          '',
                                                                                          BETFNItemRestgOutboundQty_PT."Location Code",
                                                                                          BETFNItemRestgHeader_PT."Starting Date Sales Rate",
                                                                                          AVQEndDate_L);

        if (BETFNItemRestgOutboundQty_PT."Sales Rate Colour" >= BETFNItemRestgHeader_PT."Sales Rate lower then") and
           (BETFNItemRestgHeader_PT."Sales Rate lower then" <> 0) then
            Return := false;

        //erste Variante der Farbe für Preisberechnung
        Item_LT.Get(BETFNItemRestgOutboundQty_PT."Item No.");

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", BETFNItemRestgOutboundQty_PT."Item No.");
        ItemVariant_LT.SetRange("BET FN Colour", BETFNItemRestgOutboundQty_PT.Colour);
        ItemVariant_LT.Find('-');

        BETFNSalesPriceCalcFuncs_LC.GetSalesPrice_FN(SalesLine_LT,
                                              '',
                                              Item_LT."No.",
                                              ItemVariant_LT,
                                              '',
                                              '',
                                              BETFNItemRestgOutboundQty_PT."Cust. Price Group",
                                              WorkDate());

        BETFNItemRestgOutboundQty_PT."Gross Sales Price" := SalesLine_LT."Unit Price";

        VendorNo_L := Item_LT."Vendor No.";

        BETFNPurchasePrCalcFuncs_LC.GetPurchPrice_FN(TempPurchaseLine_LTT,
                                              VendorNo_L,
                                              Item_LT."No.",
                                              ItemVariant_LT,
                                              '',
                                              WorkDate(),
                                              Item_LT."Purch. Unit of Measure",
                                              '');

        BETFNItemRestgOutboundQty_PT."Direct Unit Cost" := TempPurchaseLine_LTT."Direct Unit Cost";

        //Spanne VK
        if BETFNItemRestgOutboundQty_PT."Gross Sales Price" <> 0 then
            BETFNItemRestgOutboundQty_PT."Sales Margin" := (BETFNItemRestgOutboundQty_PT."Gross Sales Price" - BETFNItemRestgOutboundQty_PT."Direct Unit Cost") / BETFNItemRestgOutboundQty_PT."Gross Sales Price";

        BETFNItemRestgOutboundQty_PT."Sales Margin %" := BETFNItemRestgOutboundQty_PT."Sales Margin" * 100;
    end;

    [Scope('OnPrem')]
    procedure UpdateColourToLocation(var BETFNItemRestgToLoc_PT: Record "BET FN Item Restg To Loc"; var BETFNItemRestgItemColour_PT: Record "BET FN Item Restg Item Colour"; InsertWhat_P: Option Colour,Location)
    var
        BETFNItemRestgHeader_LT: Record "BET FN Item Restg Header";
        BETFNItemRestgColourToLoc_LT: Record "BET FN Item Restg Colour ToLoc";
    begin
        //Beim Einfügen von Nach-Lagerorten oder neuen Artikelfarben für Umschichtung "Farbe Nach Lagerort" updaten
        case InsertWhat_P of
            InsertWhat_P::Colour:
                begin
                    BETFNItemRestgHeader_LT.Get(BETFNItemRestgItemColour_PT."Document No.");
                    if BETFNItemRestgToLoc_PT.Find('-') then
                        repeat
                            BETFNItemRestgColourToLoc_LT.Reset();
                            BETFNItemRestgColourToLoc_LT.SetRange("Document No.", BETFNItemRestgToLoc_PT."Document No.");
                            BETFNItemRestgColourToLoc_LT.SetCurrentKey("Item No.", Colour, "Location Code");
                            BETFNItemRestgColourToLoc_LT.SetRange("Item No.", BETFNItemRestgItemColour_PT."Item No.");
                            BETFNItemRestgColourToLoc_LT.SetRange(Colour, BETFNItemRestgItemColour_PT.Colour);
                            BETFNItemRestgColourToLoc_LT.SetRange("Location Code", BETFNItemRestgToLoc_PT."Location Code");
                            if BETFNItemRestgColourToLoc_LT.IsEmpty then
                                WriteColourToLocation(BETFNItemRestgHeader_LT, BETFNItemRestgToLoc_PT, BETFNItemRestgItemColour_PT);
                        until BETFNItemRestgToLoc_PT.Next() = 0;
                end;
            InsertWhat_P::Location:
                begin
                    BETFNItemRestgHeader_LT.Get(BETFNItemRestgToLoc_PT."Document No.");
                    if BETFNItemRestgItemColour_PT.Find('-') then
                        repeat
                            BETFNItemRestgColourToLoc_LT.Reset();
                            BETFNItemRestgColourToLoc_LT.SetRange("Document No.", BETFNItemRestgToLoc_PT."Document No.");
                            BETFNItemRestgColourToLoc_LT.SetCurrentKey("Item No.", Colour, "Location Code");
                            BETFNItemRestgColourToLoc_LT.SetRange("Item No.", BETFNItemRestgItemColour_PT."Item No.");
                            BETFNItemRestgColourToLoc_LT.SetRange(Colour, BETFNItemRestgItemColour_PT.Colour);
                            BETFNItemRestgColourToLoc_LT.SetRange("Location Code", BETFNItemRestgToLoc_PT."Location Code");
                            if BETFNItemRestgColourToLoc_LT.IsEmpty then
                                WriteColourToLocation(BETFNItemRestgHeader_LT, BETFNItemRestgToLoc_PT, BETFNItemRestgItemColour_PT);
                        until BETFNItemRestgItemColour_PT.Next() = 0;
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure UpdateAVQToLocation(BETFNItemRestgHeader_PT: Record "BET FN Item Restg Header"; var BETFNItemRestgColourToLoc_PT: Record "BET FN Item Restg Colour ToLoc")
    var
        BETFNItemRestgKeyDataMgt_LC: Codeunit "BET FN Item Restg Key Data Mgt";
    begin
        //AVQ der Farbe in empfangenden Lagerort berechnen
        if (BETFNItemRestgColourToLoc_PT."Starting Date Sales Rate" <> BETFNItemRestgHeader_PT."Starting Date Sales Rate") or
           (BETFNItemRestgColourToLoc_PT."Ending Date Sales Rate" <> BETFNItemRestgHeader_PT."Ending Date Sales Rate") then begin

            BETFNItemRestgColourToLoc_PT."Starting Date Sales Rate" := BETFNItemRestgHeader_PT."Starting Date Sales Rate";
            BETFNItemRestgColourToLoc_PT."Ending Date Sales Rate" := BETFNItemRestgHeader_PT."Ending Date Sales Rate";
            if BETFNItemRestgColourToLoc_PT."Ending Date Sales Rate" = 0D then
                BETFNItemRestgColourToLoc_PT."Ending Date Sales Rate" := WorkDate();

            BETFNItemRestgColourToLoc_PT."Sales Rate Colour" := BETFNItemRestgKeyDataMgt_LC.CalcAVQ(BETFNItemRestgColourToLoc_PT."Source Company",
                                                                                              BETFNItemRestgColourToLoc_PT."Item No.",
                                                                                              '',
                                                                                              BETFNItemRestgColourToLoc_PT.Colour,
                                                                                              '',
                                                                                              '',
                                                                                              BETFNItemRestgColourToLoc_PT."Location Code",
                                                                                              BETFNItemRestgColourToLoc_PT."Starting Date Sales Rate",
                                                                                              BETFNItemRestgColourToLoc_PT."Ending Date Sales Rate");
            BETFNItemRestgColourToLoc_PT.Modify();
        end;
    end;

    [Scope('OnPrem')]
    procedure UpdateToLocationAVQAndReceivingSequence(BETFNItemRestgHeader_PT: Record "BET FN Item Restg Header"; ShowDialog_P: Boolean)
    var
        BETFNItemRestgColourToLoc_LT: Record "BET FN Item Restg Colour ToLoc";
        BETFNDialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        SequenceOfSorting_L: Integer;
        CalcSalesQuote_Lbl: Label 'Calc. sales quote...\';
        CalcReceivingSequence_Lbl: Label 'Calculate receiving sequence...\';
    begin
        BETFNItemRestgColourToLoc_LT.Reset();
        BETFNItemRestgColourToLoc_LT.SetRange("Document No.", BETFNItemRestgHeader_PT."No.");
        if BETFNItemRestgColourToLoc_LT.FindSet(true, false) then begin
            if ShowDialog_P then
                BETFNDialogMgt_LC.OpenDialog(BETFNItemRestgColourToLoc_LT.Count, CalcSalesQuote_Lbl);
            repeat
                if ShowDialog_P then
                    BETFNDialogMgt_LC.UpdateDialog(100);
                UpdateAVQToLocation(BETFNItemRestgHeader_PT, BETFNItemRestgColourToLoc_LT);
            until BETFNItemRestgColourToLoc_LT.Next() = 0;
            if ShowDialog_P then
                BETFNDialogMgt_LC.CloseDialog();
        end;

        Clear(BETFNDialogMgt_LC);

        BETFNItemRestgColourToLoc_LT.Reset();
        BETFNItemRestgColourToLoc_LT.SetRange("Document No.", BETFNItemRestgHeader_PT."No.");
        BETFNItemRestgColourToLoc_LT.SetCurrentKey("Sales Rate Colour");
        BETFNItemRestgColourToLoc_LT.Ascending(false);
        if BETFNItemRestgColourToLoc_LT.FindSet(true, false) then begin
            if ShowDialog_P then
                BETFNDialogMgt_LC.OpenDialog(BETFNItemRestgColourToLoc_LT.Count, CalcReceivingSequence_Lbl);
            repeat
                if ShowDialog_P then
                    BETFNDialogMgt_LC.UpdateDialog(100);
                SequenceOfSorting_L += 10;
                BETFNItemRestgColourToLoc_LT."Sequence of Sorting" := SequenceOfSorting_L;
                BETFNItemRestgColourToLoc_LT.Modify();
            until BETFNItemRestgColourToLoc_LT.Next() = 0;
            if ShowDialog_P then
                BETFNDialogMgt_LC.CloseDialog();
        end;
    end;

    [Scope('OnPrem')]
    procedure WriteColourToLocation(BETFNItemRestgHeader_PT: Record "BET FN Item Restg Header"; BETFNItemRestgToLoc_PT: Record "BET FN Item Restg To Loc"; BETFNItemRestgItemColour_PT: Record "BET FN Item Restg Item Colour")
    var
        BETFNItemRestgColourToLoc_LT: Record "BET FN Item Restg Colour ToLoc";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        SalesLine_LT: Record "Sales Line";
        TempPurchaseLine_LTT: Record "Purchase Line" temporary;
        BETFNItemRestgFirstRcptD_LT: Record "BET FN Item Restg First Rcpt D";
        BETFNSalesPriceCalcFuncs_LC: Codeunit "BET FN Sales Price Calc Funcs";
        BETFNPurchasePrCalcFuncs_LC: Codeunit "BET FN Purchase Pr Calc Funcs";
        BETFNItemRestgKeyDataMgt_LC: Codeunit "BET FN Item Restg Key Data Mgt";
        VendorNo_L: Code[20];
        NextLineNo_L: Integer;
    begin
        BETFNItemRestgToLoc_PT.TestField("Customer Price Group");

        BETFNItemRestgColourToLoc_LT.Reset();
        BETFNItemRestgColourToLoc_LT.SetRange("Document No.", BETFNItemRestgHeader_PT."No.");
        if BETFNItemRestgColourToLoc_LT.Find('+') then
            NextLineNo_L := BETFNItemRestgColourToLoc_LT."Line No." + 100
        else
            NextLineNo_L := 100;

        BETFNItemRestgColourToLoc_LT.Init();
        BETFNItemRestgColourToLoc_LT."Document No." := BETFNItemRestgHeader_PT."No.";
        BETFNItemRestgColourToLoc_LT."Line No." := NextLineNo_L;
        BETFNItemRestgColourToLoc_LT."Item No." := BETFNItemRestgItemColour_PT."Item No.";
        BETFNItemRestgColourToLoc_LT.Colour := BETFNItemRestgItemColour_PT.Colour;
        BETFNItemRestgColourToLoc_LT."Location Code" := BETFNItemRestgToLoc_PT."Location Code";
        BETFNItemRestgColourToLoc_LT."Source Company" := BETFNItemRestgToLoc_PT."Source Company";
        BETFNItemRestgColourToLoc_LT."Cust. Price Group" := BETFNItemRestgToLoc_PT."Customer Price Group";

        //Bestand berechnen
        BETFNItemRestgColourToLoc_LT.Inventory := BETFNItemRestgKeyDataMgt_LC.GetItemLedgerQty(BETFNItemRestgColourToLoc_LT."Source Company",
                                                                                         BETFNItemRestgColourToLoc_LT."Location Code",
                                                                                         BETFNItemRestgColourToLoc_LT."Item No.",
                                                                                         '',
                                                                                         BETFNItemRestgColourToLoc_LT.Colour,
                                                                                         '',
                                                                                         '',
                                                                                         0,
                                                                                         0D,
                                                                                         WorkDate());

        BETFNItemRestgFirstRcptD_LT.Reset();
        BETFNItemRestgFirstRcptD_LT.ChangeCompany(BETFNItemRestgColourToLoc_LT."Source Company");
        BETFNItemRestgFirstRcptD_LT.SetCurrentKey("Item No.", "Colour Code", "Location Code");
        BETFNItemRestgFirstRcptD_LT.SetRange("Item No.", BETFNItemRestgColourToLoc_LT."Item No.");
        BETFNItemRestgFirstRcptD_LT.SetRange("Colour Code", BETFNItemRestgColourToLoc_LT.Colour);
        BETFNItemRestgFirstRcptD_LT.SetRange("Location Code", BETFNItemRestgColourToLoc_LT."Location Code");
        if BETFNItemRestgFirstRcptD_LT.Findfirst() then
            BETFNItemRestgColourToLoc_LT."First Receipt Date" := BETFNItemRestgFirstRcptD_LT."First Receipt Date"
        else
            BETFNItemRestgColourToLoc_LT."First Receipt Date" := 0D;

        if BETFNItemRestgColourToLoc_LT."First Receipt Date" <> 0D then
            BETFNItemRestgColourToLoc_LT."No. of Weeks First Receipt" := Round((WorkDate() - BETFNItemRestgColourToLoc_LT."First Receipt Date") / 7, 1);


        BETFNItemRestgColourToLoc_LT."Starting Date Sales Rate" := BETFNItemRestgHeader_PT."Starting Date Sales Rate";
        BETFNItemRestgColourToLoc_LT."Ending Date Sales Rate" := BETFNItemRestgHeader_PT."Ending Date Sales Rate";    // AVQ der Farbe
        if BETFNItemRestgColourToLoc_LT."Ending Date Sales Rate" = 0D then
            BETFNItemRestgColourToLoc_LT."Ending Date Sales Rate" := WorkDate();

        BETFNItemRestgColourToLoc_LT."Sales Rate Colour" := BETFNItemRestgKeyDataMgt_LC.CalcAVQ(BETFNItemRestgColourToLoc_LT."Source Company",
                                                                                          BETFNItemRestgColourToLoc_LT."Item No.",
                                                                                          '',
                                                                                          BETFNItemRestgColourToLoc_LT.Colour,
                                                                                          '',
                                                                                          '',
                                                                                          BETFNItemRestgColourToLoc_LT."Location Code",
                                                                                          BETFNItemRestgColourToLoc_LT."Starting Date Sales Rate",
                                                                                          BETFNItemRestgColourToLoc_LT."Ending Date Sales Rate");

        //erste Variante der Farbe für Preisberechnung
        Item_LT.Get(BETFNItemRestgColourToLoc_LT."Item No.");

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", BETFNItemRestgColourToLoc_LT."Item No.");
        ItemVariant_LT.SetRange("BET FN Colour", BETFNItemRestgColourToLoc_LT.Colour);
        ItemVariant_LT.Find('-');

        BETFNSalesPriceCalcFuncs_LC.GetSalesPrice_FN(SalesLine_LT,
                                              '',
                                              Item_LT."No.",
                                              ItemVariant_LT,
                                              '',
                                              '',
                                              BETFNItemRestgColourToLoc_LT."Cust. Price Group",
                                              WorkDate());

        BETFNItemRestgColourToLoc_LT."Gross Sales Price" := SalesLine_LT."Unit Price";

        VendorNo_L := Item_LT."Vendor No.";

        BETFNPurchasePrCalcFuncs_LC.GetPurchPrice_FN(TempPurchaseLine_LTT,
                                              VendorNo_L,
                                              Item_LT."No.",
                                              ItemVariant_LT,
                                              '',
                                              WorkDate(),
                                              Item_LT."Purch. Unit of Measure",
                                              '');

        BETFNItemRestgColourToLoc_LT."Direct Unit Cost" := TempPurchaseLine_LTT."Direct Unit Cost";

        //Spanne VK
        if BETFNItemRestgColourToLoc_LT."Gross Sales Price" <> 0 then
            BETFNItemRestgColourToLoc_LT."Sales Margin" := (BETFNItemRestgColourToLoc_LT."Gross Sales Price" - BETFNItemRestgColourToLoc_LT."Direct Unit Cost") / BETFNItemRestgColourToLoc_LT."Gross Sales Price";

        BETFNItemRestgColourToLoc_LT."Sales Margin %" := BETFNItemRestgColourToLoc_LT."Sales Margin" * 100;
        BETFNItemRestgColourToLoc_LT.Insert();
    end;

    [Scope('OnPrem')]
    procedure GetOutboundQty(BETFNItemRestgFromLoc_PT: Record "BET FN Item Restg From Loc"; BETFNItemRestgOutboundQty_PT: Record "BET FN Item Restg Outbound Qty") GiveAwayQty: Decimal
    begin
        BETFNItemRestgFromLoc_PT.TestField("Document No.");
        BETFNItemRestgFromLoc_PT.TestField("Location Code");
        GiveAwayQty := BETFNItemRestgOutboundQty_PT."Quantity to Give Away (calc.)";

        //max. Abgabemenge beachten
        if BETFNItemRestgFromLoc_PT."Maximum Qantity To Give Away" > 0 then begin
            BETFNItemRestgFromLoc_PT.CalcFields("Quantity to Give Away");
            if (BETFNItemRestgFromLoc_PT."Quantity to Give Away" - BETFNItemRestgOutboundQty_PT."Quantity to Give Away") < BETFNItemRestgFromLoc_PT."Maximum Qantity To Give Away" then begin
                if (BETFNItemRestgFromLoc_PT."Quantity to Give Away" + GiveAwayQty - BETFNItemRestgOutboundQty_PT."Quantity to Give Away") > BETFNItemRestgFromLoc_PT."Maximum Qantity To Give Away" then
                    GiveAwayQty := BETFNItemRestgFromLoc_PT."Maximum Qantity To Give Away" - BETFNItemRestgFromLoc_PT."Quantity to Give Away" + BETFNItemRestgOutboundQty_PT."Quantity to Give Away";
            end else
                GiveAwayQty := 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure GetInboundQty(var BETFNItemRestgHeader_PT: Record "BET FN Item Restg Header")
    var
        BETFNItemRestgOutboundQty_LT: Record "BET FN Item Restg Outbound Qty";
        BETFNItemRestgInboundQty_LT: Record "BET FN Item Restg Inbound Qty";
        BETFNItemRestgColourToLoc_LT: Record "BET FN Item Restg Colour ToLoc";
        BETFNItemRestgToLoc_LT: Record "BET FN Item Restg To Loc";
        BETFNDialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        NextLineNo_L: Integer;
        CalcInboundQties_Qst: Label 'Do you want to calculate the inbound quantities per receiving location?';
        Status_Err: Label 'Status must be "%1" or "%2"!', Comment = '%1 = Status::"Give Away Locations and Outbound Quantities calculated", %2 = Status::"Inbound Quantities calculated"';
        NoReceivingLocationsDefined_Err: Label 'There are not defined any receiving locations.';
        MaxInboundOk_L: Boolean;
        NoOutboundQtiesExisting_Err: Label 'There exists no outbound quantities.';
        InboundQtiesDefined_Qst: Label 'Inbound quantities are still defined. The existing values will be deleted.';
        CalcOutboundQties_Lbl: Label 'Calculate outbound qantities...\';
        CheckGiveAwayQties_Lbl: Label 'Check, wether give away quantities can be inbound in receiving locations. ';
    begin
        if not Confirm(CalcInboundQties_Qst, true) then
            exit;

        if not (BETFNItemRestgHeader_PT.Status in [BETFNItemRestgHeader_PT.Status::"Give Away Locations and Outbound Quantities calculated",
                                               BETFNItemRestgHeader_PT.Status::"Inbound Quantities calculated"]) then
            Error(Status_Err, BETFNItemRestgHeader_PT.Status::"Give Away Locations and Outbound Quantities calculated", BETFNItemRestgHeader_PT.Status::"Inbound Quantities calculated");

        BETFNItemRestgToLoc_LT.Reset();
        BETFNItemRestgToLoc_LT.SetRange("Document No.", BETFNItemRestgHeader_PT."No.");
        if BETFNItemRestgToLoc_LT.IsEmpty then
            Error(NoReceivingLocationsDefined_Err);

        //Abgabemengen holen
        BETFNItemRestgOutboundQty_LT.Reset();
        BETFNItemRestgOutboundQty_LT.SetRange("Document No.", BETFNItemRestgHeader_PT."No.");
        BETFNItemRestgOutboundQty_LT.SetCurrentKey("Sequence of Sorting", "To Ignore", "To Give Away");
        BETFNItemRestgOutboundQty_LT.Ascending(false);
        BETFNItemRestgOutboundQty_LT.SetRange("To Ignore", false);
        BETFNItemRestgOutboundQty_LT.SetRange("To Give Away", true);
        if BETFNItemRestgOutboundQty_LT.IsEmpty then
            Error(NoOutboundQtiesExisting_Err);

        if BETFNItemRestgOutboundQty_LT.FindSet(true, false) then begin
            //vorhandene Empfangsmengen/Umlagerungsmengen löschen
            BETFNItemRestgInboundQty_LT.Reset();
            BETFNItemRestgInboundQty_LT.SetRange("Document No.", BETFNItemRestgHeader_PT."No.");
            if not BETFNItemRestgInboundQty_LT.IsEmpty then begin
                if not Confirm(InboundQtiesDefined_Qst, true) then
                    exit;

                BETFNItemRestgInboundQty_LT.DeleteAll(true);
            end;

            UpdateToLocationAVQAndReceivingSequence(BETFNItemRestgHeader_PT, true);

            BETFNDialogMgt_LC.OpenDialog(BETFNItemRestgOutboundQty_LT.Count, CalcOutboundQties_Lbl);
            repeat
                BETFNDialogMgt_LC.UpdateDialog(500);

                //Für Empfangslagerorte Priorität bestimmen -> wer soll mit welcher Prio zuerst aufnehmen (AVQ)
                //UpdateToLocationSequenceOutboundQty(RestackingHeader_PT,RestackingOutboundQuantity_LT);

                BETFNItemRestgColourToLoc_LT.Reset();
                BETFNItemRestgColourToLoc_LT.SetRange("Document No.", BETFNItemRestgOutboundQty_LT."Document No.");
                BETFNItemRestgColourToLoc_LT.SetCurrentKey("Item No.", Colour, "Sequence of Sorting", "Sales Rate Colour");
                BETFNItemRestgColourToLoc_LT.SetRange("Item No.", BETFNItemRestgOutboundQty_LT."Item No.");
                BETFNItemRestgColourToLoc_LT.SetRange(Colour, BETFNItemRestgOutboundQty_LT.Colour);
                BETFNItemRestgColourToLoc_LT.SetFilter("Sales Rate Colour", '>%1', BETFNItemRestgHeader_PT."Sales Rate greater then");
                if BETFNItemRestgColourToLoc_LT.FindSet(true, false) then
                    repeat
                        BETFNItemRestgToLoc_LT.Get(BETFNItemRestgHeader_PT."No.", BETFNItemRestgColourToLoc_LT."Location Code");
                        if BETFNItemRestgToLoc_LT."Maximum Quantity To Receive" > 0 then begin
                            BETFNItemRestgToLoc_LT.CalcFields("Quantity To Receive");
                            MaxInboundOk_L := BETFNItemRestgToLoc_LT."Quantity To Receive" < BETFNItemRestgToLoc_LT."Maximum Quantity To Receive";
                        end else
                            MaxInboundOk_L := true;

                        if MaxInboundOk_L and (BETFNItemRestgToLoc_LT."Max. Qty. per Colour To Rec." > 0) then begin
                            BETFNItemRestgColourToLoc_LT.CalcFields("Quantity to Receive");
                            MaxInboundOk_L := BETFNItemRestgColourToLoc_LT."Quantity to Receive" < BETFNItemRestgToLoc_LT."Max. Qty. per Colour To Rec.";
                        end;

                        if MaxInboundOk_L then begin
                            NextLineNo_L := NextLineNo_L + 100;
                            BETFNItemRestgInboundQty_LT.Init();
                            BETFNItemRestgInboundQty_LT."Document No." := BETFNItemRestgHeader_PT."No.";
                            BETFNItemRestgInboundQty_LT."Line No." := NextLineNo_L;
                            //RestackingInboundQuantity_LT."Split Line No." := RestackingInboundQuantity_LT."Line No.";
                            BETFNItemRestgInboundQty_LT."From Location Code" := BETFNItemRestgOutboundQty_LT."Location Code";
                            BETFNItemRestgInboundQty_LT."From Source Company" := BETFNItemRestgOutboundQty_LT."Source Company";
                            BETFNItemRestgInboundQty_LT."To Location Code" := BETFNItemRestgToLoc_LT."Location Code";
                            BETFNItemRestgInboundQty_LT."To Source Company" := BETFNItemRestgToLoc_LT."Source Company";
                            BETFNItemRestgInboundQty_LT."Item No." := BETFNItemRestgOutboundQty_LT."Item No.";
                            BETFNItemRestgInboundQty_LT.Colour := BETFNItemRestgOutboundQty_LT.Colour;
                            BETFNItemRestgInboundQty_LT."Quantity to Receive (calc.)" := BETFNItemRestgOutboundQty_LT."Quantity to Give Away";
                            BETFNItemRestgInboundQty_LT."Quantity to Receive" := BETFNItemRestgOutboundQty_LT."Quantity to Give Away";
                            BETFNItemRestgInboundQty_LT.Insert();
                        end;
                    until (BETFNItemRestgColourToLoc_LT.Next() = 0) or MaxInboundOk_L;
            until BETFNItemRestgOutboundQty_LT.Next() = 0;
            BETFNDialogMgt_LC.CloseDialog();


            Clear(BETFNDialogMgt_LC);

            //Notwendigkeit zur Aufnahme von Mengen in Filiale ermitteln
            BETFNItemRestgToLoc_LT.Reset();
            BETFNItemRestgToLoc_LT.SetRange("Document No.", BETFNItemRestgHeader_PT."No.");
            BETFNItemRestgToLoc_LT.Find('-');
            BETFNDialogMgt_LC.OpenDialog(BETFNItemRestgToLoc_LT.Count, CheckGiveAwayQties_Lbl);
            repeat
                BETFNDialogMgt_LC.UpdateDialog(0);
                if BETFNItemRestgToLoc_LT."Minimum Quantity To Receive" > 0 then begin
                    BETFNItemRestgToLoc_LT.CalcFields("Quantity To Receive");
                    if BETFNItemRestgToLoc_LT."Quantity To Receive" < BETFNItemRestgToLoc_LT."Minimum Quantity To Receive" then begin
                        BETFNItemRestgInboundQty_LT.Reset();
                        BETFNItemRestgInboundQty_LT.SetRange("Document No.", BETFNItemRestgToLoc_LT."Document No.");
                        BETFNItemRestgInboundQty_LT.SetCurrentKey("To Location Code");
                        BETFNItemRestgInboundQty_LT.SetRange("To Location Code", BETFNItemRestgToLoc_LT."Location Code");
                        if BETFNItemRestgInboundQty_LT.FindSet(true, false) then
                            repeat
                                //TODO Mengen splitten, falls ein "To Ignore" entsteht
                                BETFNItemRestgInboundQty_LT.Validate("To Ignore", true);
                                BETFNItemRestgInboundQty_LT.Modify();
                            until BETFNItemRestgInboundQty_LT.Next() = 0;
                    end;
                end;
            until BETFNItemRestgToLoc_LT.Next() = 0;
            BETFNDialogMgt_LC.CloseDialog();
        end;

        BETFNItemRestgHeader_PT.Status := BETFNItemRestgHeader_PT.Status::"Inbound Quantities calculated";
        BETFNItemRestgHeader_PT.Modify();
    end;

    [Scope('OnPrem')]
    procedure ReleaseForScanning(var BETFNItemRestgHeader_PT: Record "BET FN Item Restg Header")
    var
        BETFNItemRestgScanRequest_LT: Record "BET FN Item Restg Scan Request";
        BETFNItemRestgScanRequest2_LT: Record "BET FN Item Restg Scan Request";
        BETFNItemRestgInboundQty_LT: Record "BET FN Item Restg Inbound Qty";
        BETFNFashionSetup_LT: Record "BET FN Fashion Setup";
        BETFNDialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        ReleaseDoc_Qst: Label 'Would you like to release the document for scanning?';
        Status_Err: Label 'Status must be "%1" or "%2"!', Comment = '%1 = Status::"Inbound Quantities calculated", %2 = Status::"Released for Scanning"';
        PrintedScanRequestsExists_Err: Label 'Printed Scan requests exists! This must e deleted at first.';
        StartedScanRequestsExists_Err: Label 'Started Scan requests exists! This must e deleted at first.';
        FinishedScanRequestsExists_Err: Label 'Finished Scan requests exists! This must e deleted at first.';
        ScanRequestsDefined_Qst: Label 'Scan Requests are still defined. The existing values will be deleted.';
    begin
        if not Confirm(ReleaseDoc_Qst, true) then
            exit;

        if not (BETFNItemRestgHeader_PT.Status in [BETFNItemRestgHeader_PT.Status::"Inbound Quantities calculated",
                                               BETFNItemRestgHeader_PT.Status::"Released for Scanning"]) then
            Error(Status_Err, BETFNItemRestgHeader_PT.Status::"Inbound Quantities calculated", BETFNItemRestgHeader_PT.Status::"Released for Scanning");

        //Bereits gedruckt?
        BETFNItemRestgScanRequest_LT.Reset();
        BETFNItemRestgScanRequest_LT.SetRange("Document No.", BETFNItemRestgHeader_PT."No.");
        BETFNItemRestgScanRequest_LT.SetRange("Scan Request Printed", true);
        if not BETFNItemRestgScanRequest_LT.IsEmpty then
            Error(PrintedScanRequestsExists_Err);

        //Bereits mit scannen begonnen?
        BETFNItemRestgScanRequest_LT.SetRange("Scan Request Printed");
        BETFNItemRestgScanRequest_LT.SetRange("Scan started", true);
        if not BETFNItemRestgScanRequest_LT.IsEmpty then
            Error(StartedScanRequestsExists_Err);

        //Bereits mit scannen fertig?
        BETFNItemRestgScanRequest_LT.SetRange("Scan started");
        BETFNItemRestgScanRequest_LT.SetRange("Scan finished", true);
        if not BETFNItemRestgScanRequest_LT.IsEmpty then
            Error(FinishedScanRequestsExists_Err);

        //Scan bereits abgeschlossen?
        BETFNItemRestgScanRequest_LT.SetRange("Scan finished");
        BETFNItemRestgScanRequest_LT.SetRange("Document finished", true);
        if not BETFNItemRestgScanRequest_LT.IsEmpty then
            Error(FinishedScanRequestsExists_Err);

        //Scananweisungen löschen
        BETFNItemRestgScanRequest_LT.Reset();
        BETFNItemRestgScanRequest_LT.SetRange("Document No.", BETFNItemRestgHeader_PT."No.");
        if not BETFNItemRestgScanRequest_LT.IsEmpty then begin
            if not Confirm(ScanRequestsDefined_Qst, true) then
                exit;

            BETFNItemRestgScanRequest_LT.DeleteAll();
        end;


        BETFNFashionSetup_LT.Get();
        BETFNFashionSetup_LT.TestField("Restacking Scan Nos.");

        BETFNItemRestgInboundQty_LT.Reset();
        BETFNItemRestgInboundQty_LT.SetRange("Document No.", BETFNItemRestgHeader_PT."No.");
        if BETFNItemRestgInboundQty_LT.FindSet(true, false) then begin
            BETFNDialogMgt_LC.OpenDialog(BETFNItemRestgInboundQty_LT.Count, StartedScanRequestsExists_Err);
            repeat
                BETFNDialogMgt_LC.UpdateDialog(200);
                //da hier verschiedene Lagerorte an verschiedene Lagerorte schicken können eine Scananweisung pro Kombination von -> an Lagerort
                if not BETFNItemRestgScanRequest_LT.Get(BETFNItemRestgInboundQty_LT."Document No.", BETFNItemRestgInboundQty_LT."From Location Code", BETFNItemRestgInboundQty_LT."To Location Code") then begin
                    BETFNItemRestgScanRequest_LT.Init();
                    BETFNItemRestgScanRequest_LT."Document No." := BETFNItemRestgHeader_PT."No.";
                    BETFNItemRestgScanRequest_LT."From Location Code" := BETFNItemRestgInboundQty_LT."From Location Code";
                    BETFNItemRestgScanRequest_LT."From Source Company" := BETFNItemRestgInboundQty_LT."From Source Company";
                    BETFNItemRestgScanRequest_LT."To Location Code" := BETFNItemRestgInboundQty_LT."To Location Code";
                    BETFNItemRestgScanRequest_LT."To Source Company" := BETFNItemRestgInboundQty_LT."To Source Company";

                    //Teilbelegnr. ermitteln
                    BETFNItemRestgScanRequest2_LT.Reset();
                    BETFNItemRestgScanRequest2_LT.Init();
                    BETFNItemRestgScanRequest2_LT."No. Series" := BETFNFashionSetup_LT."Restacking Scan Nos.";
                    NoSeriesManagement_LC.InitSeries(BETFNItemRestgScanRequest2_LT."No. Series",
                                                     BETFNItemRestgScanRequest2_LT."No. Series",
                                                     WorkDate(),
                                                     BETFNItemRestgScanRequest2_LT."Sub Document No.",
                                                     BETFNItemRestgScanRequest2_LT."No. Series");

                    BETFNItemRestgScanRequest_LT."No. Series" := BETFNItemRestgScanRequest2_LT."No. Series";
                    BETFNItemRestgScanRequest_LT."Sub Document No." := BETFNItemRestgScanRequest2_LT."Sub Document No.";
                    BETFNItemRestgScanRequest_LT.Insert(true);
                end;
            until BETFNItemRestgInboundQty_LT.Next() = 0;
            BETFNDialogMgt_LC.CloseDialog();
        end;

        BETFNItemRestgHeader_PT.Validate(Status, BETFNItemRestgHeader_PT.Status::"Released for Scanning");
        BETFNItemRestgHeader_PT.Modify();
    end;

    [Scope('OnPrem')]
    procedure WriteEntry(var BETFNItemRestgQtyStat_PTT: Record "BET FN Item Restg Qty Stat" temporary; BETFNItemRestgInboundQty_PT: Record "BET FN Item Restg Inbound Qty"; FromLocation_P: Boolean)
    var
        BETFNItemRestgOutboundQty_LT: Record "BET FN Item Restg Outbound Qty";
        BETFNItemRestgColourToLoc_LT: Record "BET FN Item Restg Colour ToLoc";
        Location1_L: Code[10];
        Location2_L: Code[10];
        Colour_L: Code[80];
        Description_L: array[3] of Text;
        Code_L: array[3] of Code[80];
        RestackingQty_L: Decimal;
        Inventory_L: array[3] of Decimal;
        Direction_L: array[3] of Integer;
        From_Txt: Label 'from';
        To_Txt: Label 'to';
        Colour_Txt: Label 'Colour';
    begin
        //Gruppierung erstellen
        if FromLocation_P then begin
            Location1_L := BETFNItemRestgInboundQty_PT."From Location Code";
            Location2_L := BETFNItemRestgInboundQty_PT."To Location Code";
        end else begin
            Location1_L := BETFNItemRestgInboundQty_PT."To Location Code";
            Location2_L := BETFNItemRestgInboundQty_PT."From Location Code";
        end;
        Colour_L := BETFNItemRestgInboundQty_PT."Item No." + ' ' + BETFNItemRestgInboundQty_PT.Colour;

        // Beschreibungen erstellen
        BETFNItemRestgInboundQty_PT.CalcFields("From Location Name", "To Location Name", "Item Description", "Colour Description");
        if FromLocation_P then begin
            Description_L[1] := From_Txt + ' ' + BETFNItemRestgInboundQty_PT."From Location Code" + ' ' + BETFNItemRestgInboundQty_PT."From Location Name";
            Description_L[2] := To_Txt + ' ' + BETFNItemRestgInboundQty_PT."To Location Code" + ' ' + BETFNItemRestgInboundQty_PT."To Location Name";
        end else begin
            Description_L[2] := From_Txt + ' ' + BETFNItemRestgInboundQty_PT."From Location Code" + ' ' + BETFNItemRestgInboundQty_PT."From Location Name";
            Description_L[1] := To_Txt + ' ' + BETFNItemRestgInboundQty_PT."To Location Code" + ' ' + BETFNItemRestgInboundQty_PT."To Location Name";
        end;
        Description_L[3] := BETFNItemRestgInboundQty_PT."Item No." + ' ' +
                    BETFNItemRestgInboundQty_PT."Item Description" + ' - ' +
                    Colour_Txt + ' ' + BETFNItemRestgInboundQty_PT.Colour + ' ' +
                    BETFNItemRestgInboundQty_PT."Colour Description";

        // Codes erstellen
        if FromLocation_P then begin
            Code_L[1] := BETFNItemRestgInboundQty_PT."From Location Code";
            Code_L[2] := BETFNItemRestgInboundQty_PT."To Location Code";
        end else begin
            Code_L[1] := BETFNItemRestgInboundQty_PT."To Location Code";
            Code_L[2] := BETFNItemRestgInboundQty_PT."From Location Code";
        end;
        Code_L[3] := BETFNItemRestgInboundQty_PT."Item No." + ' ' + BETFNItemRestgInboundQty_PT.Colour;

        // Richtung bestimmen
        if FromLocation_P then begin
            Direction_L[2] := 1;  //Abgang von Abgabelagerort
            Direction_L[3] := 2;  //Zugang in Empfangslagerort
        end else begin
            Direction_L[2] := 2;  //Zugang in Empfangslagerort
            Direction_L[3] := 1;  //Abgang von Abgabelagerort
        end;

        Direction_L[1] := 0;

        // Mengen berechnen
        RestackingQty_L := BETFNItemRestgInboundQty_PT."Quantity to Receive";

        Clear(Inventory_L);
        if FromLocation_P then begin
            BETFNItemRestgOutboundQty_LT.Reset();
            BETFNItemRestgOutboundQty_LT.SetRange("Document No.", BETFNItemRestgInboundQty_PT."Document No.");
            BETFNItemRestgOutboundQty_LT.SetCurrentKey("Location Code");
            BETFNItemRestgOutboundQty_LT.SetRange("Location Code", BETFNItemRestgInboundQty_PT."From Location Code");
            if not BETFNItemRestgOutboundQty_LT.IsEmpty then begin
                BETFNItemRestgOutboundQty_LT.CalcSums(Inventory);
                Inventory_L[1] := BETFNItemRestgOutboundQty_LT.Inventory;  //Bestand gesamt Abgabelagerort

                BETFNItemRestgOutboundQty_LT.SetRange("Item No.", BETFNItemRestgInboundQty_PT."Item No.");
                BETFNItemRestgOutboundQty_LT.SetRange(Colour, BETFNItemRestgInboundQty_PT.Colour);
                if not BETFNItemRestgOutboundQty_LT.IsEmpty then
                    BETFNItemRestgOutboundQty_LT.CalcSums(Inventory)
                else
                    Clear(BETFNItemRestgOutboundQty_LT);

                Inventory_L[3] := BETFNItemRestgOutboundQty_LT.Inventory;  //Abgabemenge
            end;
            BETFNItemRestgColourToLoc_LT.Reset();
            BETFNItemRestgColourToLoc_LT.SetRange("Document No.", BETFNItemRestgInboundQty_PT."Document No.");
            BETFNItemRestgColourToLoc_LT.SetCurrentKey("Location Code");
            BETFNItemRestgColourToLoc_LT.SetRange("Location Code", BETFNItemRestgInboundQty_PT."To Location Code");
            BETFNItemRestgColourToLoc_LT.SetRange("Item No.", BETFNItemRestgInboundQty_PT."Item No.");
            BETFNItemRestgColourToLoc_LT.SetRange(Colour, BETFNItemRestgInboundQty_PT.Colour);
            if not BETFNItemRestgColourToLoc_LT.IsEmpty then
                BETFNItemRestgColourToLoc_LT.CalcSums(Inventory)
            else
                Clear(BETFNItemRestgColourToLoc_LT);

            Inventory_L[2] := BETFNItemRestgColourToLoc_LT.Inventory;  //Bestand Farbe Empfangslagerort
        end else begin
            BETFNItemRestgColourToLoc_LT.Reset();
            BETFNItemRestgColourToLoc_LT.SetRange("Document No.", BETFNItemRestgInboundQty_PT."Document No.");
            BETFNItemRestgColourToLoc_LT.SetCurrentKey("Location Code");
            BETFNItemRestgColourToLoc_LT.SetRange("Location Code", BETFNItemRestgInboundQty_PT."To Location Code");
            if not BETFNItemRestgColourToLoc_LT.IsEmpty then begin
                BETFNItemRestgColourToLoc_LT.CalcSums(Inventory);
                Inventory_L[1] := BETFNItemRestgColourToLoc_LT.Inventory;

                BETFNItemRestgColourToLoc_LT.SetRange("Item No.", BETFNItemRestgInboundQty_PT."Item No.");
                BETFNItemRestgColourToLoc_LT.SetRange(Colour, BETFNItemRestgInboundQty_PT.Colour);
                if not BETFNItemRestgColourToLoc_LT.IsEmpty then
                    BETFNItemRestgColourToLoc_LT.CalcSums(Inventory)
                else
                    Clear(BETFNItemRestgColourToLoc_LT);

                Inventory_L[3] := BETFNItemRestgColourToLoc_LT.Inventory;
            end;

            BETFNItemRestgOutboundQty_LT.Reset();
            BETFNItemRestgOutboundQty_LT.SetRange("Document No.", BETFNItemRestgInboundQty_PT."Document No.");
            BETFNItemRestgOutboundQty_LT.SetCurrentKey("Location Code");
            BETFNItemRestgOutboundQty_LT.SetRange("Location Code", BETFNItemRestgInboundQty_PT."From Location Code");
            BETFNItemRestgOutboundQty_LT.SetRange("Item No.", BETFNItemRestgInboundQty_PT."Item No.");
            BETFNItemRestgOutboundQty_LT.SetRange(Colour, BETFNItemRestgInboundQty_PT.Colour);
            if not BETFNItemRestgOutboundQty_LT.IsEmpty then
                BETFNItemRestgOutboundQty_LT.CalcSums(Inventory)
            else
                Clear(BETFNItemRestgOutboundQty_LT);

            Inventory_L[2] := BETFNItemRestgOutboundQty_LT.Inventory;
        end;

        // Zeilen schreiben
        InsertEntry(BETFNItemRestgQtyStat_PTT, BETFNItemRestgInboundQty_PT, BETFNItemRestgQtyStat_PTT.Grouping::"Item Colour",
                    Code_L[3], Description_L[3], Location1_L, Location2_L, Colour_L, Inventory_L[3], RestackingQty_L, FromLocation_P, Direction_L[1]);

        InsertEntry(BETFNItemRestgQtyStat_PTT, BETFNItemRestgInboundQty_PT, BETFNItemRestgQtyStat_PTT.Grouping::"Location 2",
                    Code_L[2], Description_L[2], Location1_L, Location2_L, '', Inventory_L[2], RestackingQty_L, FromLocation_P, Direction_L[3]);

        InsertEntry(BETFNItemRestgQtyStat_PTT, BETFNItemRestgInboundQty_PT, BETFNItemRestgQtyStat_PTT.Grouping::"Location 1",
                    Code_L[1], Description_L[1], Location1_L, '', '', Inventory_L[1], RestackingQty_L, FromLocation_P, Direction_L[2]);
    end;

    [Scope('OnPrem')]
    procedure InsertEntry(var BETFNItemRestgQtyStat_PTT: Record "BET FN Item Restg Qty Stat" temporary; BETFNItemRestgInboundQty_PT: Record "BET FN Item Restg Inbound Qty"; Grouping_P: Integer; Code_P: Code[50]; Description_P: Text; Location1_P: Code[10]; Location2_P: Code[10]; Colour_P: Code[80]; Inventory_P: Decimal; RestackingQty_P: Decimal; FromLocation_P: Boolean; Direction_P: Option " ","Give Away",Receive)
    var
        LocationCount_L: Integer;
    begin
        if not BETFNItemRestgQtyStat_PTT.Get(BETFNItemRestgInboundQty_PT."Document No.", Location1_P, Location2_P, Colour_P) then begin
            BETFNItemRestgQtyStat_PTT.Init();
            BETFNItemRestgQtyStat_PTT.Validate(Grouping, Grouping_P);
            BETFNItemRestgQtyStat_PTT."Document No." := BETFNItemRestgInboundQty_PT."Document No.";
            BETFNItemRestgQtyStat_PTT."Location Code 1" := Location1_P;
            BETFNItemRestgQtyStat_PTT."Location Code 2" := Location2_P;
            BETFNItemRestgQtyStat_PTT."Item Colour" := Colour_P;
            BETFNItemRestgQtyStat_PTT.Code := Code_P;
            BETFNItemRestgQtyStat_PTT.Description := Description_P;
            BETFNItemRestgQtyStat_PTT."From Location Code" := BETFNItemRestgInboundQty_PT."From Location Code";
            BETFNItemRestgQtyStat_PTT."To Location Code" := BETFNItemRestgInboundQty_PT."To Location Code";
            BETFNItemRestgQtyStat_PTT."Item No." := BETFNItemRestgInboundQty_PT."Item No.";
            BETFNItemRestgQtyStat_PTT.Colour := BETFNItemRestgInboundQty_PT.Colour;
            BETFNItemRestgQtyStat_PTT."Inventory old" := Inventory_P;
            BETFNItemRestgQtyStat_PTT.Direction := Direction_P;

            if FromLocation_P and (Grouping_P = 1) then
                LocationCount_L := CalculateToLocationCount(BETFNItemRestgInboundQty_PT."Document No.", Location1_P);
            if (not FromLocation_P) and (Grouping_P = 2) then
                LocationCount_L := CalculateToLocationCount(BETFNItemRestgInboundQty_PT."Document No.", Location2_P);
            BETFNItemRestgQtyStat_PTT."To Location Count" := LocationCount_L;

            BETFNItemRestgQtyStat_PTT.Validate(Quantity, RestackingQty_P);
            BETFNItemRestgQtyStat_PTT.Insert();
        end else begin
            BETFNItemRestgQtyStat_PTT.Validate(Quantity, BETFNItemRestgQtyStat_PTT.Quantity + RestackingQty_P);
            BETFNItemRestgQtyStat_PTT.Modify();
        end;
    end;

    [Scope('OnPrem')]
    procedure CalculateToLocationCount(DocumentNo_P: Code[20]; FromLocationCode_P: Code[10]) Return: Integer
    var
        BETFNItemRestgToLocCount_LQ: Query "BET FN Item Restg To Loc Count";
    begin
        BETFNItemRestgToLocCount_LQ.SetRange(DocumentNo_Filter, DocumentNo_P);
        BETFNItemRestgToLocCount_LQ.SetRange(FromLocation_Filter, FromLocationCode_P);
        BETFNItemRestgToLocCount_LQ.Open();
        if BETFNItemRestgToLocCount_LQ.Read() then
            Return += 1;
        BETFNItemRestgToLocCount_LQ.Close();
    end;

    // [Scope('OnPrem')]
    // procedure ResetStatus(var BETFNRestgHeader_PT: Record "BET FN Restg Header")
    // var
    //     BETFNRestgItemColour_LT: Record "BET FN Restg Item Colour";
    //     BETFNRestgItemColourFromLocation_LT: Record "BET FN Restg Item Colour";
    //     BETFNRestgItemColourToLocation_LT: Record "BET FN Restg Item Colour";
    //     BETFNRestgItemColourColourFromLocation_LT: Record "BET FN Restg Item Colour";
    //     BETFNRestgItemColourScanRequest_LT: Record "BET FN Restg Item Colour";
    //     BETFNRestgItemColourTransferQty_LT: Record "BET FN Restg Item Colour";
    //     ScanRequestExists_Qst: Label 'Scann Request exists. Would you like to delete the existing values?';
    //     CanceledByUser_Err: Label 'Canceled by User!';
    //     ResetStatus_Qst: Label 'Would you like to reset the status?';
    //     TransferProposalsExist_Qst: Label 'Transfer Proposals exists. Would you like to delete the existing values?';
    //     Status_Err: Label 'Status %1 can not be reset.', Comment = '%1 = Status';
    // begin
    //     WITH BETFNRestgHeader_PT DO BEGIN
    //       IF Status = Status::Open THEN
    //         EXIT;
        
    //       IF NOT CONFIRM(ResetStatus_Qst) THEN
    //         EXIT;
        
    //       CASE Status OF
    //         Status::Prepared :
    //           BEGIN
    //             {
    //             BETFNRestgItemColour_LT.RESET;
    //             BETFNRestgItemColour_LT.SETRANGE("Document No.","No.");
    //             BETFNRestgItemColour_LT.DELETEALL(TRUE);
        
    //             BETFNRestgItemColourFromLocation_LT.RESET;
    //             BETFNRestgItemColourFromLocation_LT.SETRANGE("Document No.","No.");
    //             BETFNRestgItemColourFromLocation_LT.DELETEALL(TRUE);
        
    //             BETFNRestgItemColourToLocation_LT.RESET;
    //             BETFNRestgItemColourToLocation_LT.SETRANGE("Document No.","No.");
    //             BETFNRestgItemColourToLocation_LT.DELETEALL(TRUE);
    //             }
    //             IF SetStatus(BETFNRestgHeader_PT) THEN
    //               MODIFY;
    //           END;
    //         Status::"Outbound Qty. calc." :
    //           BEGIN
    //             BETFNRestgItemColourColourFromLocation_LT.RESET;
    //             BETFNRestgItemColourColourFromLocation_LT.SETRANGE("Document No.","No.");
    //             BETFNRestgItemColourColourFromLocation_LT.DELETEALL(TRUE);
        
    //             "Update outbound Qty. Date" := 0D;
    //             "Update outbound Qty. Time" := 0T;
    //             "Update outbound by user"   := '';
        
    //             VALIDATE(Status,Status::Prepared);
    //             MODIFY;
    //           END;
    //         Status::"Inbound Qty. calc." :
    //           BEGIN
    //             IF NOT CONFIRM(TransferProposalsExist_Qst) THEN
    //               ERROR(CanceledByUser_Err);
        
    //             BETFNRestgItemColourTransferQty_LT.RESET;
    //             BETFNRestgItemColourTransferQty_LT.SETRANGE("Document No.","No.");
    //             BETFNRestgItemColourTransferQty_LT.DELETEALL(TRUE);
        
    //             "Update inbound Qty. Date" := 0D;
    //             "Update inbound Qty. Time" := 0T;
    //             "Update inbound by user"   := '';
        
    //             VALIDATE(Status,Status::"Outbound Qty. calc.");
    //             MODIFY;
    //           END;
    //         Status::Released :
    //           BEGIN
    //             IF NOT CONFIRM(ScanRequestExists_Qst) THEN
    //               ERROR(CanceledByUser_Err);
        
    //             BETFNRestgItemColourScanRequest_LT.RESET;
    //             BETFNRestgItemColourScanRequest_LT.SETRANGE("Document No.","No.");
    //             BETFNRestgItemColourScanRequest_LT.SETRANGE("Requestlist Printed",TRUE);
    //             IF NOT BETFNRestgItemColourScanRequest_LT.ISEMPTY THEN
    //               ERROR(Text006_G);
        
    //             BETFNRestgItemColourScanRequest_LT.SETRANGE("Requestlist Printed");
    //             BETFNRestgItemColourScanRequest_LT.DELETEALL(TRUE);
        
    //             "Released Date"    := 0D;
    //             "Released Time"    := 0T;
    //             "Released by user" := '';
        
    //             VALIDATE(Status,Status::"Inbound Qty. calc.");
    //             MODIFY;
    //           END;
    //         Status::Finished :
    //           BEGIN
    //             BETFNRestgItemColourScanRequest_LT.RESET;
    //             BETFNRestgItemColourScanRequest_LT.SETRANGE("Document No.","No.");
    //             BETFNRestgItemColourScanRequest_LT.MODIFYALL("Document finished",FALSE);
        
    //             "Finished Date"    := 0D;
    //             "Finished Time"    := 0T;
    //             "Finished by user" := '';
        
    //             VALIDATE(Status,Status::Released);
    //             MODIFY;
    //           END;
    //       ELSE
    //         ERROR(Status_Err,Status);
    //       END;
    //     END;
    // end;
}

