/// <summary>
/// [advice]
/// Modules: 
/// </summary>
table 5407691 "BET FN Receipt Difference Buf"
{

    Caption = 'Receipt Difference';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Receipt Difference" = rm,
                      tabledata "BET FN Receipt Difference Buf" = rimd,
                      tabledata "General Posting Setup" = r,
                      tabledata "Item" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Posted Whse. Receipt Header" = ri,
                      tabledata "Posted Whse. Receipt Line" = r,
                      tabledata "Purch. Inv. Header" = ri,
                      tabledata "Purch. Inv. Line" = r,
                      tabledata "Purchase Header" = rmi,
                      tabledata "Purchase Line" = rmi,
                      tabledata "Vendor" = r;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; Indentation; Integer)
        {
            Caption = 'Indentation';
        }
        field(3; "Buy-From Vendor No."; Code[20])
        {
            Caption = 'Buy-from Vendor No.';
            TableRelation = Vendor;
            ToolTip = 'Specifies the Buy-From Vendor No.';
        }
        field(4; "Pay-To Vendor No."; Code[20])
        {
            Caption = 'Pay-to Vendor No.';
            TableRelation = Vendor;
            ToolTip = 'Specifies the Pay-to Vendor No.';
        }
        field(5; "Order No."; Code[20])
        {
            Caption = 'Purchase Order No.';
            TableRelation = "Purchase Header"."No.";
            ToolTip = 'Specifies the Order No.';
        }
        field(6; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(7; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
        }
        field(8; "Item Description"; Text[100])
        {

            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Item Description.';
        }
        field(9; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(10; "Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(11; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(12; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(13; "Qty. Overshipment"; Decimal)
        {
            Caption = 'Qty. Overshipment';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the overshipment quantity.';
        }
        field(14; "Qty. Undershipment"; Decimal)
        {
            Caption = 'Qty. Undershipment';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the undershipment quantity.';
        }
        field(15; "Total Difference"; Decimal)
        {
            Caption = 'Total Difference';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Total Difference.';
        }
        field(16; "Cr. Memo Created"; Boolean)
        {
            Caption = 'Cr. Memo Created';
            ToolTip = 'Specifies if a Credit Memo is created.';
        }
        field(17; Finished; Boolean)
        {
            Caption = 'Finished';
            ToolTip = 'Specifies if the process is finished.';
        }
        field(18; "Create Cr. Memo"; Boolean)
        {
            Caption = 'Create Cr. Memo';
            ToolTip = 'Specifies if a Credit Memo will be created.';
        }
        field(19; "Diff. Entry No."; Integer)
        {
            Caption = 'Diff. Entry No.';
        }
        field(20; Invoiced; Boolean)
        {

            CalcFormula = exist("Purch. Inv. Line" where("Order No." = field("Order No."),
                                                          Type = const(Item),
                                                          "No." = field("Item No."),
                                                          "Variant Code" = field("Variant Code")));
            Caption = 'Invoiced';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies if the position is invoiced.';
        }
        field(21; "Total Amount"; Decimal)
        {
            Caption = 'Total Amount';
            ToolTip = 'Specifies the Total Amount.';
        }
        field(22; "Currency Factor"; Decimal)
        {
            Caption = 'Currency Factor';
        }
        field(23; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
        }
        field(24; "Buy-From Vendor Name"; Text[50])
        {
            Caption = 'Buy-From Vendor Name';
            ToolTip = 'Specifies the Buy-From Vendor Name.';
        }
        field(25; "Whse. Receipt Date"; Date)
        {
            Caption = 'Whse. Receipt Date';
            ToolTip = 'Specifies the Whse. Receipt Date.';
        }
        field(26; "Pay-To Vendor Name"; Text[50])
        {
            Caption = 'Pay-To Vendor Name';
            ToolTip = 'Specifies the Pay-to Vendor Name.';
        }
        field(27; "Item Ledger Entry No."; Integer)
        {
            Caption = 'Item Ledger Entry No.';
            TableRelation = "Item Ledger Entry";
            ToolTip = 'Specifies the Item Ledger Entry No.';
        }
        field(28; "Cost Amount (Actual)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Cost Amount (Actual)';
            Editable = false;
            ToolTip = 'Specifies the Cost Amount (Actual).';
        }
        field(29; "Total Amount (LCY)"; Decimal)
        {
            Caption = 'Total Amount (LCY)';
            ToolTip = 'Specifies the Total Amount (LCY).';
        }
        field(30; Comment; Text[100])
        {
            Caption = 'Comment';
        }
        field(1000; "Order No. Filter"; Code[20])
        {

            Caption = 'Order No. Filter';
            FieldClass = FlowFilter;
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
            ToolTip = 'Specifies the Order Filter.';
        }
        field(1001; "Buy-from Vendor No. Filter"; Code[20])
        {

            Caption = 'Buy-from Vendor No. Filter';
            FieldClass = FlowFilter;
            TableRelation = Vendor;
            ToolTip = 'Specifies the Buy-from Vendor No. Filter.';
        }
        field(1002; "Pay-to Vendor No. Filter"; Code[20])
        {

            Caption = 'Pay-to Vendor No. Filter';
            FieldClass = FlowFilter;
            TableRelation = Vendor;
            ToolTip = 'Specifies the Pay-to Vendor No. Filter.';
        }
        field(1003; "Item No. Filter"; Code[20])
        {

            Caption = 'Item No. Filter';
            FieldClass = FlowFilter;
            TableRelation = Item;
            ToolTip = 'Specifies the Item Filter.';
        }
        field(1004; "Date Filter"; Text[30])
        {

            Caption = 'Date Filter';
            FieldClass = FlowFilter;
            ToolTip = 'Specifies the Date Filter.';
        }
        field(1005; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            TableRelation = Item;
        }

    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
            MaintainSiftIndex = false;
        }
        key(Key2; "Buy-From Vendor No.", "Pay-To Vendor No.", "Currency Code", "Currency Factor")
        {
            MaintainSiftIndex = false;
            MaintainSqlIndex = false;
        }
    }

    fieldgroups
    {
    }

    var
        ShowFinished_G: Boolean;

    /// <summary>
    /// FillTempTable.
    /// </summary>
    /// <param name="RcptDiffBuffer_PT">VAR Record "BET FN Receipt Difference Buf".</param>
    procedure FillTempTable(var RcptDiffBuffer_PT: Record "BET FN Receipt Difference Buf")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        RcptDifferences2_LT: Record "BET FN Receipt Difference";
        RcptDifferences_LT: Record "BET FN Receipt Difference";
        RcptDiffBuffer_LT: Record "BET FN Receipt Difference Buf";
        ItemVariant_LT: Record "Item Variant";
        PostedWhseReceiptHeader_LT: Record "Posted Whse. Receipt Header";
        TempPostedWhseReceiptHeader_LTT: Record "Posted Whse. Receipt Header" temporary;
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        PurchInvLine_LT: Record "Purch. Inv. Line";
        Vendor_LT: Record Vendor;
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ShowFinished_L: Boolean;
        xOrderNo_L: Code[20];
        WhseReceiptDate_L: Date;
        Counter_L: Integer;
        NextEntryNo_L: Integer;
        ProcessDifferencePostingsTxt: Label 'Process Difference Postings';
        BuyFromName_L: Text[50];
        PayToName_L: Text[50];
        IsHandled: Boolean;
    begin
        OnBeforeFillTempTable(RcptDiffBuffer_PT, IsHandled);
        if IsHandled then
            exit;
        FashionSetup_LT.Get();

        ShowFinished_L := ShowFinished_G;

        RcptDiffBuffer_LT.Reset();
        RcptDiffBuffer_LT.CopyFilters(RcptDiffBuffer_PT);
        RcptDiffBuffer_PT.Reset();
        RcptDiffBuffer_PT.DeleteAll();
        RcptDiffBuffer_PT.CopyFilters(RcptDiffBuffer_LT);

        ShowFinished_G := ShowFinished_L;

        NextEntryNo_L := 1;
        WhseReceiptDate_L := 0D;
        xOrderNo_L := '';

        RcptDifferences_LT.Reset();
        RcptDifferences_LT.SetCurrentKey("Order No.", "Item No.", "Variant Code", "Entry Type", "Purch. Credit Memo No.");

        OnAfterSetCurrentkeyOnFillTempTable(RcptDifferences_LT, RcptDiffBuffer_PT);

        // Flowfilters
        RcptDifferences_LT.SetFilter("Buy-From Vendor No.", RcptDiffBuffer_PT.GetFilter("Buy-from Vendor No. Filter"));
        RcptDifferences_LT.SetFilter("Pay-To Vendor No.", RcptDiffBuffer_PT.GetFilter("Pay-to Vendor No. Filter"));
        RcptDifferences_LT.SetFilter("Order No.", RcptDiffBuffer_PT.GetFilter("Order No. Filter"));
        RcptDifferences_LT.SetFilter("Item No.", RcptDiffBuffer_PT.GetFilter("Item No. Filter"));
        RcptDifferences_LT.SetFilter("Posting Date", RcptDiffBuffer_PT.GetFilter("Date Filter"));

        if not ShowFinished_G then
            RcptDifferences_LT.SetRange(Finished, false);
        OnAfterSetFilterReceiptDifference(RcptDifferences_LT, RcptDiffBuffer_PT);

        if RcptDifferences_LT.FindSet() then begin
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(RcptDifferences_LT.Count(), ProcessDifferencePostingsTxt);
            Counter_L := 0;

            repeat
                Vendor_LT.Get(RcptDifferences_LT."Buy-From Vendor No.");
                BuyFromName_L := CopyStr(Vendor_LT.Name, 1, MaxStrLen(BuyFromName_L));
                Vendor_LT.Get(RcptDifferences_LT."Pay-To Vendor No.");
                PayToName_L := CopyStr(Vendor_LT.Name, 1, MaxStrLen(BuyFromName_L));
                // Letzte WE Datum merken , letzte?
                PostedWhseReceiptLine_LT.Reset();
                PostedWhseReceiptLine_LT.SetRange("BET FN Order No", RcptDifferences_LT."Order No.");
                OnAfterSetFilterPostedWhseReceipt(PostedWhseReceiptLine_LT, RcptDifferences_LT, RcptDiffBuffer_PT);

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
                            OnAfterFillTempPostedWhseReceipt(TempPostedWhseReceiptHeader_LTT, PostedWhseReceiptLine_LT, PostedWhseReceiptHeader_LT, RcptDifferences_LT, WhseReceiptDate_L);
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

                    OnAferSetFilterSumRcptDifferences(RcptDifferences2_LT, RcptDifferences_LT, RcptDiffBuffer_PT);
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
                            OnAfterSetFilterPurchInvLine(PurchInvLine_LT, RcptDifferences2_LT, RcptDifferences_LT, RcptDiffBuffer_PT);
                            if PurchInvLine_LT.FindFirst() then
                                RcptDiffBuffer_PT."Total Amount" += PurchInvLine_LT."Direct Unit Cost" * RcptDifferences2_LT."Correction Quantity";
                        until RcptDifferences2_LT.Next() = 0;

                    // Summe unterliefert
                    RcptDifferences2_LT.Reset();
                    RcptDifferences2_LT.SetCurrentKey("Order No.", "Item No.", "Variant Code", "Entry Type", "Purch. Credit Memo No.");
                    RcptDifferences2_LT.SetRange("Order No.", RcptDifferences_LT."Order No.");

                    case FashionSetup_LT."Advice Qty.Diff.Type" of
                        FashionSetup_LT."Advice Qty.Diff.Type"::"Pos./Neg. Adj.":
                            RcptDifferences2_LT.SetRange("Entry Type", RcptDifferences2_LT."Entry Type"::"Negative Adjmt.");
                        FashionSetup_LT."Advice Qty.Diff.Type"::Purchase:
                            RcptDifferences2_LT.SetRange("Entry Type", RcptDifferences2_LT."Entry Type"::Purchase);
                    end;

                    RcptDifferences2_LT.SetFilter("Correction Quantity", '<%1', 0);

                    RcptDifferences2_LT.SetFilter("Item No.", RcptDiffBuffer_PT.GetFilter("Item No. Filter"));
                    RcptDifferences2_LT.SetFilter("Posting Date", RcptDiffBuffer_PT.GetFilter("Date Filter"));

                    if not ShowFinished_G then
                        RcptDifferences2_LT.SetRange(Finished, false);
                    OnAferSetFilterSumRcptDifferences(RcptDifferences2_LT, RcptDifferences_LT, RcptDiffBuffer_PT);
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
                            OnAfterSetFilterPurchInvLine(PurchInvLine_LT, RcptDifferences2_LT, RcptDifferences_LT, RcptDiffBuffer_PT);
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
                    OnBeforeInserSumReceiptBuffer(RcptDiffBuffer_PT, RcptDifferences2_LT, RcptDifferences_LT);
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
                OnAfterSetFilterPurchInvLine(PurchInvLine_LT, RcptDifferences2_LT, RcptDifferences_LT, RcptDiffBuffer_PT);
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
                OnBeforeInserReceiptBuffer(RcptDiffBuffer_PT, RcptDifferences2_LT, RcptDifferences_LT, PurchInvLine_LT);
                RcptDiffBuffer_PT.Insert();

                Counter_L += 1;
                DialogMgt_LC.UpdateDialog(Counter_L);
            until RcptDifferences_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    /// <summary>
    /// SetShowFinished.
    /// </summary>
    /// <param name="Set_P">Boolean.</param>
    procedure SetShowFinished(Set_P: Boolean)
    begin
        ShowFinished_G := Set_P;
    end;

    /// <summary>
    /// CreateCreditMemoFromRcptDiff.
    /// </summary>
    /// <param name="RcptDiffBuffer_PT">VAR Record "BET FN Receipt Difference Buf".</param>
    /// <param name="PostingDate_P">Date.</param>
    procedure CreateCreditMemoFromRcptDiff(var RcptDiffBuffer_PT: Record "BET FN Receipt Difference Buf"; PostingDate_P: Date)
    var
        RcptDifferences_LT: Record "BET FN Receipt Difference";
        TempRcptDiffBuffer_LTT: Record "BET FN Receipt Difference Buf" temporary;
        GeneralPostingSetup_LT: Record "General Posting Setup";
        Item_LT: Record Item;
        PurchInvHeader_LT: Record "Purch. Inv. Header";
        TempPurchInvHeader_LTT: Record "Purch. Inv. Header" temporary;
        PurchInvLine_LT: Record "Purch. Inv. Line";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        Vendor_LT: Record Vendor;
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        xCurrency_L: Code[10];
        xBuyFrom_L: Code[20];
        xOrderNo_L: Code[20];
        xPayTo_L: Code[20];
        CredMemoPostingDate_L: Date;
        TotalAmount_L: Decimal;
        xCurrFactor_L: Decimal;
        NextLineNo_L: Integer;
        CreateCreditMemosTxt: Label 'Create Credit Memos';
        DiffItem2Txt: Label 'Diff. Item %1, Colour %2-%3 Size %4', Comment = '%1, %2, %3, %4';
        DiffItemTxt: Label 'Diff. Artikel %1, Farbe %2-%3 Größe %4', Comment = '%1, %2, %3, %4';
        DiffTxt: Label 'DIFF';
        IsHandled: Boolean;
    begin
        OnBeforeCreateCreditMemos(RcptDiffBuffer_PT, IsHandled);
        if IsHandled then
            exit;

        TempRcptDiffBuffer_LTT.Reset();
        TempRcptDiffBuffer_LTT.DeleteAll();
        TempRcptDiffBuffer_LTT.Copy(RcptDiffBuffer_PT, true);

        TempRcptDiffBuffer_LTT.Reset();
        TempRcptDiffBuffer_LTT.SetCurrentKey("Buy-From Vendor No.", "Pay-To Vendor No.");
        TempRcptDiffBuffer_LTT.SetRange("Create Cr. Memo", true);
        TempRcptDiffBuffer_LTT.SetFilter("Item No.", '<>%1', '');
        OnBeforeSetFilterReceiptBufferCreditMemo(TempRcptDiffBuffer_LTT, RcptDiffBuffer_PT);
        if TempRcptDiffBuffer_LTT.FindSet() then
            repeat
                PurchInvLine_LT.Reset();
                PurchInvLine_LT.SetCurrentKey("Order No.", "No.", "Variant Code", Type);
                PurchInvLine_LT.SetRange("Order No.", TempRcptDiffBuffer_LTT."Order No.");
                PurchInvLine_LT.SetRange(Type, PurchInvLine_LT.Type::Item);
                PurchInvLine_LT.SetFilter("No.", TempRcptDiffBuffer_LTT."Item No.");
                PurchInvLine_LT.SetFilter("Variant Code", TempRcptDiffBuffer_LTT."Variant Code");
                OnAfterSetFilterPurchInvLineCreditMemo(PurchInvLine_LT, TempRcptDiffBuffer_LTT, RcptDiffBuffer_PT);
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
                    OnBeforeModifyReceiptBufferCreditMemo(RcptDiffBuffer_PT, TempRcptDiffBuffer_LTT, PurchInvLine_LT, PurchInvHeader_LT);
                    RcptDiffBuffer_PT.Modify();
                end;
            until TempRcptDiffBuffer_LTT.Next() = 0;

        if PostingDate_P = 0D then
            CredMemoPostingDate_L := WorkDate()
        else
            CredMemoPostingDate_L := PostingDate_P;


        xPayTo_L := '';
        xBuyFrom_L := '';
        xCurrency_L := '';
        xCurrFactor_L := 0.0;
        xOrderNo_L := '';

        RcptDiffBuffer_PT.Reset();
        RcptDiffBuffer_PT.SetCurrentKey("Buy-From Vendor No.", "Pay-To Vendor No.", "Currency Code", "Currency Factor");
        RcptDiffBuffer_PT.SetRange("Create Cr. Memo", true);
        RcptDiffBuffer_PT.SetFilter("Item No.", '<>%1', '');
        OnBeforeReceiptDiffBufferCreditMemo(RcptDiffBuffer_PT);
        if RcptDiffBuffer_PT.Find('-') then begin
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(RcptDiffBuffer_PT.Count(), CreateCreditMemosTxt);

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
                        OnBeforeInsertPurchHeader(PurchaseHeader_LT, RcptDiffBuffer_PT);
                        PurchaseHeader_LT.Insert(true);

                        PurchaseHeader_LT.Validate("Buy-from Vendor No.", RcptDiffBuffer_PT."Buy-From Vendor No.");
                        PurchaseHeader_LT.Validate("Pay-to Vendor No.", RcptDiffBuffer_PT."Pay-To Vendor No.");

                        if RcptDiffBuffer_PT."Currency Code" <> '' then begin
                            PurchaseHeader_LT.Validate("Currency Code", RcptDiffBuffer_PT."Currency Code");
                            PurchaseHeader_LT.Validate("Currency Factor", RcptDiffBuffer_PT."Currency Factor");
                        end;
                        PurchaseHeader_LT."Vendor Cr. Memo No." := DiffTxt + '_' + RcptDiffBuffer_PT."Buy-From Vendor No." + '_' + Format(WorkDate(), 8, '<Year4><Month,2><Day,2>');
                        OnBeforeModifyPurchHeader(PurchaseHeader_LT, RcptDiffBuffer_PT);
                        PurchaseHeader_LT.Modify();
                    end;

                    Clear(TotalAmount_L);

                    OnBeforeInsertCreditMemoLine(PurchaseHeader_LT, RcptDiffBuffer_PT, NextLineNo_L);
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
                    OnAfterValidateNo(PurchaseLine_LT, PurchaseHeader_LT, RcptDiffBuffer_PT, Item_LT, Vendor_LT);
                    if PurchaseHeader_LT."Language Code" in ['', 'DEU'] then
                        PurchaseLine_LT.Description := CopyStr(StrSubstNo(DiffItemTxt, RcptDiffBuffer_PT."Order No.", Item_LT."No. 2", RcptDiffBuffer_PT.Colour, RcptDiffBuffer_PT.Size), 1, 50)
                    else
                        PurchaseLine_LT.Description := CopyStr(StrSubstNo(DiffItem2Txt, RcptDiffBuffer_PT."Order No.", Item_LT."No. 2", RcptDiffBuffer_PT.Colour, RcptDiffBuffer_PT.Size), 1, 50);

                    RcptDiffBuffer_PT.CalcFields("Colour Description");

                    if PurchaseHeader_LT."Language Code" in ['', 'DE'] then begin
                        PurchaseLine_LT.Description := CopyStr(StrSubstNo(DiffItemTxt, Item_LT."No. 2", RcptDiffBuffer_PT.Colour, RcptDiffBuffer_PT."Colour Description", RcptDiffBuffer_PT.Size), 1, 50);
                        PurchaseLine_LT."Description 2" := CopyStr(StrSubstNo(DiffItemTxt, Item_LT."No. 2", RcptDiffBuffer_PT.Colour, RcptDiffBuffer_PT."Colour Description", RcptDiffBuffer_PT.Size), 51, 50);

                    end else begin
                        PurchaseLine_LT.Description := CopyStr(StrSubstNo(DiffItem2Txt, Item_LT."No. 2", RcptDiffBuffer_PT.Colour, RcptDiffBuffer_PT."Colour Description", RcptDiffBuffer_PT.Size), 1, 50);
                        PurchaseLine_LT."Description 2" := CopyStr(StrSubstNo(DiffItem2Txt, Item_LT."No. 2", RcptDiffBuffer_PT.Colour, RcptDiffBuffer_PT."Colour Description", RcptDiffBuffer_PT.Size), 51, 50);
                    end;

                    if xOrderNo_L <> RcptDiffBuffer_PT."Order No." then begin
                        TempRcptDiffBuffer_LTT.Reset();
                        TempRcptDiffBuffer_LTT.CopyFilters(RcptDiffBuffer_PT);
                        TempRcptDiffBuffer_LTT.SetRange("Order No.", RcptDiffBuffer_PT."Order No.");
                        if TempRcptDiffBuffer_LTT.Find('-') then
                            repeat
                                // Rechnungszeile holen
                                // TotalAmount_L += Round(-TempRcptDiffBuffer_LTT."Total Amount"); //ML THK 30.08.12
                                RcptDifferences_LT.ReadIsolation := ReadIsolation::UpdLock;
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
                    PurchaseLine_LT."Description 2" := CopyStr(Item_LT.Description, 1, MaxStrLen(PurchaseLine_LT."Description 2"));
                    PurchaseLine_LT."BET FN Size Run" := RcptDiffBuffer_PT."Size Run";
                    PurchaseLine_LT."BET FN Size" := RcptDiffBuffer_PT.Size;
                    PurchaseLine_LT."BET FN Colour" := RcptDiffBuffer_PT.Colour;
                    PurchaseLine_LT."BET FN Colour Description" := RcptDiffBuffer_PT."Colour Description";
                    OnBeforeModifyPurchaseLine(PurchaseLine_LT, PurchaseHeader_LT, RcptDiffBuffer_PT, Item_LT);
                    PurchaseLine_LT.Modify();

                    xOrderNo_L := RcptDiffBuffer_PT."Order No.";
                    xBuyFrom_L := RcptDiffBuffer_PT."Buy-From Vendor No.";
                    xPayTo_L := RcptDiffBuffer_PT."Pay-To Vendor No.";
                    xCurrency_L := RcptDiffBuffer_PT."Currency Code";
                    xCurrFactor_L := RcptDiffBuffer_PT."Currency Factor";
                end;
                DialogMgt_LC.UpdateDialog(0);
            until RcptDiffBuffer_PT.Next() = 0;
            DialogMgt_LC.CloseDialog();
            OnAfterInsertPurchaseLines(RcptDiffBuffer_PT);
        end;

        //Zeilen abschließen
        RcptDiffBuffer_PT.Reset();
        RcptDiffBuffer_PT.SetCurrentKey("Buy-From Vendor No.", "Pay-To Vendor No.");
        RcptDiffBuffer_PT.SetRange(Finished, true);
        RcptDiffBuffer_PT.SetRange("Cr. Memo Created", false);
        RcptDiffBuffer_PT.SetRange("Create Cr. Memo", false);
        RcptDiffBuffer_PT.SetFilter("Item No.", '<>%1', '');
        OnBeforeReceiptDiffBufferCreditMemo(RcptDiffBuffer_PT);
        if RcptDiffBuffer_PT.Find('-') then begin
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(RcptDiffBuffer_PT.Count(), CreateCreditMemosTxt);

            repeat
                RcptDifferences_LT.ReadIsolation := RcptDifferences_LT.ReadIsolation::UpdLock;
                RcptDifferences_LT.Get(RcptDiffBuffer_PT."Diff. Entry No.");
                if not RcptDifferences_LT.Finished then begin
                    RcptDifferences_LT.Finished := true;
                    RcptDifferences_LT.Modify();
                end;

                DialogMgt_LC.UpdateDialog(0);
            until RcptDiffBuffer_PT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
        OnAfterCreateCreditMemos(RcptDiffBuffer_PT);
        RcptDiffBuffer_PT.Reset();
        if RcptDiffBuffer_PT.Find('-') then;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetFilterReceiptDifference(var BETFNReceiptDifference: Record "BET FN Receipt Difference"; var TempBETFNReceiptDifferenceBuf: Record "BET FN Receipt Difference Buf" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetCurrentkeyOnFillTempTable(var BETFNReceiptDifference: Record "BET FN Receipt Difference"; var TempBETFNReceiptDifferenceBuf: Record "BET FN Receipt Difference Buf" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetFilterPostedWhseReceipt(var PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; var BETFNReceiptDifference: Record "BET FN Receipt Difference"; var TempBETFNReceiptDifferenceBuf: Record "BET FN Receipt Difference Buf" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFillTempPostedWhseReceipt(var TempPostedWhseReceiptHeader: Record "Posted Whse. Receipt Header" temporary; var PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; var PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header"; var BETFNReceiptDifference: Record "BET FN Receipt Difference"; WhseReceiptDate: Date)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAferSetFilterSumRcptDifferences(var BETFNReceiptDifference2: Record "BET FN Receipt Difference"; var BETFNReceiptDifference: Record "BET FN Receipt Difference"; var TempBETFNReceiptDifferenceBuf: Record "BET FN Receipt Difference Buf" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetFilterPurchInvLine(var PurchInvLine: Record "Purch. Inv. Line"; var BETFNReceiptDifference2: Record "BET FN Receipt Difference"; var BETFNReceiptDifference: Record "BET FN Receipt Difference"; var TempBETFNReceiptDifferenceBuf: Record "BET FN Receipt Difference Buf" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInserSumReceiptBuffer(var TempBETFNReceiptDifferenceBuf: Record "BET FN Receipt Difference Buf" temporary; var BETFNReceiptDifference2: Record "BET FN Receipt Difference"; var BETFNReceiptDifference: Record "BET FN Receipt Difference")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFillTempTable(var TempBETFNReceiptDifferenceBuf: Record "BET FN Receipt Difference Buf" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInserReceiptBuffer(var TempBETFNReceiptDifferenceBuf: Record "BET FN Receipt Difference Buf" temporary; var BETFNReceiptDifference2: Record "BET FN Receipt Difference"; var BETFNReceiptDifference: Record "BET FN Receipt Difference"; var PurchInvLine: Record "Purch. Inv. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetFilterReceiptBufferCreditMemo(var TempBETFNReceiptDifferenceBuf: Record "BET FN Receipt Difference Buf" temporary; var BETFNReceiptDifferenceBuf: Record "BET FN Receipt Difference Buf")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetFilterPurchInvLineCreditMemo(var PurchInvLine: Record "Purch. Inv. Line"; var TempBETFNReceiptDifferenceBuf: Record "BET FN Receipt Difference Buf" temporary; var BETFNReceiptDifferenceBuf: Record "BET FN Receipt Difference Buf")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyReceiptBufferCreditMemo(var BETFNReceiptDifferenceBuf: Record "BET FN Receipt Difference Buf"; var TempBETFNReceiptDifferenceBuf: Record "BET FN Receipt Difference Buf" temporary; var PurchInvLine: Record "Purch. Inv. Line"; var PurchInvHeader: Record "Purch. Inv. Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeReceiptDiffBufferCreditMemo(var BETFNReceiptDifferenceBuf: Record "BET FN Receipt Difference Buf")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyPurchHeader(var PurchaseHeader: Record "Purchase Header"; var BETFNReceiptDifferenceBuf: Record "BET FN Receipt Difference Buf")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyPurchaseLine(var PurchaseLine: Record "Purchase Line"; var PurchaseHeader: Record "Purchase Header"; var BETFNReceiptDifferenceBuf: Record "BET FN Receipt Difference Buf"; Item: Record Item)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertPurchHeader(var PurchaseHeader: Record "Purchase Header"; var BETFNReceiptDifferenceBuf: Record "BET FN Receipt Difference Buf" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertCreditMemoLine(var PurchaseHeader: Record "Purchase Header"; var BETFNReceiptDifferenceBuf: Record "BET FN Receipt Difference Buf" temporary; var NextLineNo: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateCreditMemos(var BETFNReceiptDifferenceBuf: Record "BET FN Receipt Difference Buf")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateCreditMemos(var BETFNReceiptDifferenceBuf: Record "BET FN Receipt Difference Buf"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertPurchaseLines(var BETFNReceiptDifferenceBuf: Record "BET FN Receipt Difference Buf")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterValidateNo(var PurchaseLine: Record "Purchase Line"; var PurchaseHeader: Record "Purchase Header"; var BETFNReceiptDifferenceBuf: Record "BET FN Receipt Difference Buf"; Item: Record Item; Vendor: Record Vendor)
    begin
    end;

}

