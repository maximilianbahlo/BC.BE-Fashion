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
        area(content)
        {
            group(Allgemein)
            {
                Caption = 'Allgemein';
                field("Sort Order"; SortOrder_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sort Order.';
                    Caption = 'Sort Order';
                    OptionCaption = ' ,Location';

                    trigger OnValidate()
                    begin
                        SetSortOrder();
                    end;
                }
                field("Starting Level"; StartingLevel_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Starting Level.';
                    Caption = 'Starting Point';
                    OptionCaption = ' ,Division,Main Waregroup,Item Category,Item';

                    trigger OnValidate()
                    begin
                        if (xStartingLevel_G <> StartingLevel_G) then
                            if Confirm(RecalculatePhysInvtDevianceQst, true) then
                                CallCalcFunctionFast();
                        xStartingLevel_G := StartingLevel_G;
                    end;
                }
                field(SourceTypeCol; SourceType_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the SourceTypeCol.';
                    Caption = 'Document Type';

                    trigger OnValidate()
                    begin
                        if (xSourceType_G <> SourceType_G) then
                            if Confirm(RecalculatePhysInvtDevianceQst, true) then
                                CallCalcFunctionFast();
                        xStartingLevel_G := StartingLevel_G;
                    end;
                }
                field("Document Filter"; DocumentFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Filter.';
                    Caption = 'Document Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        PhysInventoryOrderHeader_LT: Record "Phys. Invt. Order Header";
                        PstdPhysInvtOrderHdr_LT: Record "Pstd. Phys. Invt. Order Hdr";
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
                            if Confirm(RecalculatePhysInvtDevianceQst, true) then
                                CallCalcFunctionFast();
                        xDocumentFilter_G := DocumentFilter_G;
                    end;

                    trigger OnValidate()
                    begin
                        if (xDocumentFilter_G <> DocumentFilter_G) then
                            if Confirm(RecalculatePhysInvtDevianceQst, true) then
                                CallCalcFunctionFast();
                        xDocumentFilter_G := DocumentFilter_G;
                    end;
                }
                field("Location Filter"; LocationFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Filter.';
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Filter.';
                    Caption = 'Item Category Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemCategory_LT: Record "Item Category";
                    begin
                        ItemCategory_LT.Reset();
                        if Page.RunModal(0, ItemCategory_LT) = Action::LookupOK then
                            if StrLen(TempTempPhysInventoryDeviance_GTT."Item Category Filter") > 0 then
                                TempTempPhysInventoryDeviance_GTT."Item Category Filter" := TempTempPhysInventoryDeviance_GTT."Item Category Filter" + '|' + ItemCategory_LT.Code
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. Filter.';
                    Caption = 'Item Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Item_LT: Record Item;
                    begin
                        Item_LT.Reset();
                        if Page.RunModal(0, Item_LT) = Action::LookupOK then
                            if StrLen(TempTempPhysInventoryDeviance_GTT."Item No. Filter") > 0 then
                                TempTempPhysInventoryDeviance_GTT."Item No. Filter" := TempTempPhysInventoryDeviance_GTT."Item No. Filter" + '|' + Item_LT."No."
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.2 Filter.';
                    Caption = 'Item No. 2 Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Item_LT: Record Item;
                    begin
                        Item_LT.Reset();
                        if Page.RunModal(0, Item_LT) = Action::LookupOK then
                            if StrLen(TempTempPhysInventoryDeviance_GTT."Item No.2 Filter") > 0 then
                                TempTempPhysInventoryDeviance_GTT."Item No.2 Filter" := TempTempPhysInventoryDeviance_GTT."Item No.2 Filter" + '|' + Item_LT."No. 2"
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Date Filter.';
                    Caption = 'Date Filter Inventory';
                }
                field("Level Filter"; LevelFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Level Filter.';
                    Caption = 'Filter Level';
                    OptionCaption = ' ,Division,Main Waregroup,Item Category,Item';

                    trigger OnValidate()
                    begin
                        SetDifferenceFilter();
                        CurrPage.Update();
                    end;
                }
                field("Difference Quantity"; DifferenceQuantity_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference Quantity.';
                    Caption = 'Filter Quantity';
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 0:5;

                    trigger OnValidate()
                    begin
                        SetDifferenceFilter();
                        CurrPage.Update();
                    end;
                }
                field("Difference Value"; DifferenceValue_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference Value.';
                    Caption = 'Filter Amount';
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 2:5;

                    trigger OnValidate()
                    begin
                        SetDifferenceFilter();
                        CurrPage.Update();
                    end;
                }
                field("Has Difference"; HasDifference_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Has Difference.';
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                    Visible = false;
                }
                field(Level; Rec.Level)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Level.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Source Type"; Rec."Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                }
                field("Source Doc. No"; Rec."Source Doc. No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Doc. No.';
                }
                field("Qty. Expected (Base)"; Rec."Qty. Expected (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Expected (Base).';
                    BlankZero = true;
                }
                field("Qty. Recorded (Base)"; Rec."Qty. Recorded (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Recorded (Base).';
                    BlankZero = true;
                }
                field(Deviance; Rec.Deviance)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Deviance.';
                    BlankZero = true;
                }
                field("Pos. Qty. (Base)"; Rec."Pos. Qty. (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Pos. Qty. (Base).';
                    BlankZero = true;
                }
                field("Neg. Qty. (Base)"; Rec."Neg. Qty. (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Neg. Qty. (Base).';
                    BlankZero = true;
                }
                field("Sales Quantity"; Rec."Sales Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Quantity.';
                    BlankZero = true;
                }
                field("Purchase Amount"; Rec."Purchase Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Amount.';
                    BlankZero = true;
                    Caption = 'Purchase Amount';
                }
                field(HasDifferenceCol; Rec."Has Difference")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the HasDifferenceCol.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Calculate Inventory Deviance")
            {
                ApplicationArea = All;
                Caption = 'Calculate Inventory Deviance';
                Tooltip = 'Calculate Inventory Deviance';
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
        area(navigation)
        {
            group(Item)
            {
                Caption = 'Item';
                action("Item Card")
                {
                    ApplicationArea = All;
                    Caption = 'Item Card';
                    Tooltip = 'Item Card';
                    Image = ViewPage;
                    Visible = false;
                    Enabled = false;
                    RunObject = Page "BET FN Model Card";
                    RunPageLink = "No." = field("Item No.");
                    ObsoleteState = Pending;
                    ObsoleteReason = '#21336 Pending removal - field will be removed in future updates';
                    ObsoleteTag = '21.3';
                }
                action("Item Card2")
                {
                    ApplicationArea = All;
                    Caption = 'Item Card';
                    Tooltip = 'Item Card';
                    Image = ViewPage;
                    RunObject = Page "BET FN Model Card";
                    RunPageLink = "No." = field("Item No.");
                }
            }
            group(Entries)
            {
                Caption = 'Entries';
                Image = Entries;
                action("Ledger E&ntries")
                {
                    ApplicationArea = All;
                    Caption = 'Ledger Entries';
                    ToolTip = 'Ledger Entries';
                    Image = ItemLedger;
                    RunObject = Page "Item Ledger Entries";
                    RunPageLink = "Item No." = field("Item No."),
                                  "Location Code" = field("Location Code");
                    RunPageView = sorting("Item No.");
                    ShortCutKey = 'Ctrl+F7';
                }
                action("&Value Entries")
                {
                    ApplicationArea = All;
                    Caption = 'Value Entries';
                    ToolTip = 'Value Entries';
                    Image = ValueLedger;
                    RunObject = Page "Value Entries";
                    RunPageLink = "Item No." = field("Item No."),
                                  "Location Code" = field("Location Code");
                    RunPageView = sorting("Item No.");
                }
                action("Stock Value Entry")
                {
                    ApplicationArea = All;
                    Caption = 'Stock Value Entry';
                    Tooltip = 'Stock Value Entry';
                    Image = CostLedger;
                    RunObject = Page "BET FN Stock Value Entries";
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
                }
#pragma warning restore AL0432
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        ShowShipmentsEnabled_G := ShowShipmentsEnabled();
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
        StartingLevel_G: Option "0","1","2","3","4","5";
        SourceType_G: Option " ",Inventurauftrag,"Geb. Inventurauftrag";
        xStartingLevel_G: Option " ",Artikelkategorie,Artikel;
        xSourceType_G: Option " ",Inventurauftrag,"Geb. Inventurauftrag";
        SortOrder_G: Option "0","1";
        LevelFilter_G: Option "0","1","2","3","4","5";
        LocationFilter_G: Text;
        DateFilter_G: Text;
        DocumentFilter_G: Text;
        xDocumentFilter_G: Text;
        DifferenceQuantity_G: Text;
        DifferenceValue_G: Text;
        HasDifference_G: Boolean;
        ShowShipmentsEnabled_G: Boolean;
        RecalculatePhysInvtDevianceQst: Label 'Do you want recalculate the Phys. Inventory Deviance?';

    procedure CallCalcFunctionFast()
    var
        CalcPhysInventoryDeviances_LC: Codeunit "BET FN Calc Phys Invt Devs";
    begin
        Clear(CalcPhysInventoryDeviances_LC);
        CalcPhysInventoryDeviances_LC.CalcFromTempInventoryDeviancePageFast(Rec, LocationFilter_G, DateFilter_G, SourceType_G, StartingLevel_G,
                                                                            DocumentFilter_G, TempTempPhysInventoryDeviance_GTT);

        SetDifferenceFilter();
    end;

    local procedure SetSourceTypeAndDoc(var PhysInventoryOrderHeader_PT: Record "Phys. Invt. Order Header"; var PstdPhysInvtOrderHdr_PT: Record "Pstd. Phys. Invt. Order Hdr"; SourceType_P: Option " ","Phys. Invt. Order","Post. Phys. Invt. Order")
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

