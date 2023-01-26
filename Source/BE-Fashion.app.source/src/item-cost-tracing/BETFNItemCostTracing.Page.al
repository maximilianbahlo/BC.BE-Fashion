/// <summary>
/// [item-cost-tracing]
/// Modules: 
/// </summary>
page 5407749 "BET FN Item Cost Tracing"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Item Cost Tracing';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Worksheet;
    SourceTable = "Average Cost Calc. Overview";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                Editable = false;
                FreezeColumn = "Item Ledger Entry No.";
                IndentationColumn = Rec.Level;
                IndentationControls = "Entry Type";
                ShowAsTree = true;
                field("Entry Type"; Rec."Entry Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry Type.';
                }
                field("Item Ledger Entry No."; Rec."Item Ledger Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Ledger Entry No.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item.Description"; Item.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item.Description.';
                    Caption = 'Item Description';
                    Visible = false;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Cost Amount (Actual)"; Rec."Cost Amount (Actual)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cost Amount (Actual).';
                }
                field("Cost Amount (Expected)"; Rec."Cost Amount (Expected)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cost Amount (Expected).';
                    Visible = false;
                }
                field("Traced Quantity"; Rec."BET FN Traced Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Traced Quantity.';
                }
                field("Traced Cost Amount (Actual)"; Rec."BET FN Traced Cost Amount Actl")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Traced Cost Amount (Actual).';
                }
                field("Traced Cost Amount (Expected)"; Rec."BET FN Traced Cost Amount Expd")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Traced Cost Amount (Expected).';
                    Visible = false;
                }
                field("Traced Ind. Cost Amt. (Act.)"; Rec."BET FN Traced Ind Cst Amt Actl")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Traced Ind. Cost Amt. (Act.).';
                    Visible = false;
                }
                field("Traced Ind. Cost Amt. (Exp.)"; Rec."BET FN Traced Ind Cst Amt Expd")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Traced Ind. Cost Amt. (Exp.).';
                    Visible = false;
                }
                field("Unit Cost"; UnitCost)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Cost.';
                    Caption = 'Unit Cost';
                    Visible = false;
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Type.';
                    Visible = false;
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                    Visible = false;
                }
                field("Document Line No."; Rec."Document Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Line No.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("Ledger E&ntries")
            {
                Caption = 'Ledger E&ntries';
                action("Item Ledger E&ntries")
                {
                    ApplicationArea = All;
                    Caption = 'Item Ledger E&ntries';
                    Tooltip = 'Item Ledger E&ntries';
                    Image = ItemLedger;
                    RunObject = Page "Item Ledger Entries";
                    RunPageLink = "Item No." = FIELD("Item No."),
                                  "Variant Code" = FIELD("Variant Code");
                    RunPageView = SORTING("Item No.");
                    ShortCutKey = 'Ctrl+F7';
                }
                action("&Value Entries")
                {
                    ApplicationArea = All;
                    Caption = '&Value Entries';
                    Tooltip = '&Value Entries';
                    Image = ValueLedger;
                    RunObject = Page "Value Entries";
                    RunPageLink = "Item Ledger Entry No." = FIELD("Item Ledger Entry No.");
                    RunPageView = SORTING("Item No.");
                }
                action("Average Cost Calc. Overview")
                {
                    ApplicationArea = All;
                    Caption = 'Average Cost Calc. Overview';
                    Tooltip = 'Average Cost Calc. Overview';
                    Image = Cost;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Process;

                    trigger OnAction()
                    var
                        Item: Record Item;
                        ShowAvgCalcItem: Codeunit "Show Avg. Calc. - Item";
                    begin
                        Item.Get(Rec."Item No.");
                        ShowAvgCalcItem.DrillDownAvgCostAdjmtPoint(Item);
                    end;
                }
            }
            group("&Application")
            {
                Caption = '&Application';
                Image = Apply;
                action("Applied E&ntries")
                {
                    ApplicationArea = All;
                    Caption = 'Applied E&ntries';
                    Tooltip = 'Applied E&ntries';
                    Image = Approve;

                    trigger OnAction()
                    begin
                        Codeunit.Run(Codeunit::"Show Applied Entries", Rec);
                    end;
                }
                action("Application Worksheet")
                {
                    ApplicationArea = All;
                    Caption = 'Application Worksheet';
                    Tooltip = 'Application Worksheet';
                    Image = ApplicationWorksheet;

                    trigger OnAction()
                    var
                        ItemLedgEntry: Record "Item Ledger Entry";
                        Worksheet: Page "Application Worksheet";
                    begin
                        Clear(Worksheet);
                        ItemLedgEntry.Get(Rec."Item Ledger Entry No.");
                        Worksheet.SetRecordToShow(ItemLedgEntry);
                        Worksheet.Run();
                    end;
                }
            }
            group(Debug)
            {
                Caption = 'Debug';
            }
            action("&Navigate")
            {
                ApplicationArea = All;
                Caption = '&Navigate';
                Tooltip = '&Navigate';
                Image = Navigate;

                trigger OnAction()
                var
                    Navigate: Page Navigate;
                begin
                    Navigate.SetDoc(Rec."Posting Date", Rec."Document No.");
                    Navigate.Run();
                end;
            }
            action(Statistics)
            {
                ApplicationArea = All;
                Caption = 'Statistics';
                Tooltip = 'Statistics';
                Image = Statistics;
                ShortCutKey = 'F7';

                trigger OnAction()
                var
                    Item: Record Item;
                    ItemStatistics: Page "Item Statistics";
                begin
                    Item.Get(Rec."Item No.");
                    ItemStatistics.SetItem(Item);
                    ItemStatistics.RunModal();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Item Ledger E&ntries_Promoted"; "Item Ledger E&ntries")
                {
                }
                actionref("&Value Entries_Promoted"; "&Value Entries")
                {
                }
                actionref("&Navigate_Promoted"; "&Navigate")
                {
                }
                actionref(Statistics_Promoted; Statistics)
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Item.Get(Rec."Item No.");
        UnitCost := 0;
        if Rec."BET FN Traced Quantity" <> 0 then
            UnitCost := (Rec."BET FN Traced Cost Amount Actl" + Rec."BET FN Traced Cost Amount Expd" + Rec."BET FN Traced Ind Cst Amt Actl" + Rec."BET FN Traced Ind Cst Amt Expd") / Rec."BET FN Traced Quantity";
    end;

    var
        Item: Record Item;
        UnitCost: Decimal;

    procedure CreateCostingTree(ItemLedgEntry: Record "Item Ledger Entry"; Level: Integer)
    var
        TempPrevItemLedgEntry: Record "Item Ledger Entry" temporary;
    begin
        AddAvgCostCalcLine(ItemLedgEntry, Level, Rec);

        if CollectItemLedgEntryInChain(ItemLedgEntry, TempPrevItemLedgEntry) then begin
            if TempPrevItemLedgEntry.FindSet() then
                repeat
                    CreateCostingTree(TempPrevItemLedgEntry, Level + 1);
                until TempPrevItemLedgEntry.Next() = 0;

            TempPrevItemLedgEntry.Reset();
            TempPrevItemLedgEntry.DeleteAll();
        end;
    end;

    procedure AddAvgCostCalcLine(ItemLedgEntry: Record "Item Ledger Entry"; NewLevel: Integer; var TempAvgCostCalcOverview: Record "Average Cost Calc. Overview" temporary)
    var
        TempAvgCostCalcOverview2: Record "Average Cost Calc. Overview" temporary;
        // TempPrevItemLedgEntry: Record "Item Ledger Entry" temporary;
        // TotalCostAmountActual: Decimal;
        // TotalCostAmountExpected: Decimal;
        // TotalIndirCostAmountActual: Decimal;
        // TotalIndirCostAmountExpected: Decimal;
        // TotalQuantity: Decimal;
        CostAmountActual: Decimal;
        CostAmountExpected: Decimal;
        IndirCostAmountActual: Decimal;
        IndirCostAmountExpected: Decimal;
    begin
        TempAvgCostCalcOverview2.Copy(TempAvgCostCalcOverview, true);

        if not TempAvgCostCalcOverview2.FindLast() then
            TempAvgCostCalcOverview2."Entry No." := 0;

        TempAvgCostCalcOverview.Init();
        TempAvgCostCalcOverview."Entry No." := TempAvgCostCalcOverview2."Entry No." + 10000;
        TempAvgCostCalcOverview.Level := NewLevel;

        TempAvgCostCalcOverview."Item Ledger Entry No." := ItemLedgEntry."Entry No.";
        TempAvgCostCalcOverview."Item No." := ItemLedgEntry."Item No.";
        TempAvgCostCalcOverview."Location Code" := ItemLedgEntry."Location Code";
        TempAvgCostCalcOverview."Variant Code" := ItemLedgEntry."Variant Code";
        TempAvgCostCalcOverview."Posting Date" := ItemLedgEntry."Posting Date";

        TempAvgCostCalcOverview.Quantity := ItemLedgEntry.Quantity;
        TempAvgCostCalcOverview."BET FN Traced Quantity" := ItemLedgEntry."Invoiced Quantity";

        if TempAvgCostCalcOverview."BET FN Traced Quantity" = 0 then
            TempAvgCostCalcOverview."BET FN Traced Quantity" := ItemLedgEntry.Quantity;

        ItemLedgEntry.CalcFields("Cost Amount (Actual)", "Cost Amount (Expected)");
        TempAvgCostCalcOverview."Cost Amount (Actual)" := ItemLedgEntry."Cost Amount (Actual)";
        TempAvgCostCalcOverview."Cost Amount (Expected)" := ItemLedgEntry."Cost Amount (Expected)";
        //if (Quantity <> "Traced Quantity") and CollectItemLedgEntryInChain(ItemLedgEntry,TempPrevItemLedgEntry) then begin
        //  TotalCostAmountActual := 0;
        //  TotalCostAmountExpected := 0;
        //  TotalQuantity := 0;
        //
        //  if TempPrevItemLedgEntry.FindSet() then
        //    repeat
        //      GetCostAmount(TempPrevItemLedgEntry,CostAmountActual,CostAmountExpected,IndirCostAmountActual,IndirCostAmountExpected);
        //      TotalQuantity := TotalQuantity + TempPrevItemLedgEntry.Quantity;
        //      TotalCostAmountActual := TotalCostAmountActual + CostAmountActual;
        //      TotalCostAmountExpected := TotalCostAmountExpected + CostAmountExpected;
        //      TotalIndirCostAmountActual := TotalIndirCostAmountActual + IndirCostAmountActual;
        //      TotalIndirCostAmountExpected := TotalIndirCostAmountExpected + IndirCostAmountExpected;
        //    until TempPrevItemLedgEntry.Next() = 0;
        //
        //  "Traced Cost Amount (Actual)" := TotalCostAmountActual / TotalQuantity * "Traced Quantity";
        //  "Traced Cost Amount (Expected)" := TotalCostAmountExpected / TotalQuantity * "Traced Quantity";
        //  "Traced Ind. Cost Amt. (Act.)" := TotalIndirCostAmountActual / TotalQuantity * "Traced Quantity";
        //  "Traced Ind. Cost Amt. (Exp.)" := TotalIndirCostAmountExpected / TotalQuantity * "Traced Quantity";
        //end else begin
        GetCostAmount(ItemLedgEntry, CostAmountActual, CostAmountExpected, IndirCostAmountActual, IndirCostAmountExpected);
        TempAvgCostCalcOverview."BET FN Traced Cost Amount Actl" := CostAmountActual / ItemLedgEntry.Quantity * TempAvgCostCalcOverview."BET FN Traced Quantity";
        TempAvgCostCalcOverview."BET FN Traced Cost Amount Expd" := CostAmountExpected / ItemLedgEntry.Quantity * TempAvgCostCalcOverview."BET FN Traced Quantity";
        TempAvgCostCalcOverview."BET FN Traced Ind Cst Amt Actl" := IndirCostAmountActual / ItemLedgEntry.Quantity * TempAvgCostCalcOverview."BET FN Traced Quantity";
        TempAvgCostCalcOverview."BET FN Traced Ind Cst Amt Expd" := IndirCostAmountExpected / ItemLedgEntry.Quantity * TempAvgCostCalcOverview."BET FN Traced Quantity";
        //end;
        TempAvgCostCalcOverview."Entry Type" := ItemLedgEntry."Entry Type";
        TempAvgCostCalcOverview."Document Type" := ItemLedgEntry."Document Type".AsInteger();
        TempAvgCostCalcOverview."Document No." := ItemLedgEntry."Document No.";
        TempAvgCostCalcOverview."Document Line No." := ItemLedgEntry."Document Line No.";

        TempAvgCostCalcOverview.Insert();

    end;

    procedure CollectItemLedgEntryInChain(ItemLedgEntry: Record "Item Ledger Entry"; var PrevItemLedgEntry: Record "Item Ledger Entry"): Boolean
    var
        ItemLedgEntry2: Record "Item Ledger Entry";
        ReturnValue: Boolean;
    begin
        ReturnValue := false;

        case ItemLedgEntry."Entry Type" of
            ItemLedgEntry."Entry Type"::"Positive Adjmt.", ItemLedgEntry."Entry Type"::Purchase:
                exit(false);
            ItemLedgEntry."Entry Type"::"Negative Adjmt.", ItemLedgEntry."Entry Type"::Sale,
            ItemLedgEntry."Entry Type"::Consumption, ItemLedgEntry."Entry Type"::"Assembly Consumption":
                begin
                    if ItemLedgEntry.Positive then
                        exit(false);

                    exit(AddItemLedgEntryInChain(ItemLedgEntry, PrevItemLedgEntry));
                end;
            ItemLedgEntry."Entry Type"::Transfer:
                exit(AddItemLedgEntryInChain(ItemLedgEntry, PrevItemLedgEntry));
            ItemLedgEntry."Entry Type"::Output:
                begin
                    ItemLedgEntry2.SetCurrentKey("Order Type", "Order No.", "Order Line No.", "Entry Type");
                    ItemLedgEntry2.SetRange("Order Type", ItemLedgEntry."Order Type");
                    ItemLedgEntry2.SetRange("Order No.", ItemLedgEntry."Order No.");
                    ItemLedgEntry2.SetRange("Entry Type", ItemLedgEntry2."Entry Type"::Consumption);

                    if ItemLedgEntry2.FindSet() then begin
                        repeat
                            PrevItemLedgEntry := ItemLedgEntry2;
                            PrevItemLedgEntry.Insert();
                        until ItemLedgEntry2.Next() = 0;

                        exit(true);
                    end;

                end;
            ItemLedgEntry."Entry Type"::"Assembly Output":
                begin
                    ItemLedgEntry2.SetCurrentKey("Order Type", "Order No.", "Order Line No.", "Entry Type");
                    ItemLedgEntry2.SetRange("Order Type", ItemLedgEntry."Order Type");
                    ItemLedgEntry2.SetRange("Order No.", ItemLedgEntry."Order No.");
                    ItemLedgEntry2.SetRange("Entry Type", ItemLedgEntry2."Entry Type"::"Assembly Consumption");

                    if ItemLedgEntry2.FindSet() then begin
                        repeat
                            PrevItemLedgEntry := ItemLedgEntry2;
                            PrevItemLedgEntry.Insert();
                        until ItemLedgEntry2.Next() = 0;

                        exit(true);
                    end;

                    exit(ReturnValue);
                end;
        end;

        exit(false);
    end;

    local procedure AddItemLedgEntryInChain(ItemLedgEntry: Record "Item Ledger Entry"; var ToItemLedgEntry: Record "Item Ledger Entry"): Boolean
    var
        ItemApplnEntry: Record "Item Application Entry";
        ReturnValue: Boolean;
    begin
        ReturnValue := false;

        if ItemLedgEntry.Positive then begin
            ItemApplnEntry.Reset();
            ItemApplnEntry.SetCurrentKey("Inbound Item Entry No.", "Outbound Item Entry No.", "Cost Application");
            ItemApplnEntry.SetRange("Inbound Item Entry No.", ItemLedgEntry."Entry No.");
            ItemApplnEntry.SetFilter("Outbound Item Entry No.", '<>%1&<>%2', ItemLedgEntry."Entry No.", 0);
            ItemApplnEntry.SetRange("Item Ledger Entry No.", ItemLedgEntry."Entry No.");
            if ItemApplnEntry.Find('-') then begin
                ReturnValue := true;
                repeat
                    ItemLedgEntry.Get(ItemApplnEntry."Outbound Item Entry No.");
                    ToItemLedgEntry := ItemLedgEntry;
                    ToItemLedgEntry."Invoiced Quantity" := -ItemApplnEntry.Quantity;
                    if ItemApplnEntry."Transferred-from Entry No." <> 0 then
                        ToItemLedgEntry."Applies-to Entry" := ItemApplnEntry."Transferred-from Entry No.";
                    ToItemLedgEntry.Insert();
                until ItemApplnEntry.Next() = 0;
            end;
        end else begin
            ItemApplnEntry.Reset();
            ItemApplnEntry.SetCurrentKey("Outbound Item Entry No.", "Item Ledger Entry No.", "Cost Application");
            ItemApplnEntry.SetRange("Outbound Item Entry No.", ItemLedgEntry."Entry No.");
            ItemApplnEntry.SetRange("Item Ledger Entry No.", ItemLedgEntry."Entry No.");
            if ItemLedgEntry."Applies-to Entry" <> 0 then
                ItemApplnEntry.SetRange("Inbound Item Entry No.", ItemLedgEntry."Applies-to Entry");
            if ItemApplnEntry.Find('-') then begin
                ReturnValue := true;
                repeat
                    ItemLedgEntry.Get(ItemApplnEntry."Inbound Item Entry No.");
                    ToItemLedgEntry := ItemLedgEntry;
                    ToItemLedgEntry."Invoiced Quantity" := -ItemApplnEntry.Quantity;
                    ToItemLedgEntry.Insert();
                until ItemApplnEntry.Next() = 0;
            end;
        end;


        exit(ReturnValue);
    end;

    procedure GetCostAmount(ItemLedgEntry: Record "Item Ledger Entry"; var CostAmountActual: Decimal; var CostAmountExpected: Decimal; var IndirectCostAmountActual: Decimal; var IndirectCostAmountExpected: Decimal)
    var
        ValueEntry: Record "Value Entry";
    begin
        CostAmountActual := 0;
        CostAmountExpected := 0;
        IndirectCostAmountActual := 0;
        IndirectCostAmountExpected := 0;

        ValueEntry.SetCurrentKey("Item Ledger Entry No.", "Entry Type");
        ValueEntry.SetRange("Item Ledger Entry No.", ItemLedgEntry."Entry No.");
        ValueEntry.SetFilter("Entry Type", '<>%1', ValueEntry."Entry Type"::"Indirect Cost");

        if ValueEntry.FindSet() then
            repeat
                CostAmountActual := CostAmountActual + ValueEntry."Cost Amount (Actual)";
                CostAmountExpected := CostAmountExpected + ValueEntry."Cost Amount (Expected)";
            until ValueEntry.Next() = 0;

        ValueEntry.SetRange("Entry Type", ValueEntry."Entry Type"::"Indirect Cost");

        if ValueEntry.FindSet() then
            repeat
                IndirectCostAmountActual := IndirectCostAmountActual + ValueEntry."Cost Amount (Actual)";
                IndirectCostAmountExpected := IndirectCostAmountExpected + ValueEntry."Cost Amount (Expected)";
            until ValueEntry.Next() = 0;
    end;

    procedure Initialize(ItemLedgEntry: Record "Item Ledger Entry")
    begin
        CreateCostingTree(ItemLedgEntry, 0);
    end;
}

