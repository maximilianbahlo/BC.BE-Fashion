/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
page 5407534 "BET FN Physical Inventory Devs"
{
    // beterna CLI 23.05.19 Upgrade BC140RTM: - Variablen auf neue Objekt-IDs gesetzt

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Temp. Phys. Inventory Deviances';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Worksheet;
    SourceTable = "BET FN Temporary Phys Invt Dev";
    SourceTableTemporary = true;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                Caption = 'Allgemein';
                field("Sort Order"; SortOrder_G)
                {
                    ToolTip = 'Specifies the Sort Order.';
                    Caption = 'Sort Order';
                    OptionCaption = ' ,Location';

                    trigger OnValidate()
                    begin
                        SetSortOrder();
                    end;
                }
                field("Starting Level"; StartingLevel_G)
                {
                    ToolTip = 'Specifies the Starting Level.';
                    Caption = 'Starting Point';
                    OptionCaption = ',Document,Division,Main Waregroup,Item Category,Item';

                    trigger OnValidate()
                    var
                        ConfirmManagement: Codeunit "Confirm Management";
                    begin
                        if (xStartingLevel_G <> StartingLevel_G) then
                            if ConfirmManagement.GetResponse(RecalculatePhysInvtDevianceQst, true) then
                                CallCalcFunctionFast();
                        xStartingLevel_G := StartingLevel_G;
                    end;
                }
                field(SourceTypeCol; SourceType_G)
                {
                    ToolTip = 'Specifies the SourceTypeCol.';
                    Caption = 'Document Type';
                    OptionCaption = ',Inventurauftrag,"Geb. Inventurauftrag';

                    trigger OnValidate()
                    var
                        ConfirmManagement: Codeunit "Confirm Management";
                    begin
                        if (xSourceType_G <> SourceType_G) then
                            if ConfirmManagement.GetResponse(RecalculatePhysInvtDevianceQst, true) then
                                CallCalcFunctionFast();
                        xStartingLevel_G := StartingLevel_G;
                    end;
                }
                field("Document Filter"; DocumentFilter_G)
                {
                    ToolTip = 'Specifies the Document Filter.';
                    Caption = 'Document Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        PhysInventoryOrderHeader_LT: Record "Phys. Invt. Order Header";
                        PstdPhysInvtOrderHdr_LT: Record "Pstd. Phys. Invt. Order Hdr";
                        ConfirmManagement: Codeunit "Confirm Management";
                    begin
                        if SourceType_G <> SourceType_G::" " then
                            if SourceType_G = SourceType_G::Inventurauftrag then begin
                                if Page.RunModal(0, PhysInventoryOrderHeader_LT) = Action::LookupOK then
                                    if StrLen(DocumentFilter_G) > 0 then
                                        DocumentFilter_G := DocumentFilter_G + '|' + PhysInventoryOrderHeader_LT."No."
                                    else
                                        DocumentFilter_G := PhysInventoryOrderHeader_LT."No.";
                            end else
                                if SourceType_G = SourceType_G::"Geb. Inventurauftrag" then
                                    if Page.RunModal(0, PstdPhysInvtOrderHdr_LT) = Action::LookupOK then
                                        if StrLen(DocumentFilter_G) > 0 then
                                            DocumentFilter_G := DocumentFilter_G + '|' + PstdPhysInvtOrderHdr_LT."No."
                                        else
                                            DocumentFilter_G := PstdPhysInvtOrderHdr_LT."No.";

                        if (xDocumentFilter_G <> DocumentFilter_G) then
                            if ConfirmManagement.GetResponse(RecalculatePhysInvtDevianceQst, true) then
                                CallCalcFunctionFast();
                        xDocumentFilter_G := DocumentFilter_G;
                    end;

                    trigger OnValidate()
                    var
                        ConfirmManagement: Codeunit "Confirm Management";
                    begin
                        if (xDocumentFilter_G <> DocumentFilter_G) then
                            if ConfirmManagement.GetResponse(RecalculatePhysInvtDevianceQst, true) then
                                CallCalcFunctionFast();
                        xDocumentFilter_G := DocumentFilter_G;
                    end;
                }
                field("Location Filter"; LocationFilter_G)
                {
                    ToolTip = 'Specifies the Location Filter.';
                    Caption = 'Location Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Location_LT: Record Location;
                    begin
                        Location_LT.Reset();
                        if Page.RunModal(0, Location_LT) = Action::LookupOK then
                            if StrLen(LocationFilter_G) > 0 then
                                LocationFilter_G := LocationFilter_G + '|' + Location_LT.Code
                            else
                                LocationFilter_G := Location_LT.Code;
                    end;
                }
                field("Item Category Filter"; TempTempPhysInventoryDeviance_GTT."Item Category Filter")
                {
                    ToolTip = 'Specifies the Item Category Filter.';
                    Caption = 'Item Category Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemCategory_LT: Record "Item Category";
                    begin
                        ItemCategory_LT.Reset();
                        if Page.RunModal(0, ItemCategory_LT) = Action::LookupOK then
                            if StrLen(TempTempPhysInventoryDeviance_GTT."Item Category Filter") > 0 then
                                TempTempPhysInventoryDeviance_GTT."Item Category Filter" := CopyStr(TempTempPhysInventoryDeviance_GTT."Item Category Filter" + '|' + ItemCategory_LT.Code, 1, 250)
                            else
                                TempTempPhysInventoryDeviance_GTT."Item Category Filter" := ItemCategory_LT.Code;

                        SetFlowFilters(Rec.FieldNo("Item Category Filter"), TempTempPhysInventoryDeviance_GTT."Item Category Filter");
                    end;

                    trigger OnValidate()
                    begin
                        SetFlowFilters(Rec.FieldNo("Item Category Filter"), TempTempPhysInventoryDeviance_GTT."Item Category Filter");
                    end;
                }
                field("Item No. Filter"; TempTempPhysInventoryDeviance_GTT."Item No. Filter")
                {
                    ToolTip = 'Specifies the Item No. Filter.';
                    Caption = 'Item Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Item_LT: Record Item;
                    begin
                        Item_LT.Reset();
                        if Page.RunModal(0, Item_LT) = Action::LookupOK then
                            if StrLen(TempTempPhysInventoryDeviance_GTT."Item No. Filter") > 0 then
                                TempTempPhysInventoryDeviance_GTT."Item No. Filter" := CopyStr(TempTempPhysInventoryDeviance_GTT."Item No. Filter" + '|' + Item_LT."No.", 1, 250)
                            else
                                TempTempPhysInventoryDeviance_GTT."Item No. Filter" := Item_LT."No.";

                        SetFlowFilters(Rec.FieldNo("Item No. Filter"), TempTempPhysInventoryDeviance_GTT."Item No. Filter");
                    end;

                    trigger OnValidate()
                    begin
                        SetFlowFilters(Rec.FieldNo("Item No. Filter"), TempTempPhysInventoryDeviance_GTT."Item No. Filter");
                    end;
                }
                field("Item No.2 Filter"; TempTempPhysInventoryDeviance_GTT."Item No.2 Filter")
                {
                    ToolTip = 'Specifies the Item No.2 Filter.';
                    Caption = 'Item No. 2 Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Item_LT: Record Item;
                    begin
                        Item_LT.Reset();
                        if Page.RunModal(0, Item_LT) = Action::LookupOK then
                            if StrLen(TempTempPhysInventoryDeviance_GTT."Item No.2 Filter") > 0 then
                                TempTempPhysInventoryDeviance_GTT."Item No.2 Filter" := CopyStr(TempTempPhysInventoryDeviance_GTT."Item No.2 Filter" + '|' + Item_LT."No. 2", 1, 250)
                            else
                                TempTempPhysInventoryDeviance_GTT."Item No.2 Filter" := Item_LT."No. 2";

                        SetFlowFilters(Rec.FieldNo("Item No.2 Filter"), TempTempPhysInventoryDeviance_GTT."Item No.2 Filter");
                    end;

                    trigger OnValidate()
                    begin
                        SetFlowFilters(Rec.FieldNo("Item No.2 Filter"), TempTempPhysInventoryDeviance_GTT."Item No.2 Filter");
                    end;
                }
                field("Date Filter"; DateFilter_G)
                {
                    ToolTip = 'Specifies the Date Filter.';
                    Caption = 'Date Filter Inventory';
                }
                field("Level Filter"; LevelFilter_G)
                {
                    ToolTip = 'Specifies the Level Filter.';
                    Caption = 'Filter Level';
                    OptionCaption = ',Document,Division,Main Waregroup,Item Category,Item';

                    trigger OnValidate()
                    begin
                        SetDifferenceFilter();
                        CurrPage.Update(false);
                    end;
                }
                field("Difference Quantity"; DifferenceQuantity_G)
                {
                    ToolTip = 'Specifies the Difference Quantity.';
                    Caption = 'Filter Quantity';
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 0:5;

                    trigger OnValidate()
                    begin
                        SetDifferenceFilter();
                        CurrPage.Update(false);
                    end;
                }
                field("Difference Value"; DifferenceValue_G)
                {
                    ToolTip = 'Specifies the Difference Value.';
                    Caption = 'Filter Amount';
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 2:5;

                    trigger OnValidate()
                    begin
                        SetDifferenceFilter();
                        CurrPage.Update(false);
                    end;
                }
                field("Has Difference"; HasDifference_G)
                {
                    ToolTip = 'Specifies the Has Difference.';
                    Caption = 'Show Differences';

                    trigger OnValidate()
                    begin
                        SetShowDifference();
                    end;
                }
            }
            repeater(Control5079214)
            {
                Editable = false;
                IndentationColumn = Rec.Indentation;
                ShowAsTree = true;
                ShowCaption = false;
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Variant Code.';
                    Visible = false;
                }
                field(Level; Rec.Level)
                {
                    ToolTip = 'Specifies the Level.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Source Type"; Rec."Source Type")
                {
                    ToolTip = 'Specifies the Source Type.';
                }
                field("Source Doc. No"; Rec."Source Doc. No")
                {
                    ToolTip = 'Specifies the Source Doc. No.';
                }
                field("Qty. Expected (Base)"; Rec."Qty. Expected (Base)")
                {
                    ToolTip = 'Specifies the Quantity Expected (Base).';
                    BlankZero = true;
                }
                field("Qty. Recorded (Base)"; Rec."Qty. Recorded (Base)")
                {
                    ToolTip = 'Specifies the Quantity Recorded (Base).';
                    BlankZero = true;
                }
                field(Deviance; Rec.Deviance)
                {
                    ToolTip = 'Specifies the Deviance.';
                    BlankZero = true;
                }
                field("Pos. Qty. (Base)"; Rec."Pos. Qty. (Base)")
                {
                    ToolTip = 'Specifies the Pos. Qty. (Base).';
                    BlankZero = true;
                }
                field("Neg. Qty. (Base)"; Rec."Neg. Qty. (Base)")
                {
                    ToolTip = 'Specifies the Neg. Qty. (Base).';
                    BlankZero = true;
                }
                field("Sales Quantity"; Rec."Sales Quantity")
                {
                    ToolTip = 'Specifies the Sales Quantity.';
                    BlankZero = true;
                }
                field("Purchase Amount"; Rec."Purchase Amount")
                {
                    ToolTip = 'Specifies the Purchase Amount.';
                    BlankZero = true;
                    Caption = 'Purchase Amount';
                }
                field(HasDifferenceCol; Rec."Has Difference")
                {
                    ToolTip = 'Specifies the HasDifferenceCol.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Calculate Inventory Deviance")
            {
                Caption = 'Calculate Inventory Deviance';
                ToolTip = 'Calculate Inventory Deviance';
                Image = Calculate;

                trigger OnAction()
                begin
                    CallCalcFunctionFast();

                    SetShowDifference();
                    SetSortOrder();
                end;
            }
            // action("Set Difference Filter")
            // {
            //    ApplicationArea = All;
            //     Caption = 'Set Difference Filter';
            //     Tooltip = 'Set Difference Filter';
            // }
        }
        area(Navigation)
        {
            group(Item)
            {
                Caption = 'Item';
                action("Item Card")
                {
                    Caption = 'Item Card';
                    ToolTip = 'Item Card';
                    Image = ViewPage;
                    Visible = false;
                    Enabled = false;
                    RunObject = page "BET FN Model Card";
                    RunPageLink = "No." = field("Item No.");
                    ObsoleteState = Pending;
                    ObsoleteReason = '#21336 Pending removal - field will be removed in future updates';
                    ObsoleteTag = '24.0';
                }
                action("Item Card2")
                {
                    Caption = 'Item Card';
                    ToolTip = 'Item Card';
                    Image = ViewPage;
                    RunObject = page "BET FN Model Card";
                    RunPageLink = "No." = field("Item No.");
                }
            }
            group(Entries)
            {
                Caption = 'Entries';
                Image = Entries;
                action("Ledger E&ntries")
                {
                    Caption = 'Ledger Entries';
                    ToolTip = 'Ledger Entries';
                    Image = ItemLedger;
                    RunObject = page "Item Ledger Entries";
                    RunPageLink = "Item No." = field("Item No."),
                                  "Location Code" = field("Location Code");
                    RunPageView = sorting("Item No.");
                    ShortcutKey = 'Ctrl+F7';
                }
                action("&Value Entries")
                {
                    Caption = 'Value Entries';
                    ToolTip = 'Value Entries';
                    Image = ValueLedger;
                    RunObject = page "Value Entries";
                    RunPageLink = "Item No." = field("Item No."),
                                  "Location Code" = field("Location Code");
                    RunPageView = sorting("Item No.");
                }
                action("Stock Value Entry")
                {
                    Caption = 'Stock Value Entry';
                    ToolTip = 'Stock Value Entry';
                    Image = CostLedger;
                    RunObject = page "BET FN Stock Value Entries";
                    RunPageLink = "Item No." = field("Item No."),
                                  "Location Code" = field("Location Code");
                    RunPageView = sorting("Item No.");
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Calculate Inventory Deviance_Promoted"; "Calculate Inventory Deviance")
                {
                }
#pragma warning disable AL0432
                actionref("Item Card_Promoted"; "Item Card")
                {
                    ObsoleteState = Pending;
                    ObsoleteTag = '24.0';
                    ObsoleteReason = 'Actions has been obsoleted';
                }
#pragma warning restore AL0432
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
#pragma warning disable AA0206
        ShowShipmentsEnabled_G := ShowShipmentsEnabled();
#pragma warning restore AA0206
    end;

    trigger OnOpenPage()
    begin
        TempTempPhysInventoryDeviance_GTT.DeleteAll();

        HasDifference_G := true;
        SetShowDifference();
    end;

    var
        TempTempPhysInventoryDeviance_GTT: Record "BET FN Temporary Phys Invt Dev" temporary;
        PhysInventoryOrderHeader_GT: Record "Phys. Invt. Order Header";
        PstdPhysInvtOrderHdr_GT: Record "Pstd. Phys. Invt. Order Hdr";
        HasDifference_G: Boolean;
        ShowShipmentsEnabled_G: Boolean;
        RecalculatePhysInvtDevianceQst: Label 'Do you want recalculate the Phys. Inventory Deviance?';
        SortOrder_G: Option "0","1";
        LevelFilter_G: Option "0","1","2","3","4","5";
        StartingLevel_G: Option "0","1","2","3","4","5";
        xStartingLevel_G: Option " ",Artikelkategorie,Artikel;
        SourceType_G: Option " ",Inventurauftrag,"Geb. Inventurauftrag";
        xSourceType_G: Option " ",Inventurauftrag,"Geb. Inventurauftrag";
        DateFilter_G: Text;
        DifferenceQuantity_G: Text;
        DifferenceValue_G: Text;
        DocumentFilter_G: Text;
        LocationFilter_G: Text;
        xDocumentFilter_G: Text;

    procedure CallCalcFunctionFast()
    var
        CalcPhysInventoryDeviances_LC: Codeunit "BET FN Calc Phys Invt Devs";
    begin
        Clear(CalcPhysInventoryDeviances_LC);
        CalcPhysInventoryDeviances_LC.CalcFromTempInventoryDeviancePageFast(Rec, LocationFilter_G, DateFilter_G, SourceType_G, StartingLevel_G,
                                                                            DocumentFilter_G, TempTempPhysInventoryDeviance_GTT);

        SetDifferenceFilter();
    end;

#pragma warning disable AA0228
    local procedure SetSourceTypeAndDoc(var PhysInventoryOrderHeader_PT: Record "Phys. Invt. Order Header"; var PstdPhysInvtOrderHdr_PT: Record "Pstd. Phys. Invt. Order Hdr"; SourceType_P: Option " ","Phys. Invt. Order","Post. Phys. Invt. Order")
#pragma warning restore AA0228
    begin
        PhysInventoryOrderHeader_GT := PhysInventoryOrderHeader_PT;
        PstdPhysInvtOrderHdr_GT := PstdPhysInvtOrderHdr_PT;
        SourceType_G := SourceType_P;
        if SourceType_P = SourceType_P::"Phys. Invt. Order" then begin
            LocationFilter_G := PhysInventoryOrderHeader_PT."Location Code";
            DocumentFilter_G := PhysInventoryOrderHeader_PT."No.";
            SourceType_G := SourceType_P;
        end else
            if SourceType_P = SourceType_P::"Post. Phys. Invt. Order" then begin
                LocationFilter_G := PstdPhysInvtOrderHdr_PT."Location Code";
                DocumentFilter_G := PstdPhysInvtOrderHdr_PT."No.";
                SourceType_G := SourceType_P;
            end;

        CallCalcFunctionFast();
    end;

    procedure SetSourceTypeAndDocFast(var PhysInventoryOrderHeader_PT: Record "Phys. Invt. Order Header"; var PstdPhysInvtOrderHdr_PT: Record "Pstd. Phys. Invt. Order Hdr"; SourceType_P: Option " ","Phys. Invt. Order","Post. Phys. Invt. Order")
    begin
        PhysInventoryOrderHeader_GT := PhysInventoryOrderHeader_PT;
        PstdPhysInvtOrderHdr_GT := PstdPhysInvtOrderHdr_PT;
        SourceType_G := SourceType_P;
        if SourceType_P = SourceType_P::"Phys. Invt. Order" then begin
            LocationFilter_G := PhysInventoryOrderHeader_PT."Location Code";
            DocumentFilter_G := PhysInventoryOrderHeader_PT."No.";
            SourceType_G := SourceType_P;
        end else
            if SourceType_P = SourceType_P::"Post. Phys. Invt. Order" then begin
                LocationFilter_G := PstdPhysInvtOrderHdr_PT."Location Code";
                DocumentFilter_G := PstdPhysInvtOrderHdr_PT."No.";
                SourceType_G := SourceType_P;
            end;

        CallCalcFunctionFast();
    end;

    procedure SetFlowFilters(FieldNo_P: Integer; FilterText_P: Text)
    var
        RecRef_LRR: RecordRef;
        FieldRef_LFR: FieldRef;
    begin
        RecRef_LRR.GetTable(TempTempPhysInventoryDeviance_GTT);
        FieldRef_LFR := RecRef_LRR.Field(FieldNo_P);
        FieldRef_LFR.SetFilter(FilterText_P);
        RecRef_LRR.SetTable(TempTempPhysInventoryDeviance_GTT);
    end;

    procedure SetShowDifference()
    begin
        if HasDifference_G then
            Rec.SetRange("Has Difference", true)
        else
            Rec.SetRange("Has Difference");

        CurrPage.Update(false);
    end;

    procedure SetSortOrder()
    begin
        case SortOrder_G of
            SortOrder_G::"0":
                Rec.SetCurrentKey("Source Type", "Source Doc. No", "Entry No.");
            SortOrder_G::"1":
                Rec.SetCurrentKey("Location Code");
        end;
        CurrPage.Update(false);
    end;

    procedure SetDifferenceFilter()
    begin
        if LevelFilter_G <> LevelFilter_G::"0" then begin
            Rec.SetRange(Level, LevelFilter_G);
            if DifferenceValue_G <> '' then
                Rec.SetFilter("Purchase Amount", DifferenceValue_G);
            // SetFilter("Purchase Amount",'>%1|<%2',Abs(DifferenceValue_G),-Abs(DifferenceValue_G));
            if DifferenceQuantity_G <> '' then
                Rec.SetFilter(Deviance, DifferenceQuantity_G);
            // SetFilter(Deviance,'>%1|<%2',Abs(DifferenceQuantity_G),-Abs(DifferenceQuantity_G));
        end else begin
            Rec.SetRange(Level);
            Rec.SetRange("Purchase Amount");
            Rec.SetRange(Deviance);
        end;
    end;

    procedure ShowShipmentsEnabled(): Boolean
    begin
        exit((Rec.Level in [Rec.Level::Item, Rec.Level::"Item Colour", Rec.Level::"Item Variant"]) and
             (Rec."Source Type" = Rec."Source Type"::"Phys. Invt. Order"));
    end;
}

