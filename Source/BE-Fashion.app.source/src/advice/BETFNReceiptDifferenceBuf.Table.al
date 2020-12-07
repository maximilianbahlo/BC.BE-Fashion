/// <summary>
/// [advice]
/// Modules: 
/// </summary>
table 5407691 "BET FN Receipt Difference Buf"
{
    // beterna PhK 15.03.18 #1054 Summe unterleifert Pos Adjustment --> NEg Adjustment
    // beterna CLI 07.12.18 Upgrade BC 130 CU1 - Codeunit 1 ersetzt durch Codeunit 41
    // beterna KWE 09.05.19 - Code-Isolierung: InputDialog ausgelagert

    Caption = 'Receipt Difference';

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(2; Indentation; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Indentation';
        }
        field(3; "Buy-From Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Buy-From Vendor No.';
            TableRelation = Vendor;
        }
        field(4; "Pay-To Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Pay-To Vendor No.';
            TableRelation = Vendor;
        }
        field(5; "Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Order No.';
            TableRelation = "Purchase Header"."No.";
        }
        field(6; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(7; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(8; "Item Description"; Text[100])
        {

            CalcFormula = Lookup(Item.Description WHERE("No." = FIELD("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(9; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour';
            Description = 'BEDAV USC 19.04.16 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(10; "Colour Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Description';
            Description = 'BEDAV USC 19.04.16 Name und Caption geändert, Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(12; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(13; "Qty. Overshipment"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. Overshipment';
            DecimalPlaces = 0 : 5;
        }
        field(14; "Qty. Undershipment"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. Undershipment';
            DecimalPlaces = 0 : 5;
        }
        field(15; "Total Difference"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Difference';
            DecimalPlaces = 0 : 5;
        }
        field(16; "Cr. Memo Created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Cr. Memo Created';
        }
        field(17; Finished; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Finished';
        }
        field(18; "Create Cr. Memo"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Cr. Memo';
        }
        field(19; "Diff. Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Diff. Entry No.';
        }
        field(20; Invoiced; Boolean)
        {

            CalcFormula = Exist("Purch. Inv. Line" WHERE("Order No." = FIELD("Order No."),
                                                          Type = CONST(Item),
                                                          "No." = FIELD("Item No."),
                                                          "Variant Code" = FIELD("Variant Code")));
            Caption = 'Invoiced';
            Editable = false;
            FieldClass = FlowField;
        }
        field(21; "Total Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Amount';
        }
        field(22; "Currency Factor"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Factor';
        }
        field(23; "Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
        }
        field(24; "Buy-From Vendor Name"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Buy-From Vendor Name';
        }
        field(25; "Whse. Receipt Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Receipt Date';
        }
        field(26; "Pay-To Vendor Name"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Pay-To Vendor Name';
        }
        field(27; "Item Ledger Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Item Ledger Entry No.';
            TableRelation = "Item Ledger Entry";
        }
        field(28; "Cost Amount (Actual)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Cost Amount (Actual)';
            Editable = false;
        }
        field(29; "Total Amount (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Amount (LCY)';
        }
        field(30; Comment; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Comment';
        }
        field(1000; "Order No. Filter"; Code[20])
        {

            Caption = 'Order No. Filter';
            FieldClass = FlowFilter;
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(1001; "Buy-from Vendor No. Filter"; Code[20])
        {

            Caption = 'Buy-from Vendor No. Filter';
            FieldClass = FlowFilter;
            TableRelation = Vendor;
        }
        field(1002; "Pay-to Vendor No. Filter"; Code[20])
        {

            Caption = 'Pay-to Vendor No. Filter';
            FieldClass = FlowFilter;
            TableRelation = Vendor;
        }
        field(1003; "Item No. Filter"; Code[20])
        {

            Caption = 'Item No. Filter';
            FieldClass = FlowFilter;
            TableRelation = Item;
        }
        field(1004; "Date Filter"; Text[30])
        {

            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(1005; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            TableRelation = Item;
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
        key(Key2; "Buy-From Vendor No.", "Pay-To Vendor No.", "Currency Code", "Currency Factor")
        {
            MaintainSIFTIndex = false;
            MaintainSQLIndex = false;
        }
    }

    fieldgroups
    {
    }

    var
        ShowFinished_G: Boolean;

    [Scope('OnPrem')]
    procedure FillTempTable(var RcptDiffBuffer_PT: Record "BET FN Receipt Difference Buf")
    var
        RcptDifferences_LT: Record "BET FN Receipt Difference";
        RcptDifferences2_LT: Record "BET FN Receipt Difference";
        RcptDiffBuffer_LT: Record "BET FN Receipt Difference Buf";
        PurchInvLine_LT: Record "Purch. Inv. Line";
        ItemVariant_LT: Record "Item Variant";
        Vendor_LT: Record Vendor;
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        PostedWhseReceiptHeader_LT: Record "Posted Whse. Receipt Header";
        TempPostedWhseReceiptHeader_LTT: Record "Posted Whse. Receipt Header" temporary;
        FashionSetup_LT: Record "BET FN Fashion Setup";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ShowFinished_L: Boolean;
        Counter_L: Integer;
        NextEntryNo_L: Integer;
        xOrderNo_L: Code[20];
        BuyFromName_L: Text;
        PayToName_L: Text;
        WhseReceiptDate_L: Date;
        ProcessDifferencePostingsTxt: Label 'Process Difference Postings';
    begin
        FashionSetup_LT.Get();

        ShowFinished_L := ShowFinished_G;

        RcptDiffBuffer_LT.Reset();
        RcptDiffBuffer_LT.CopyFilters(RcptDiffBuffer_PT);
        RcptDiffBuffer_PT.Reset();
        RcptDiffBuffer_PT.DeleteAll();
        RcptDiffBuffer_PT.CopyFilters(RcptDiffBuffer_LT);

        ShowFinished_G := ShowFinished_L;

        NextEntryNo_L := 1;

        RcptDifferences_LT.Reset();
        RcptDifferences_LT.SetCurrentKey("Order No.", "Item No.", "Variant Code", "Entry Type", "Purch. Credit Memo No.");

        // Flowfilters
        RcptDifferences_LT.SetFilter("Buy-From Vendor No.", RcptDiffBuffer_PT.GetFilter("Buy-from Vendor No. Filter"));
        RcptDifferences_LT.SetFilter("Pay-To Vendor No.", RcptDiffBuffer_PT.GetFilter("Pay-to Vendor No. Filter"));
        RcptDifferences_LT.SetFilter("Order No.", RcptDiffBuffer_PT.GetFilter("Order No. Filter"));
        RcptDifferences_LT.SetFilter("Item No.", RcptDiffBuffer_PT.GetFilter("Item No. Filter"));
        RcptDifferences_LT.SetFilter("Posting Date", RcptDiffBuffer_PT.GetFilter("Date Filter"));

        if not ShowFinished_G then
            RcptDifferences_LT.SetRange(Finished, false);
        if RcptDifferences_LT.FindSet() then begin
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(RcptDifferences_LT.Count(), ProcessDifferencePostingsTxt);
            Counter_L := 0;

            repeat
                Vendor_LT.Get(RcptDifferences_LT."Buy-From Vendor No.");
                BuyFromName_L := Vendor_LT.Name;
                Vendor_LT.Get(RcptDifferences_LT."Pay-To Vendor No.");
                PayToName_L := Vendor_LT.Name;
                // Letzte WE Datum merken , letzte?
                PostedWhseReceiptLine_LT.Reset();
                PostedWhseReceiptLine_LT.SetRange("BET FN Order No", RcptDifferences_LT."Order No.");
                if PostedWhseReceiptLine_LT.FindSet() then
                    repeat
                        if not TempPostedWhseReceiptHeader_LTT.Get(PostedWhseReceiptLine_LT."No.") then begin
                            TempPostedWhseReceiptHeader_LTT.Init();
                            TempPostedWhseReceiptHeader_LTT."No." := PostedWhseReceiptLine_LT."No.";
                            TempPostedWhseReceiptHeader_LTT.Insert();

                            PostedWhseReceiptHeader_LT.Get(TempPostedWhseReceiptHeader_LTT."No.");
                            if (not PostedWhseReceiptHeader_LT."BET FN Advice Created") and
                               (WhseReceiptDate_L < PostedWhseReceiptHeader_LT."Posting Date")
                            then
                                WhseReceiptDate_L := PostedWhseReceiptHeader_LT."Posting Date";
                        end;
                    until PostedWhseReceiptLine_LT.Next() = 0;

                // Summenzeile (Indentation = 0)
                if xOrderNo_L <> RcptDifferences_LT."Order No." then begin
                    RcptDiffBuffer_PT.Init();
                    RcptDiffBuffer_PT."Entry No." := NextEntryNo_L;
                    NextEntryNo_L += 1;
                    RcptDiffBuffer_PT.Indentation := 0;
                    RcptDiffBuffer_PT."Buy-From Vendor No." := RcptDifferences_LT."Buy-From Vendor No.";
                    RcptDiffBuffer_PT."Buy-From Vendor Name" := BuyFromName_L;
                    RcptDiffBuffer_PT."Pay-To Vendor No." := RcptDifferences_LT."Pay-To Vendor No.";
                    RcptDiffBuffer_PT."Pay-To Vendor Name" := PayToName_L;
                    RcptDiffBuffer_PT."Order No." := RcptDifferences_LT."Order No.";
                    RcptDiffBuffer_PT."Whse. Receipt Date" := WhseReceiptDate_L;
                    // Summe überliefert
                    RcptDifferences2_LT.Reset();
                    RcptDifferences2_LT.SetCurrentKey("Order No.", "Item No.", "Variant Code", "Entry Type", "Purch. Credit Memo No.");
                    RcptDifferences2_LT.SetRange("Order No.", RcptDifferences_LT."Order No.");
                    case FashionSetup_LT."Advice Qty.Diff.Type" of
                        FashionSetup_LT."Advice Qty.Diff.Type"::"Pos./Neg. Adj.":
                            RcptDifferences2_LT.SetRange("Entry Type", RcptDifferences2_LT."Entry Type"::"Positive Adjmt.");
                        FashionSetup_LT."Advice Qty.Diff.Type"::Purchase:
                            RcptDifferences2_LT.SetRange("Entry Type", RcptDifferences2_LT."Entry Type"::Purchase);
                    end;
                    RcptDifferences2_LT.SetFilter("Correction Quantity", '>%1', 0);

                    RcptDifferences2_LT.SetFilter("Item No.", RcptDiffBuffer_PT.GetFilter("Item No. Filter"));
                    RcptDifferences2_LT.SetFilter("Posting Date", RcptDiffBuffer_PT.GetFilter("Date Filter"));

                    if not ShowFinished_G then
                        RcptDifferences2_LT.SetRange(Finished, false);
                    if RcptDifferences2_LT.Find('-') then
                        repeat
                            RcptDiffBuffer_PT."Qty. Overshipment" += RcptDifferences2_LT."Correction Quantity";
                            RcptDiffBuffer_PT."Cost Amount (Actual)" += RcptDifferences2_LT.GetCostAmountActual();

                            PurchInvLine_LT.Reset();
                            PurchInvLine_LT.SetCurrentKey("Order No.", "No.", "Variant Code", Type);
                            PurchInvLine_LT.SetRange("Order No.", RcptDifferences2_LT."Order No.");
                            PurchInvLine_LT.SetRange("No.", RcptDifferences2_LT."Item No.");
                            PurchInvLine_LT.SetRange("Variant Code", RcptDifferences2_LT."Variant Code");
                            PurchInvLine_LT.SetRange(Type, PurchInvLine_LT.Type::Item);
                            if PurchInvLine_LT.FindFirst() then
                                RcptDiffBuffer_PT."Total Amount" += PurchInvLine_LT."Direct Unit Cost" * RcptDifferences2_LT."Correction Quantity";
                        until RcptDifferences2_LT.Next() = 0;

                    // Summe unterliefert
                    RcptDifferences2_LT.Reset();
                    RcptDifferences2_LT.SetCurrentKey("Order No.", "Item No.", "Variant Code", "Entry Type", "Purch. Credit Memo No.");
                    RcptDifferences2_LT.SetRange("Order No.", RcptDifferences_LT."Order No.");

                    case FashionSetup_LT."Advice Qty.Diff.Type" of
                        FashionSetup_LT."Advice Qty.Diff.Type"::"Pos./Neg. Adj.":
                            RcptDifferences2_LT.SetRange("Entry Type", RcptDifferences2_LT."Entry Type"::"Negative Adjmt."); // beterna PhK 15.03.2018 #1054
                        FashionSetup_LT."Advice Qty.Diff.Type"::Purchase:
                            RcptDifferences2_LT.SetRange("Entry Type", RcptDifferences2_LT."Entry Type"::Purchase);
                    end;

                    RcptDifferences2_LT.SetFilter("Correction Quantity", '<%1', 0);

                    RcptDifferences2_LT.SetFilter("Item No.", RcptDiffBuffer_PT.GetFilter("Item No. Filter"));
                    RcptDifferences2_LT.SetFilter("Posting Date", RcptDiffBuffer_PT.GetFilter("Date Filter"));

                    if not ShowFinished_G then
                        RcptDifferences2_LT.SetRange(Finished, false);
                    if RcptDifferences2_LT.Find('-') then
                        repeat
                            RcptDiffBuffer_PT."Qty. Undershipment" += RcptDifferences2_LT."Correction Quantity";
                            RcptDiffBuffer_PT."Cost Amount (Actual)" += RcptDifferences2_LT.GetCostAmountActual();

                            PurchInvLine_LT.Reset();
                            PurchInvLine_LT.SetCurrentKey("Order No.", "No.", "Variant Code", Type);
                            PurchInvLine_LT.SetRange("Order No.", RcptDifferences2_LT."Order No.");
                            PurchInvLine_LT.SetRange("No.", RcptDifferences2_LT."Item No.");
                            PurchInvLine_LT.SetRange("Variant Code", RcptDifferences2_LT."Variant Code");
                            PurchInvLine_LT.SetRange(Type, PurchInvLine_LT.Type::Item);
                            if PurchInvLine_LT.FindFirst() then
                                RcptDiffBuffer_PT."Total Amount" += PurchInvLine_LT."Direct Unit Cost" * RcptDifferences2_LT."Correction Quantity";
                        until RcptDifferences2_LT.Next() = 0;

                    RcptDiffBuffer_PT."Total Difference" := RcptDiffBuffer_PT."Qty. Overshipment" + RcptDiffBuffer_PT."Qty. Undershipment";
                    if RcptDiffBuffer_PT."Currency Factor" = 0 then
                        RcptDiffBuffer_PT."Total Amount (LCY)" := Round(RcptDiffBuffer_PT."Total Amount")
                    else
                        RcptDiffBuffer_PT."Total Amount (LCY)" := Round(RcptDiffBuffer_PT."Total Amount" / RcptDiffBuffer_PT."Currency Factor");
                    RcptDiffBuffer_PT."Item Ledger Entry No." := 0;

                    RcptDifferences2_LT.Reset();
                    RcptDifferences2_LT.SetCurrentKey("Order No.", "Item No.", "Variant Code", "Entry Type", "Purch. Credit Memo No.");
                    RcptDifferences2_LT.SetRange("Order No.", RcptDifferences_LT."Order No.");
                    RcptDifferences2_LT.SetRange(Finished, true);
                    RcptDiffBuffer_PT.Finished := not RcptDifferences2_LT.IsEmpty();
                    RcptDifferences2_LT.SetRange("Purch. Credit Memo Created", true);
                    RcptDiffBuffer_PT."Cr. Memo Created" := not RcptDifferences2_LT.IsEmpty();

                    RcptDiffBuffer_PT.Insert();

                    xOrderNo_L := RcptDifferences_LT."Order No.";
                end;

                // Zugehörige Einzelzeilen (Indentation = 1)
                RcptDiffBuffer_PT.Init();
                RcptDiffBuffer_PT."Entry No." := NextEntryNo_L;
                NextEntryNo_L += 1;
                RcptDiffBuffer_PT."Diff. Entry No." := RcptDifferences_LT."Entry No.";
                RcptDiffBuffer_PT.Indentation := 1;
                RcptDiffBuffer_PT."Buy-From Vendor No." := RcptDifferences_LT."Buy-From Vendor No.";
                RcptDiffBuffer_PT."Pay-To Vendor No." := RcptDifferences_LT."Pay-To Vendor No.";
                RcptDiffBuffer_PT."Buy-From Vendor Name" := BuyFromName_L;
                RcptDiffBuffer_PT."Pay-To Vendor Name" := PayToName_L;
                RcptDiffBuffer_PT."Order No." := RcptDifferences_LT."Order No.";
                RcptDiffBuffer_PT."Item No." := RcptDifferences_LT."Item No.";
                RcptDiffBuffer_PT."Variant Code" := RcptDifferences_LT."Variant Code";
                RcptDiffBuffer_PT."Whse. Receipt Date" := WhseReceiptDate_L;

                ItemVariant_LT.Get(RcptDiffBuffer_PT."Item No.", RcptDiffBuffer_PT."Variant Code");
                RcptDiffBuffer_PT.Colour := ItemVariant_LT."BET FN Colour";
                RcptDiffBuffer_PT."Size Run" := ItemVariant_LT."BET FN Size Run";
                RcptDiffBuffer_PT.Size := ItemVariant_LT."BET FN Size";

                case RcptDifferences_LT."Entry Type" of
                    RcptDifferences_LT."Entry Type"::"Positive Adjmt.":
                        RcptDiffBuffer_PT."Qty. Overshipment" := RcptDifferences_LT."Correction Quantity";
                    RcptDifferences_LT."Entry Type"::"Negative Adjmt.":
                        RcptDiffBuffer_PT."Qty. Undershipment" := RcptDifferences_LT."Correction Quantity";
                    RcptDifferences_LT."Entry Type"::Purchase:
                        if RcptDifferences_LT."Correction Quantity" < 0 then
                            RcptDiffBuffer_PT."Qty. Undershipment" := RcptDifferences_LT."Correction Quantity"
                        else
                            RcptDiffBuffer_PT."Qty. Overshipment" := RcptDifferences_LT."Correction Quantity";
                end;

                RcptDiffBuffer_PT."Total Difference" := RcptDiffBuffer_PT."Qty. Overshipment" + RcptDiffBuffer_PT."Qty. Undershipment";

                PurchInvLine_LT.Reset();
                PurchInvLine_LT.SetCurrentKey("Order No.", "No.", "Variant Code", Type);
                PurchInvLine_LT.SetRange("Order No.", RcptDifferences2_LT."Order No.");
                PurchInvLine_LT.SetRange("No.", RcptDifferences2_LT."Item No.");
                PurchInvLine_LT.SetRange("Variant Code", RcptDifferences2_LT."Variant Code");
                PurchInvLine_LT.SetRange(Type, PurchInvLine_LT.Type::Item);
                if PurchInvLine_LT.FindFirst() then
                    RcptDiffBuffer_PT."Total Amount" += PurchInvLine_LT."Direct Unit Cost" * RcptDiffBuffer_PT."Total Difference";

                if RcptDiffBuffer_PT."Currency Factor" = 0 then
                    RcptDiffBuffer_PT."Total Amount (LCY)" := Round(RcptDiffBuffer_PT."Total Amount")
                else
                    RcptDiffBuffer_PT."Total Amount (LCY)" := Round(RcptDiffBuffer_PT."Total Amount" / RcptDiffBuffer_PT."Currency Factor");
                RcptDiffBuffer_PT."Item Ledger Entry No." := RcptDifferences_LT."Source Item Ledg. Entry No.";
                RcptDiffBuffer_PT."Cost Amount (Actual)" := RcptDifferences_LT.GetCostAmountActual();
                RcptDiffBuffer_PT."Cr. Memo Created" := RcptDifferences_LT."Purch. Credit Memo Created";
                RcptDiffBuffer_PT.Finished := RcptDifferences_LT.Finished;
                RcptDiffBuffer_PT.Insert();

                Counter_L += 1;
                DialogMgt_LC.UpdateDialog(Counter_L);
            until RcptDifferences_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    [Scope('OnPrem')]
    procedure SetShowFinished(Set_P: Boolean)
    begin
        ShowFinished_G := Set_P;
    end;

    [Scope('OnPrem')]
    procedure CreateCreditMemoFromRcptDiff(var RcptDiffBuffer_PT: Record "BET FN Receipt Difference Buf")
    var
        Vendor_LT: Record Vendor;
        Item_LT: Record Item;
        RcptDifferences_LT: Record "BET FN Receipt Difference";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        PurchInvLine_LT: Record "Purch. Inv. Line";
        GeneralPostingSetup_LT: Record "General Posting Setup";
        TempRcptDiffBuffer_LTT: Record "BET FN Receipt Difference Buf" temporary;
        TempPurchInvHeader_LTT: Record "Purch. Inv. Header" temporary;
        PurchInvHeader_LT: Record "Purch. Inv. Header";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        FilterTokens_LC: Codeunit "Filter Tokens";
        Counter_L: Integer;
        NextLineNo_L: Integer;
        TotalAmount_L: Decimal;
        xBuyFrom_L: Code[20];
        xPayTo_L: Code[20];
        xOrderNo_L: Code[20];
        xCurrency_L: Code[10];
        xCurrFactor_L: Decimal;
        AssignedDocString_L: Text[250];
        CredMemoPostingDate_L: Date;
        CreateCreditMemosTxt: Label 'Create Credit Memos';
        DiffTxt: Label 'DIFF';
        DiffItemTxt: Label 'Diff. Artikel %1, Farbe %2-%3 Größe %4', Comment = '%1, %2, %3, %4';
        DiffItem2Txt: Label 'Diff. Item %1, Colour %2-%3 Size %4', Comment = '%1, %2, %3, %4';
        EnterCreditMemoPostingDateTxt: Label 'Please enter the Credit Memo Posting Date:';
        PostingDateInvalidErr: Label 'Posting Date %1 is invalid.', Comment = '%1';
    begin
        TempRcptDiffBuffer_LTT.Reset();
        TempRcptDiffBuffer_LTT.DeleteAll();
        TempRcptDiffBuffer_LTT.Copy(RcptDiffBuffer_PT, true);

        TempRcptDiffBuffer_LTT.Reset();
        TempRcptDiffBuffer_LTT.SetCurrentKey("Buy-From Vendor No.", "Pay-To Vendor No.");
        TempRcptDiffBuffer_LTT.SetRange("Create Cr. Memo", true);
        TempRcptDiffBuffer_LTT.SetFilter("Item No.", '<>%1', '');
        if TempRcptDiffBuffer_LTT.FindSet() then
            repeat
                PurchInvLine_LT.Reset();
                PurchInvLine_LT.SetCurrentKey("Order No.", "No.", "Variant Code", Type);
                PurchInvLine_LT.SetRange("Order No.", TempRcptDiffBuffer_LTT."Order No.");
                PurchInvLine_LT.SetRange(Type, PurchInvLine_LT.Type::Item);
                PurchInvLine_LT.SetFilter("No.", TempRcptDiffBuffer_LTT."Item No.");
                PurchInvLine_LT.SetFilter("Variant Code", TempRcptDiffBuffer_LTT."Variant Code");
                if PurchInvLine_LT.FindFirst() then begin
                    if not TempPurchInvHeader_LTT.Get(PurchInvLine_LT."Document No.") then begin
                        PurchInvHeader_LT.Get(PurchInvLine_LT."Document No.");
                        TempPurchInvHeader_LTT.Init();
                        TempPurchInvHeader_LTT := PurchInvHeader_LT;
                        TempPurchInvHeader_LTT.Insert();
                    end;

                    RcptDiffBuffer_PT.Get(TempRcptDiffBuffer_LTT."Entry No.");
                    RcptDiffBuffer_PT."Currency Code" := TempPurchInvHeader_LTT."Currency Code";
                    RcptDiffBuffer_PT."Currency Factor" := TempPurchInvHeader_LTT."Currency Factor";
                    RcptDiffBuffer_PT.Modify();
                end;
            until TempRcptDiffBuffer_LTT.Next() = 0;

        AssignedDocString_L := InputDialog(EnterCreditMemoPostingDateTxt);

        // beterna CLI 07.12.18...
        Clear(FilterTokens_LC);
        FilterTokens_LC.MakeDateFilter(AssignedDocString_L);
        // ...beterna CLI 07.12.18
        if not Evaluate(CredMemoPostingDate_L, AssignedDocString_L) or
           (CredMemoPostingDate_L = 0D)
        then
            Error(PostingDateInvalidErr, AssignedDocString_L);

        RcptDiffBuffer_PT.Reset();
        RcptDiffBuffer_PT.SetCurrentKey("Buy-From Vendor No.", "Pay-To Vendor No.", "Currency Code", "Currency Factor");
        RcptDiffBuffer_PT.SetRange("Create Cr. Memo", true);
        RcptDiffBuffer_PT.SetFilter("Item No.", '<>%1', '');
        if RcptDiffBuffer_PT.Find('-') then begin
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(RcptDiffBuffer_PT.Count(), CreateCreditMemosTxt);
            Counter_L := 0;

            repeat
                RcptDiffBuffer_PT.CalcFields(Invoiced);
                if RcptDiffBuffer_PT.Invoiced then begin
                    if (xPayTo_L <> RcptDiffBuffer_PT."Pay-To Vendor No.") or
                       (xBuyFrom_L <> RcptDiffBuffer_PT."Buy-From Vendor No.") or
                       (xCurrency_L <> RcptDiffBuffer_PT."Currency Code") or
                       (xCurrFactor_L <> RcptDiffBuffer_PT."Currency Factor")
                    then begin
                        PurchaseHeader_LT.Reset();
                        PurchaseHeader_LT.Init();
                        PurchaseHeader_LT."Document Type" := PurchaseHeader_LT."Document Type"::"Credit Memo";
                        PurchaseHeader_LT."No." := '';
                        PurchaseHeader_LT."BET FN Source Type" := Database::"BET FN Receipt Difference";
                        PurchaseHeader_LT."BET FN Source No" := '';

                        if CredMemoPostingDate_L <> 0D then
                            PurchaseHeader_LT.Validate("Posting Date", CredMemoPostingDate_L);

                        PurchaseHeader_LT.Insert(true);

                        PurchaseHeader_LT.Validate("Buy-from Vendor No.", RcptDiffBuffer_PT."Buy-From Vendor No.");
                        PurchaseHeader_LT.Validate("Pay-to Vendor No.", RcptDiffBuffer_PT."Pay-To Vendor No.");

                        if RcptDiffBuffer_PT."Currency Code" <> '' then begin
                            PurchaseHeader_LT.Validate("Currency Code", RcptDiffBuffer_PT."Currency Code");
                            PurchaseHeader_LT.Validate("Currency Factor", RcptDiffBuffer_PT."Currency Factor");
                        end;
                        PurchaseHeader_LT."Vendor Cr. Memo No." := DiffTxt + '_' + RcptDiffBuffer_PT."Buy-From Vendor No." + '_' + Format(WorkDate(), 8, '<Year4><Month,2><Day,2>');
                        PurchaseHeader_LT.Modify();
                    end;

                    Clear(TotalAmount_L);

                    // Gutschriftzeilen
                    PurchaseLine_LT.Init();
                    PurchaseLine_LT."Document Type" := PurchaseHeader_LT."Document Type";
                    PurchaseLine_LT."Document No." := PurchaseHeader_LT."No.";
                    NextLineNo_L += 10000;
                    PurchaseLine_LT."Line No." := NextLineNo_L;
                    PurchaseLine_LT.Insert();

                    PurchaseLine_LT.Validate(Type, PurchaseLine_LT.Type::"G/L Account");
                    RcptDifferences_LT.Get(RcptDiffBuffer_PT."Diff. Entry No.");

                    Vendor_LT.Get(RcptDiffBuffer_PT."Buy-From Vendor No.");
                    Item_LT.Get(RcptDiffBuffer_PT."Item No.");

                    GeneralPostingSetup_LT.Get(Vendor_LT."Gen. Bus. Posting Group", Item_LT."Gen. Prod. Posting Group");
                    GeneralPostingSetup_LT.TestField("Purch. Credit Memo Account");
                    PurchaseLine_LT.Validate("No.", GeneralPostingSetup_LT."Purch. Credit Memo Account");

                    if PurchaseHeader_LT."Language Code" in ['', 'DEU'] then
                        PurchaseLine_LT.Description := CopyStr(StrSubstNo(DiffItemTxt, RcptDiffBuffer_PT."Order No.", Item_LT."No. 2", RcptDiffBuffer_PT.Colour, RcptDiffBuffer_PT.Size), 1, 50)
                    else
                        PurchaseLine_LT.Description := CopyStr(StrSubstNo(DiffItem2Txt, RcptDiffBuffer_PT."Order No.", Item_LT."No. 2", RcptDiffBuffer_PT.Colour, RcptDiffBuffer_PT.Size), 1, 50);

                    RcptDiffBuffer_PT.CalcFields("Colour Description");

                    if PurchaseHeader_LT."Language Code" in ['', 'DE'] then begin
                        PurchaseLine_LT.Description := CopyStr(StrSubstNo(DiffItemTxt, Item_LT."No. 2", RcptDiffBuffer_PT.Colour, RcptDiffBuffer_PT."Colour Description", RcptDiffBuffer_PT.Size), 1, 50);
                        PurchaseLine_LT."Description 2" := CopyStr(StrSubstNo(DiffItemTxt, Item_LT."No. 2", RcptDiffBuffer_PT.Colour, RcptDiffBuffer_PT."Colour Description", RcptDiffBuffer_PT.Size), 51, 100);

                    end else begin
                        PurchaseLine_LT.Description := CopyStr(StrSubstNo(DiffItem2Txt, Item_LT."No. 2", RcptDiffBuffer_PT.Colour, RcptDiffBuffer_PT."Colour Description", RcptDiffBuffer_PT.Size), 1, 50);
                        PurchaseLine_LT."Description 2" := CopyStr(StrSubstNo(DiffItem2Txt, Item_LT."No. 2", RcptDiffBuffer_PT.Colour, RcptDiffBuffer_PT."Colour Description", RcptDiffBuffer_PT.Size), 51, 100);
                    end;

                    if xOrderNo_L <> RcptDiffBuffer_PT."Order No." then begin
                        TempRcptDiffBuffer_LTT.Reset();
                        TempRcptDiffBuffer_LTT.CopyFilters(RcptDiffBuffer_PT);
                        TempRcptDiffBuffer_LTT.SetRange("Order No.", RcptDiffBuffer_PT."Order No.");
                        if TempRcptDiffBuffer_LTT.Find('-') then
                            repeat
                                // Rechnungszeile holen
                                // TotalAmount_L += Round(-TempRcptDiffBuffer_LTT."Total Amount"); //ML THK 30.08.12

                                RcptDifferences_LT.LockTable();
                                RcptDifferences_LT.Get(TempRcptDiffBuffer_LTT."Diff. Entry No.");
                                RcptDifferences_LT."Purch. Credit Memo Created" := true;
                                RcptDifferences_LT."Purch. Credit Memo No." := PurchaseHeader_LT."No.";

                                RcptDifferences_LT.Finished := true;
                                RcptDifferences_LT.Modify();
                            until TempRcptDiffBuffer_LTT.Next() = 0;
                    end;

                    PurchaseLine_LT.Validate(Quantity, -RcptDiffBuffer_PT."Total Difference");
                    PurchaseLine_LT.Validate("Direct Unit Cost", Abs(Round(RcptDiffBuffer_PT."Total Amount" / RcptDiffBuffer_PT."Total Difference", 0.01)));

                    // Artikelfelder füllen....
                    PurchaseLine_LT."BET FN No 2" := Item_LT."No. 2";
                    PurchaseLine_LT."Description 2" := Item_LT.Description;
                    PurchaseLine_LT."BET FN Size Run" := RcptDiffBuffer_PT."Size Run";
                    PurchaseLine_LT."BET FN Size" := RcptDiffBuffer_PT.Size;
                    PurchaseLine_LT."BET FN Colour" := RcptDiffBuffer_PT.Colour;
                    PurchaseLine_LT."BET FN Colour Description" := RcptDiffBuffer_PT."Colour Description";

                    PurchaseLine_LT.Modify();

                    xOrderNo_L := RcptDiffBuffer_PT."Order No.";
                    xBuyFrom_L := RcptDiffBuffer_PT."Buy-From Vendor No.";
                    xPayTo_L := RcptDiffBuffer_PT."Pay-To Vendor No.";
                    xCurrency_L := RcptDiffBuffer_PT."Currency Code";
                    xCurrFactor_L := RcptDiffBuffer_PT."Currency Factor";
                end;
                Counter_L += 1;
                DialogMgt_LC.UpdateDialog(0);
            until RcptDiffBuffer_PT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;

        //Zeilen abschließen
        RcptDiffBuffer_PT.Reset();
        RcptDiffBuffer_PT.SetCurrentKey("Buy-From Vendor No.", "Pay-To Vendor No.");
        RcptDiffBuffer_PT.SetRange(Finished, true);
        RcptDiffBuffer_PT.SetRange("Cr. Memo Created", false);
        RcptDiffBuffer_PT.SetRange("Create Cr. Memo", false);
        RcptDiffBuffer_PT.SetFilter("Item No.", '<>%1', '');
        if RcptDiffBuffer_PT.Find('-') then begin
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(RcptDiffBuffer_PT.Count(), CreateCreditMemosTxt);
            Counter_L := 0;

            repeat
                RcptDifferences_LT.LockTable();
                RcptDifferences_LT.Get(RcptDiffBuffer_PT."Diff. Entry No.");
                if not RcptDifferences_LT.Finished then begin
                    RcptDifferences_LT.Finished := true;
                    RcptDifferences_LT.Modify();
                end;

                Counter_L += 1;
                DialogMgt_LC.UpdateDialog(0);
            until RcptDiffBuffer_PT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;

        RcptDiffBuffer_PT.Reset();
        if RcptDiffBuffer_PT.Find('-') then;
    end;

    local procedure InputDialog(LabelCaption: Text) RetVal: Text
    var
        InputConstTxt: Label '#1########', Comment = '#1';
        InputDia: Dialog;
    // InputDefaultText: Text[250];
    begin
        RetVal := '';
        InputDia.Open(LabelCaption + InputConstTxt, RetVal);
        // Input() method deprecated since NAV2013!
        // if InputDia.Input(1) = 0 then //ESC bzw. Abbrechen
        //     RetVal := '';
        InputDia.Close();
        exit;
    end;
}

