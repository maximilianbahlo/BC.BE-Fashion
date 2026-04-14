/// <summary>
/// [wholesale-availability]
/// Modules: 
/// </summary>
page 5079307 "BET FN Whole Sale Availability"
{
    // Zeilenarten:
    // Size  := 0
    // Order := 1
    // Inventory := 2
    // Available := 3
    // To ship := 4
    // Remaining := 5
    // Price := 6
    // PurchOrder := 7
    // To pick := 8
    // Picked := 9
    // 

    ApplicationArea = All;
    Caption = 'Whole Sale Availability';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPlus;
    SourceTable = "BET FN Colours Assigned";
    UsageCategory = ReportsAndAnalysis;
    Extensible = true;
    Permissions = tabledata "BET FN Availability Date Buf" = rid,
                      tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Product Planning" = r,
                      tabledata "BET FN Season" = r,
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "BET FN Sizes Assigned" = r,
                      tabledata "BET FN Whole Sale Availability" = rmid,
                      tabledata "Customer" = r,
                      tabledata "Item" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Location" = r,
                      tabledata "Purchase Header" = r,
                      tabledata "Purchase Line" = r,
                      tabledata "Sales Header" = r,
                      tabledata "Sales Line" = r,
                      tabledata "Value Entry" = r,
                      tabledata "Vendor" = r,
                      tabledata "Warehouse Shipment Line" = r;

    layout
    {
        area(Content)
        {
            group(Settings)
            {
                Caption = 'Settings';
                field(ItemNoFilterCtrl; ItemNoFilter)
                {
                    Caption = 'Item No. Filter';
                    ToolTip = 'Specifies the Item No. Filter.';
                    ShowMandatory = true;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemList: Page "Item List";
                    begin
                        ItemList.LookupMode := true;
                        if ItemList.RunModal() = Action::LookupOK then
                            Text := ItemList.GetSelectionFilter()
                        else
                            exit(false);

                        exit(true);
                    end;

                    trigger OnValidate()
                    begin
                        ItemNoFilterOnAfterValidate();
                    end;
                }
                field(ItemNo2FilterCtrl; ItemNo2Filter)
                {
                    Caption = 'Item No. 2 Filter';
                    ToolTip = 'Specifies the Item No. 2 Filter.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemLookup: Page "Item Lookup";
                    begin
                        ItemLookup.LookupMode(true);
                        if ItemLookup.RunModal() = Action::LookupOK then
                            Text := ItemLookup.BETFN_GetSelectionFilterItemNo2()
                        else
                            exit(false);

                        exit(true);
                    end;

                    trigger OnValidate()
                    begin
                        ItemNo2FilterOnAfterValidate();
                    end;
                }
                field(ItemColourCtrl; ItemColour_G)
                {
                    Caption = 'Item Colour';
                    ToolTip = 'Specifies the Item Colour.';
                    ShowMandatory = true;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ColoursAssigned_LT: Record "BET FN Colours Assigned";
                    begin
                        if ItemNoFilter <> '' then
                            ColoursAssigned_LT.SetRange("Item No.", ItemNoFilter);
                        if Page.RunModal(0, ColoursAssigned_LT) = Action::LookupOK then
                            ItemColour_G := ColoursAssigned_LT."Colour Code";

                        ItemColourFilterOnAfterValidate();
                    end;

                    trigger OnValidate()
                    begin
                        ItemColourFilterOnAfterValidate();
                    end;
                }
                field("Current Season"; CurrentSeason_G)
                {
                    Caption = 'Current Sales Season';
                    ToolTip = 'Specifies the Current Sales Season.';
                    Importance = Promoted;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Season_LT: Record "BET FN Season";
                    begin
                        Season_LT.Reset();
                        if Page.RunModal(0, Season_LT) = Action::LookupOK then begin
                            CurrentSeason_G := Season_LT.Code;
                            Calculate();
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        CurrentSeasonGOnAfterValidate();
                    end;
                }
                field("Location Filter"; LocationFilter_G)
                {
                    Caption = 'Location Filter';
                    ToolTip = 'Specifies the Location Filter.';
                    Importance = Promoted;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Location_LT: Record Location;
                    begin
                        if Page.RunModal(0, Location_LT) = Action::LookupOK then begin
                            LocationFilter_G := Location_LT.Code;
                            CheckLocationCode_G := LocationFilter_G;
                        end;
                        SetCompany();
                    end;

                    trigger OnValidate()
                    begin
                        if LocationFilter_G <> '' then
                            CheckLocationCode_G := LocationFilter_G
                        else begin
                            FashionSetup_GT.TestField("Central Warehouse Retail");
                            CheckLocationCode_G := FashionSetup_GT."Central Warehouse Retail";
                            LocationFilter_G := CheckLocationCode_G;
                        end;
                        QtyLine_GT.DeleteAll();
                        SetCompany();
                        LocationFilterGOnAfterValidate();
                    end;
                }
                field("Analys Type"; AnalysType_G)
                {
                    ToolTip = 'Specifies the Type.';
                    Caption = 'Show';
                    OptionCaption = ',Inventory,Availability,Theor. Inventory,Sales Orders,Purchase Orders';

                    trigger OnValidate()
                    begin
                        if AnalysType_G = AnalysType_G::Order then
                            OrderAnalysTypeGOnValidate();
                        if AnalysType_G = AnalysType_G::SalesOrder then
                            SalesOrderAnalysTypeGOnValidat();
                        if AnalysType_G = AnalysType_G::TheoInventory then
                            TheoInventoryAnalysTypeGOnVali();
                        if AnalysType_G = AnalysType_G::Availability then
                            AvailabilityAnalysTypeGOnValid();
                        if AnalysType_G = AnalysType_G::Inventory then
                            InventoryAnalysTypeGOnValidate();
                    end;
                }
                field(MitPlanAnzeige; WithPlan_G)
                {
                    ToolTip = 'Specifiesif Plan is inclusive.';
                    Caption = 'Plan inclusive';
                    Enabled = MitPlanAnzeigeEnable;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        WithPlanGOnPush();
                    end;
                }
                field(NurNegativeWaehlen; OnlyNegat_G)
                {
                    ToolTip = 'Specifies if Only Negatives.';
                    Caption = 'Only Negative';
                    Enabled = NurNegativeWaehlenEnable;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        OnlyNegatGOnPush();
                    end;
                }
            }
            group("List Item assigned Colours")
            {
                Caption = 'List Item assigned Colours';
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#32253 Pending removal - repeater in ListPlus not allowed';
                ObsoleteTag = '26.5';
#pragma warning disable AW0008
                repeater("Assigned Colours")
#pragma warning restore AW0008
                {
                    Caption = 'Assigned Colours';
                    Editable = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#32253 Pending removal - repeater in ListPlus not allowed';
                    ObsoleteTag = '26.5';
                    field("Item No."; Rec."Item No.")
                    {
                        Caption = 'Item No.';
                        ObsoleteState = Pending;
                        ObsoleteReason = '#32253 Pending removal - repeater in ListPlus not allowed';
                        ObsoleteTag = '26.5';
                    }
                    field("Item Description"; Rec."Item Description")
                    {
                        Caption = 'Item Description';
                        ToolTip = 'Specifies the Item Description.';
                        ObsoleteState = Pending;
                        ObsoleteReason = '#32253 Pending removal - repeater in ListPlus not allowed';
                        ObsoleteTag = '26.5';
                    }
                    field("Colour Code"; Rec."Colour Code")
                    {
                        Caption = 'Colour Code';
                        ObsoleteState = Pending;
                        ObsoleteReason = '#32253 Pending removal - repeater in ListPlus not allowed';
                        ObsoleteTag = '26.5';
                    }
                    field("Colour Description"; Rec."Colour Description")
                    {
                        Caption = 'Colour Description';
                        ObsoleteState = Pending;
                        ObsoleteReason = '#32253 Pending removal - repeater in ListPlus not allowed';
                        ObsoleteTag = '26.5';
                    }
                    field("Statistic Colour Code"; Rec."Statistic Colour Code")
                    {
                        Caption = 'Statistic Colour Code';
                        ObsoleteState = Pending;
                        ObsoleteReason = '#32253 Pending removal - repeater in ListPlus not allowed';
                        ObsoleteTag = '26.5';
                    }
                }
            }
            part(Subform; "BET FN Whole Sale Avail Subp")
            {
                Caption = 'View';
                SubPageLink = "Item No." = field("Item No."),
                              Colour = field("Colour Code");
                SubPageView = sorting("User ID", "Source Type", "Item No.", "Size Run", Colour, "Line No.")
                              where("Source Type" = const("Master Record"),
                                    "Line Type" = filter(<> Size));
            }
        }
        area(FactBoxes)
        {
            part(Control1902175407; "BET FN Item Picture Part")
            {
                SubPageLink = "No." = field("Item No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("Item No."),
                              "Colour Code" = field("Colour Code");
            }
            part(Control66003; "BET FN Fashion Doc Prevw Part")
            {
                Provider = Subform;
                SubPageLink = "Source Table" = const(5079216),
                              "Source SystemId" = field(SystemId);
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Prev10)
            {
                Caption = 'Prev. Location';
                ToolTip = 'Prev. Location';
                Image = PreviousSet;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#32253 Pending removal - not working -> useless';
                ObsoleteTag = '24.2';
                trigger OnAction()
                begin
                    //GetNextLocation(1);  // 1=Rückwärts
                    Calculate();
                end;
            }
            action(Next10)
            {
                Caption = 'Next Location';
                ToolTip = 'Next Location';
                Image = NextSet;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#32253 Pending removal - not working -> useless';
                ObsoleteTag = '24.2';
                trigger OnAction()
                begin
                    //GetNextLocation(0);  // 0=Vorwärts
                    Calculate();
                end;
            }
            action(Calc)
            {
                Caption = 'Calculate Values';
                ToolTip = 'Calculate Values';
                Image = CalculateLines;

                trigger OnAction()
                begin
                    Calculate();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';
#pragma warning disable AL0432
                actionref(Prev10_Promoted; Prev10)
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#32253 Pending removal - not working -> useless';
                    ObsoleteTag = '24.2';
                }
                actionref(Next10_Promoted; Next10)
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#32253 Pending removal - not working -> useless';
                    ObsoleteTag = '24.2';
                }
#pragma warning restore AL0432
                actionref(Calc_Promoted; Calc)
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if not Item_GT.Get(Rec."Item No.") then
            Item_GT.Init();
    end;

    trigger OnClosePage()
    begin
        QtyLine_GT.Reset();
        QtyLine_GT.SetRange("Source Type", QtyLine_GT."Source Type"::"Master Record");
        QtyLine_GT.SetRange("User ID", UserId());
        QtyLine_GT.DeleteAll();
        QtyLine_GT.Reset();
    end;

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        WithPlan_G := true;

        QtyLine_GT.Reset();
        QtyLine_GT.SetRange("Source Type", QtyLine_GT."Source Type"::"Master Record");
        QtyLine_GT.SetRange("User ID", UserId());
        QtyLine_GT.DeleteAll();
        QtyLine_GT.Reset();

        BETFNHelpersSetup.GetFashionSetup(FashionSetup_GT);
        if FashionSetup_GT."Item Picture Level" = FashionSetup_GT."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;

        CurrentSeason_G := FashionSetup_GT."Current Sales Season";
        if LocationFilter_G <> '' then
            CheckLocationCode_G := LocationFilter_G
        else begin
            FashionSetup_GT.TestField("Central Warehouse Whole Sale");
            if CheckLocationCode_G = '' then
                CheckLocationCode_G := FashionSetup_GT."Central Warehouse Whole Sale";
            LocationFilter_G := FashionSetup_GT."Central Warehouse Whole Sale";
        end;

        SetCompany();

        AnalysType_G := AnalysType_G::Inventory;
    end;

    var
        TempAvailDateBuffer_GT: Record "BET FN Availability Date Buf" temporary;
        FashionSetup_GT: Record "BET FN Fashion Setup";
        SizeRunsAssi_GT: Record "BET FN Size Runs Assigned";
        SizesAssi_GT: Record "BET FN Sizes Assigned";
        QtyLine_GT: Record "BET FN Whole Sale Availability";
        Item2_Gt: Record Item;
        Item_GT: Record Item;
        MitPlanAnzeigeEnable: Boolean;
        NurNegativeWaehlenEnable: Boolean;
        OnlyNegat_G: Boolean;
        WithPlan_G: Boolean;
        BStr_G: array[40] of Code[10];
        CheckLocationCode_G: Code[10];
        CurrentSeason_G: Code[10];
        EmptyStr_G: array[40] of Code[10];
        FStr_G: array[40] of Code[10];
        G_G: array[40] of Code[10];
        PlanCode_G: Code[20];
        ItemColour_G: Code[35];
        ItemNo2Filter: Code[100];
        ItemNoFilter: Code[100];
        FromDate_G: Date;
        FullAvailFrom_G: Date;
        NextWeek_G: Date;
        ToDate_G: Date;
        A_G: array[40] of Decimal;
        AG_G: Decimal;
        aO_G: array[40] of Decimal;
        aOG_G: Decimal;
        B_G: array[40] of Decimal;
        BG_G: Decimal;
        F_G: array[40] of Decimal;
        L1_G: array[40] of Decimal;
        L2_G: array[40] of Decimal;
        L3_G: array[40] of Decimal;
        O_G: array[40] of Decimal;
        OG_G: Decimal;
        LineNo_G: Integer;
        NosOfSizes_G: Integer;
        CalcDateCurrWeekTxt: Label '<CW>';
        CalcDateMinusCurrWeekPlus1DayTxt: Label '<-CW+1D>';
        CalcDateMinusCurrWeekPlus2DaysTxt: Label '<-CW+2D>';
        CalcDateMinusCurrWeekPlus3DaysTxt: Label '<-CW+3D>';
        CalcDateMinusCurrWeekPlus4DaysTxt: Label '<-CW+4D>';
        CalcDateMinusCurrWeekPlus5DaysTxt: Label '<-CW+5D>';
        CalcDateMinusCurrWeekPlus6DaysTxt: Label '<-CW+6D>';
        CalcDateMinusCurrWeekTxt: Label '<-CW>';
        CompName_G: Text[30];
        LocationFilter_G: Code[10];

    protected var
        AnalysType_G: Option None,Inventory,Availability,TheoInventory,SalesOrder,"Order";

    procedure Calculate()
    var
        IsHandled: Boolean;
    begin
        if (ItemColour_G = '') or (ItemNoFilter = '') then
            exit;

        Rec.SetRange("Item No.", ItemNoFilter);
        Rec.SetRange("Colour Code", ItemColour_G);
        Rec.FindFirst();

        case AnalysType_G of   // nicht machen
            AnalysType_G::Inventory:
                begin
                    NurNegativeWaehlenEnable := false;
                    MitPlanAnzeigeEnable := false;
                    Changes();
                    CurrPage.Subform.Page.ShowColumn(0);
                end;
            AnalysType_G::Availability:
                begin
                    NurNegativeWaehlenEnable := false;
                    MitPlanAnzeigeEnable := true;
                    GetAvailability();
                    CurrPage.Subform.Page.ShowColumn(1);
                end;
            AnalysType_G::TheoInventory:
                begin
                    TheoreticalInventory();
                    NurNegativeWaehlenEnable := true;
                    MitPlanAnzeigeEnable := false;
                    CurrPage.Subform.Page.ShowColumn(2);
                end;
            AnalysType_G::SalesOrder:
                begin
                    NurNegativeWaehlenEnable := false;
                    MitPlanAnzeigeEnable := false;
                    Orders();
                    CurrPage.Subform.Page.ShowColumn(3);
                end;
            AnalysType_G::Order:
                begin
                    NurNegativeWaehlenEnable := false;
                    MitPlanAnzeigeEnable := false;
                    PurchOrders();
                    OnBeforeShowColumnOrder(IsHandled);
                    if IsHandled then
                        CurrPage.Subform.Page.ShowColumn(3)
                    else
                        CurrPage.Subform.Page.ShowColumn(4);
                end;
        end;
    end;

    procedure SetCompany()
    var
        Location_LT: Record Location;
    begin
        Location_LT.Get(CheckLocationCode_G);
        CompName_G := '';
    end;

    procedure SetItemNoFilter(ItemNo_P: Code[100])
    begin
        if ItemNo_P <> '' then
            ItemNoFilter := ItemNo_P;
    end;

    procedure SetItemColour(ItemColour_P: Code[35])
    begin
        if ItemColour_P <> '' then
            ItemColour_G := ItemColour_P;
    end;

    [Obsolete('#32253 Pending removal - useless ', '24.2')]
    procedure GetNextLocation(ForwardBack_P: Option Forward,Back)
    var
        Location_LT: Record Location;
    begin
    end;

    procedure GetAvailability()
    var
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        CalculateLbl: Label 'Calculate';
    begin
        QtyLine_GT.DeleteAll();
        FromDate_G := CalcDate(CalcDateMinusCurrWeekTxt, WorkDate());
        ToDate_G := CalcDate(CalcDateCurrWeekTxt, WorkDate());
        NextWeek_G := ToDate_G + 1;
        LineNo_G := 0;
        Item2_Gt.Get(Rec."Item No.");
        SizeRunsAssi_GT.SetCurrentKey("Item No.");
        SizeRunsAssi_GT.SetRange("Item No.", Item2_Gt."No.");
        FullAvailFrom_G := 0D;
        if SizeRunsAssi_GT.FindSet() then begin
            DialogMgt_LC.OpenDialog(SizeRunsAssi_GT.Count(), CalculateLbl);
            repeat
                GetSizeRun();
                PlanCode_G := '';
                if WithPlan_G then
                    GetAvailabilityDate();
                FillDateBufferWithOrderDate();
                CalculateInventory();
                CalculateAvailability();
                DeleteEmptyAvailLine();
                DialogMgt_LC.UpdateDialog(0);
            until SizeRunsAssi_GT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    procedure GetSizeRun()
    var
        ItemVariant_LT: Record "Item Variant";
        Cnt_L: Integer;
        SizesTxt: Label 'Sizes';
    begin
        // ist gewählter Größengang dem Artikel zugeordnet
        ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        ItemVariant_LT.SetRange("Item No.", Rec."Item No.");
        ItemVariant_LT.SetRange("BET FN Colour", Rec."Colour Code");
        ItemVariant_LT.SetRange("BET FN Size Run", SizeRunsAssi_GT."Size Run");
        Clear(G_G);
        SizesAssi_GT.SetCurrentKey("Size Run", Sequence, Size);
        SizesAssi_GT.SetRange("Size Run", SizeRunsAssi_GT."Size Run");
        Cnt_L := 1;
        if SizesAssi_GT.FindSet() then
            NosOfSizes_G := SizesAssi_GT.Count();
        repeat
            ItemVariant_LT.SetRange("BET FN Size", SizesAssi_GT.Size);
            if not ItemVariant_LT.IsEmpty() then begin
                G_G[Cnt_L] := SizesAssi_GT.Size;
                Cnt_L := Cnt_L + 1;
            end;
        until SizesAssi_GT.Next() = 0;
        if NosOfSizes_G = 0 then
            exit;
        CreateQtyLine(0, 0D, G_G, FromDate_G, ToDate_G, SizesTxt);  // Größen
    end;

    procedure GetAvailabilityDate()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        Planning_LT: Record "BET FN Product Planning";
    begin
        FashionSetup_LT.Get();
        FullAvailFrom_G := Planning_LT.FindProductPlan(
                         Rec."Item No.",                      // Artikel
                         Rec."Colour Code",                   // Farbe
                         Item2_Gt."Vendor No.",           // Lieferant
                         Item2_Gt."BET FN Division",               // Abteilung
                         Item2_Gt."Item Category Code",   // Warengruppe
                         CurrentSeason_G,
                         WorkDate(),                        // Auftragsdatum
                         PlanCode_G                         // Code der gefundenen Planung
                         );
        if FullAvailFrom_G <> 0D then
            FullAvailFrom_G := CalcDate(CalcDateMinusCurrWeekTxt, FullAvailFrom_G);
        if FullAvailFrom_G < NextWeek_G then
            FullAvailFrom_G := 0D;
    end;

    procedure FillDateBufferWithOrderDate()
    var
        PurchLine_LT: Record "Purchase Line";
    begin
        TempAvailDateBuffer_GT.DeleteAll();

        // 1. Aktuelle Order
        if CompName_G <> '' then
            PurchLine_LT.ChangeCompany(CompName_G);

        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document Type", Type, "No.", "BET FN Colour", "BET FN Size Run", "Expected Receipt Date");
        PurchLine_LT.SetRange("Document Type", PurchLine_LT."Document Type"::Order);
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
        PurchLine_LT.SetRange("No.", Item2_Gt."No.");
        PurchLine_LT.SetRange("BET FN Colour", Rec."Colour Code");
        PurchLine_LT.SetRange("BET FN Size Run", SizeRunsAssi_GT."Size Run");
        PurchLine_LT.SetFilter("Expected Receipt Date", '>%1', CalcDate(CalcDateCurrWeekTxt, WorkDate()));
        PurchLine_LT.SetFilter("Outstanding Quantity", '<>0');
        if PurchLine_LT.FindSet() then
            repeat
                if not TempAvailDateBuffer_GT.Get(CalcDate(CalcDateMinusCurrWeekTxt, PurchLine_LT."Expected Receipt Date")) then begin
                    TempAvailDateBuffer_GT.Init();
                    TempAvailDateBuffer_GT.Date := CalcDate(CalcDateMinusCurrWeekTxt, PurchLine_LT."Expected Receipt Date");
                    TempAvailDateBuffer_GT."Last of week" := CalcDate(CalcDateCurrWeekTxt, TempAvailDateBuffer_GT.Date);
                    TempAvailDateBuffer_GT."Calendar Week" := Date2DWY(TempAvailDateBuffer_GT.Date, 2);
                    TempAvailDateBuffer_GT.Monday := CalcDate(CalcDateMinusCurrWeekTxt, TempAvailDateBuffer_GT.Date);
                    TempAvailDateBuffer_GT.Tuesday := CalcDate(CalcDateMinusCurrWeekPlus1DayTxt, TempAvailDateBuffer_GT.Date);
                    TempAvailDateBuffer_GT.Wednesday := CalcDate(CalcDateMinusCurrWeekPlus2DaysTxt, TempAvailDateBuffer_GT.Date);
                    TempAvailDateBuffer_GT.Thursday := CalcDate(CalcDateMinusCurrWeekPlus3DaysTxt, TempAvailDateBuffer_GT.Date);
                    TempAvailDateBuffer_GT.Friday := CalcDate(CalcDateMinusCurrWeekPlus4DaysTxt, TempAvailDateBuffer_GT.Date);
                    TempAvailDateBuffer_GT.Saturday := CalcDate(CalcDateMinusCurrWeekPlus5DaysTxt, TempAvailDateBuffer_GT.Date);
                    TempAvailDateBuffer_GT.Sunday := CalcDate(CalcDateMinusCurrWeekPlus6DaysTxt, TempAvailDateBuffer_GT.Date);
                    TempAvailDateBuffer_GT.Description := 'OT ' + Format(PurchLine_LT."Expected Receipt Date");
                    if ((FullAvailFrom_G <> 0D) and (TempAvailDateBuffer_GT.Date < FullAvailFrom_G)) or
                      (FullAvailFrom_G = 0D)
                    then
                        TempAvailDateBuffer_GT.Insert();
                end;
            until PurchLine_LT.Next() = 0;

        // 2. Überfällige Order auf Ersten Tag der nächsten Woche stellen
        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document Type", Type, "No.", "BET FN Colour", "BET FN Size Run", "Expected Receipt Date");
        PurchLine_LT.SetRange("Document Type", PurchLine_LT."Document Type"::Order);
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
        PurchLine_LT.SetRange("No.", Item2_Gt."No.");
        PurchLine_LT.SetRange("BET FN Colour", Rec."Colour Code");
        PurchLine_LT.SetRange("BET FN Size Run", SizeRunsAssi_GT."Size Run");
        PurchLine_LT.SetFilter("Expected Receipt Date", '<=%1', CalcDate(CalcDateCurrWeekTxt, WorkDate()));
        PurchLine_LT.SetFilter("Outstanding Quantity", '<>0');
        if PurchLine_LT.FindFirst() then
            if not TempAvailDateBuffer_GT.Get(CalcDate(CalcDateCurrWeekTxt, WorkDate()) + 1) then begin
                TempAvailDateBuffer_GT.Init();
                TempAvailDateBuffer_GT.Date := CalcDate(CalcDateCurrWeekTxt, WorkDate()) + 1;
                TempAvailDateBuffer_GT."Last of week" := CalcDate(CalcDateCurrWeekTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT."Calendar Week" := Date2DWY(TempAvailDateBuffer_GT.Date, 2);
                TempAvailDateBuffer_GT.Monday := CalcDate(CalcDateMinusCurrWeekTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT.Tuesday := CalcDate(CalcDateMinusCurrWeekPlus1DayTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT.Wednesday := CalcDate(CalcDateMinusCurrWeekPlus2DaysTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT.Thursday := CalcDate(CalcDateMinusCurrWeekPlus3DaysTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT.Friday := CalcDate(CalcDateMinusCurrWeekPlus4DaysTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT.Saturday := CalcDate(CalcDateMinusCurrWeekPlus5DaysTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT.Sunday := CalcDate(CalcDateMinusCurrWeekPlus6DaysTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT.Description := 'ÜF ' + Format(PurchLine_LT."Expected Receipt Date");
                if ((FullAvailFrom_G <> 0D) and (TempAvailDateBuffer_GT.Date < FullAvailFrom_G)) or
                  (FullAvailFrom_G = 0D)
                then
                    TempAvailDateBuffer_GT.Insert();
            end;

        // 3. Planung
        if FullAvailFrom_G <> 0D then
            if not TempAvailDateBuffer_GT.Get(CalcDate(CalcDateMinusCurrWeekTxt, FullAvailFrom_G)) then begin
                TempAvailDateBuffer_GT.Init();
                TempAvailDateBuffer_GT.Date := CalcDate(CalcDateMinusCurrWeekTxt, FullAvailFrom_G);
                TempAvailDateBuffer_GT."Last of week" := CalcDate(CalcDateCurrWeekTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT."Calendar Week" := Date2DWY(TempAvailDateBuffer_GT.Date, 2);
                TempAvailDateBuffer_GT.Monday := CalcDate(CalcDateMinusCurrWeekTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT.Tuesday := CalcDate(CalcDateMinusCurrWeekPlus1DayTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT.Wednesday := CalcDate(CalcDateMinusCurrWeekPlus2DaysTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT.Thursday := CalcDate(CalcDateMinusCurrWeekPlus3DaysTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT.Friday := CalcDate(CalcDateMinusCurrWeekPlus4DaysTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT.Saturday := CalcDate(CalcDateMinusCurrWeekPlus5DaysTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT.Sunday := CalcDate(CalcDateMinusCurrWeekPlus6DaysTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT.Description := 'PL ' + PlanCode_G;
                TempAvailDateBuffer_GT.Insert();
            end;
    end;

    procedure CalculateInventory()
    var
        PurchaseLine_LT: Record "Purchase Line";
        SalesLine_LT: Record "Sales Line";
        ValueEntry_LT: Record "Value Entry";
        AvailCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
        FirstReceipt_L: Boolean;
        IsHandled: Boolean;
        NewCalculated_L: Boolean;
        DateFromLoc2_L: Date;
        DateFromLoc_L: Date;
        i_L: Integer;
        AvailableThisWeekTxt: Label 'Available this week';
        AvailableTxt: Label 'Available';
        InventoryTxt: Label 'Inventory';
        LatestAvailabilityTxt: Label 'Latest Availability';
        PlTxt: Label 'PL';
        InventoryLocationFilter_L: Text;
        PurchaseLocationFilter_L: Text;
        SalesLocationFilter_L: Text;
    begin
        Clear(F_G);
        Clear(B_G);
        Clear(O_G);
        Clear(aO_G);
        BG_G := 0;
        AG_G := 0;
        OG_G := 0;
        Clear(FStr_G);
        Clear(BStr_G);

        InventoryLocationFilter_L := CheckLocationCode_G;
        SalesLocationFilter_L := CheckLocationCode_G;
        PurchaseLocationFilter_L := CheckLocationCode_G;

        IsHandled := false;
        OnAfterGetPurchaseLocationFilterCalculateInventory(PurchaseLocationFilter_L, CheckLocationCode_G, IsHandled);

        if CompName_G <> '' then begin
            ValueEntry_LT.ChangeCompany(CompName_G);
            SalesLine_LT.ChangeCompany(CompName_G);
            PurchaseLine_LT.ChangeCompany(CompName_G);
        end;


        for i_L := 1 to NosOfSizes_G do begin

            // 1. Bestand (kein Datumsfilter)
            ValueEntry_LT.Reset();
            ValueEntry_LT.SetRange("Item No.", Item2_Gt."No.");
            ValueEntry_LT.SetRange("BET FN Size Run", SizeRunsAssi_GT."Size Run");
            ValueEntry_LT.SetRange("BET FN Colour", Rec."Colour Code");
            ValueEntry_LT.SetRange("BET FN Size", G_G[i_L]);
            ValueEntry_LT.SetFilter("Location Code", InventoryLocationFilter_L);

            IsHandled := false;
            OnCalculateInventoryBeforeCalcSumsOnValueEntry(ValueEntry_LT, B_G[i_L], IsHandled);
            if not IsHandled then begin
                ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");

                B_G[i_L] := ValueEntry_LT."Item Ledger Entry Quantity" -
                AvailCalcMgt_LC.GetAllocatedQuantity2(Item2_Gt."No.", Rec."Colour Code", SizeRunsAssi_GT."Size Run", G_G[i_L],
                    '', SalesLocationFilter_L, '');
            end;
            if B_G[i_L] <> 0 then
                BStr_G[i_L] := Format(B_G[i_L]);
            BG_G := BG_G + B_G[i_L];

            // 2. Verfallenen Orders in nächste Woche einordnen
            IsHandled := false;
            OnBeforeCalcOutDatedPurchOrdes(IsHandled);
            if not IsHandled then begin
                PurchaseLine_LT.Reset();
                PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
                PurchaseLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                PurchaseLine_LT.SetRange("No.", Item2_Gt."No.");
                PurchaseLine_LT.SetRange("BET FN Size Run", SizeRunsAssi_GT."Size Run");
                PurchaseLine_LT.SetRange("BET FN Colour", Rec."Colour Code");
                PurchaseLine_LT.SetRange("BET FN Size", G_G[i_L]);
                PurchaseLine_LT.SetFilter("Expected Receipt Date", '<=%1', ToDate_G);
                PurchaseLine_LT.SetFilter("Location Code", PurchaseLocationFilter_L);
                PurchaseLine_LT.CalcSums("Outstanding Qty. (Base)");
                aO_G[i_L] := PurchaseLine_LT."Outstanding Qty. (Base)";
                aOG_G := aOG_G + aO_G[i_L];
            end;
        end;

        if not TempAvailDateBuffer_GT.Find('-') then begin
            for i_L := 1 to NosOfSizes_G do begin
                SalesLine_LT.Reset();
                SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
                SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                SalesLine_LT.SetRange("No.", Item2_Gt."No.");
                SalesLine_LT.SetRange("BET FN Size Run", SizeRunsAssi_GT."Size Run");
                SalesLine_LT.SetRange("BET FN Colour", Rec."Colour Code");
                SalesLine_LT.SetRange("BET FN Size", G_G[i_L]);
                SalesLine_LT.SetFilter("Location Code", SalesLocationFilter_L);
                SalesLine_LT.CalcSums("Outstanding Qty. (Base)");

                A_G[i_L] := SalesLine_LT."Outstanding Qty. (Base)" +
                AvailCalcMgt_LC.GetQtyFromSalesLineMatrix2(Item2_Gt."No.", Rec."Colour Code", SizeRunsAssi_GT."Size Run", G_G[i_L],
                    '', '', SalesLocationFilter_L, '');

                AG_G := AG_G + A_G[i_L];
                // Verfügbarkeit ohne WE bzw. Planung
                F_G[i_L] := B_G[i_L] - A_G[i_L];
                if F_G[i_L] <> 0 then
                    FStr_G[i_L] := Format(F_G[i_L]);
            end;
            Clear(EmptyStr_G);
            CreateQtyLine(2, ToDate_G - 2, BStr_G, 0D, ToDate_G, InventoryTxt);                // Bestand
            CreateQtyLine(3, ToDate_G - 2, FStr_G, 0D, ToDate_G, AvailableThisWeekTxt);                // Wochenverfügbarkeit
        end else begin
            // erster WE, alles vorher wird aus Bestand gedeckt
            // 3. Aufträge (Datum bis einen Tag vor dem ersten WE)
            for i_L := 1 to NosOfSizes_G do begin
                SalesLine_LT.Reset();
                SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
                SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                SalesLine_LT.SetRange("No.", Item2_Gt."No.");
                SalesLine_LT.SetRange("BET FN Size Run", SizeRunsAssi_GT."Size Run");
                SalesLine_LT.SetRange("BET FN Colour", Rec."Colour Code");
                SalesLine_LT.SetRange("BET FN Size", G_G[i_L]);
                SalesLine_LT.SetFilter("Location Code", SalesLocationFilter_L);
                SalesLine_LT.SetRange("Shipment Date", 0D, TempAvailDateBuffer_GT.Date - 1);
                SalesLine_LT.CalcSums("Outstanding Qty. (Base)");

                A_G[i_L] := SalesLine_LT."Outstanding Qty. (Base)" +
                  AvailCalcMgt_LC.GetQtyFromSalesLineMatrix2(Item2_Gt."No.", Rec."Colour Code", SizeRunsAssi_GT."Size Run", G_G[i_L],
                    SalesLine_LT.GetFilter("Shipment Date"), '', SalesLocationFilter_L, '');

                AG_G := AG_G + A_G[i_L];

                // 4. Verfügbarkeit aus Bestand
                F_G[i_L] := B_G[i_L] - A_G[i_L];
                if F_G[i_L] <> 0 then
                    FStr_G[i_L] := Format(F_G[i_L]);
            end;
            FromDate_G := 0D;
            DateFromLoc_L := 0D;
            DateFromLoc2_L := 0D;
            FirstReceipt_L := true;
            NewCalculated_L := false;
            repeat
                if FirstReceipt_L then begin
                    Clear(EmptyStr_G);
                    CreateQtyLine(2, ToDate_G - 2, BStr_G, 0D, TempAvailDateBuffer_GT.Date - 1, InventoryTxt);                     // Bestand
                    CreateQtyLine(3, ToDate_G - 2, FStr_G, DateFromLoc_L, TempAvailDateBuffer_GT.Date - 1, AvailableTxt);          // Wochenverfügbarkeit
                    FirstReceipt_L := false;
                    DateFromLoc_L := TempAvailDateBuffer_GT.Date;
                end else begin
                    if NewCalculated_L then begin
                        CreateQtyLine(3, DateFromLoc_L + 4, FStr_G, DateFromLoc_L, ToDate_G, AvailableTxt);               // Verfügbarkeit
                        DateFromLoc_L := DateFromLoc2_L;
                    end;
                    if ToDate_G < TempAvailDateBuffer_GT.Date - 1 then begin
                        ToDate_G := TempAvailDateBuffer_GT.Date - 1;
                        Clear(F_G);
                        Clear(A_G);
                        Clear(O_G);
                        Clear(FStr_G);
                        // 3. Aufträge und Orders
                        for i_L := 1 to NosOfSizes_G do begin
                            SalesLine_LT.Reset();
                            SalesLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
                            SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                            SalesLine_LT.SetRange("No.", Item2_Gt."No.");
                            SalesLine_LT.SetRange("BET FN Size Run", SizeRunsAssi_GT."Size Run");
                            SalesLine_LT.SetRange("BET FN Colour", Rec."Colour Code");
                            SalesLine_LT.SetRange("BET FN Size", G_G[i_L]);
                            SalesLine_LT.SetRange("Shipment Date", DateFromLoc_L, ToDate_G);
                            SalesLine_LT.SetFilter("Location Code", SalesLocationFilter_L);
                            SalesLine_LT.CalcSums("Outstanding Qty. (Base)");

                            PurchaseLine_LT.Reset();
                            PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
                            PurchaseLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                            PurchaseLine_LT.SetRange("No.", Item2_Gt."No.");
                            PurchaseLine_LT.SetRange("BET FN Size Run", SizeRunsAssi_GT."Size Run");
                            PurchaseLine_LT.SetRange("BET FN Colour", Rec."Colour Code");
                            PurchaseLine_LT.SetRange("BET FN Size", G_G[i_L]);
                            PurchaseLine_LT.SetRange("Expected Receipt Date", DateFromLoc_L, ToDate_G);
                            PurchaseLine_LT.SetFilter("Location Code", PurchaseLocationFilter_L);
                            PurchaseLine_LT.CalcSums("Outstanding Qty. (Base)");

                            A_G[i_L] := SalesLine_LT."Outstanding Qty. (Base)" +
                                        AvailCalcMgt_LC.GetQtyFromSalesLineMatrix2(Item2_Gt."No.", Rec."Colour Code", SizeRunsAssi_GT."Size Run", G_G[i_L],
                                        SalesLine_LT.GetFilter("Shipment Date"), '', SalesLocationFilter_L, '');

                            O_G[i_L] := PurchaseLine_LT."Outstanding Qty. (Base)";
                            AG_G := AG_G + A_G[i_L];
                            OG_G := OG_G + O_G[i_L];
                            // 4. Verfügbarkeit
                            if DateFromLoc_L = NextWeek_G then begin
                                if FullAvailFrom_G <> NextWeek_G then
                                    F_G[i_L] := aO_G[i_L] + O_G[i_L] - A_G[i_L]
                                else
                                    F_G[i_L] := 999999;
                            end else
                                if FullAvailFrom_G <> NextWeek_G then
                                    F_G[i_L] := O_G[i_L] - A_G[i_L]
                                else
                                    F_G[i_L] := 999999;
                            if F_G[i_L] <> 0 then
                                FStr_G[i_L] := Format(F_G[i_L]);
                            NewCalculated_L := true;
                        end;
                        DateFromLoc2_L := TempAvailDateBuffer_GT.Date;
                    end;
                end;
            until TempAvailDateBuffer_GT.Next() = 0;
            // Einfügen voletzter WE
            if NewCalculated_L then
                CreateQtyLine(3, DateFromLoc_L + 4, FStr_G, DateFromLoc_L, ToDate_G, AvailableTxt);          // Wochenverfügbarkeit
                                                                                                             // nach letztem WE
            Clear(F_G);
            Clear(A_G);
            Clear(O_G);
            Clear(FStr_G);
            DateFromLoc_L := TempAvailDateBuffer_GT.Date;
            for i_L := 1 to NosOfSizes_G do begin
                SalesLine_LT.Reset();
                SalesLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
                SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                SalesLine_LT.SetRange("No.", Item2_Gt."No.");
                SalesLine_LT.SetRange("BET FN Size Run", SizeRunsAssi_GT."Size Run");
                SalesLine_LT.SetRange("BET FN Colour", Rec."Colour Code");
                SalesLine_LT.SetRange("BET FN Size", G_G[i_L]);
                SalesLine_LT.SetFilter("Shipment Date", '>=%1', DateFromLoc_L);
                SalesLine_LT.SetFilter("Location Code", SalesLocationFilter_L);
                SalesLine_LT.CalcSums("Outstanding Qty. (Base)");

                PurchaseLine_LT.Reset();
                PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
                PurchaseLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                PurchaseLine_LT.SetRange("No.", Item2_Gt."No.");
                PurchaseLine_LT.SetRange("BET FN Size Run", SizeRunsAssi_GT."Size Run");
                PurchaseLine_LT.SetRange("BET FN Colour", Rec."Colour Code");
                PurchaseLine_LT.SetRange("BET FN Size", G_G[i_L]);
                PurchaseLine_LT.SetFilter("Expected Receipt Date", '>=%1', DateFromLoc_L);
                PurchaseLine_LT.SetFilter("Location Code", PurchaseLocationFilter_L);
                PurchaseLine_LT.CalcSums("Outstanding Qty. (Base)");

                A_G[i_L] := SalesLine_LT."Outstanding Qty. (Base)" +
                  AvailCalcMgt_LC.GetQtyFromSalesLineMatrix2(Item2_Gt."No.", Rec."Colour Code", SizeRunsAssi_GT."Size Run", G_G[i_L],
                    SalesLine_LT.GetFilter("Shipment Date"), '', SalesLocationFilter_L, '');

                O_G[i_L] := PurchaseLine_LT."Outstanding Qty. (Base)";
                AG_G := AG_G + A_G[i_L];
                OG_G := OG_G + O_G[i_L];
                // 4. Verfügbarkeit
                if TempAvailDateBuffer_GT.Date = NextWeek_G then
                    F_G[i_L] := aO_G[i_L] + O_G[i_L] - A_G[i_L]
                else
                    F_G[i_L] := O_G[i_L] - A_G[i_L];
                if TempAvailDateBuffer_GT.Date = FullAvailFrom_G then
                    F_G[i_L] := 999999;

                if F_G[i_L] <> 0 then
                    FStr_G[i_L] := Format(F_G[i_L]);
            end;
            if PlanCode_G <> '' then
                CreateQtyLine(3, DateFromLoc_L + 4, FStr_G, DateFromLoc_L, 0D, PlTxt + PlanCode_G)        // Verfügbarkeit
            else
                CreateQtyLine(3, DateFromLoc_L + 4, FStr_G, DateFromLoc_L, 0D, LatestAvailabilityTxt);                // Verfügbarkeit
        end;
    end;

    procedure CreateQtyLine(TypeOfLine_P: Integer; LineDate_P: Date; Qty_P: array[40] of Code[10]; FromDate_P: Date; ToDate_P: Date; Descript_P: Text[50])
    begin
        QtyLine_GT.Init();
        LineNo_G := LineNo_G + 10000;

        QtyLine_GT."Line Type" := TypeOfLine_P;
        QtyLine_GT.Date := LineDate_P;

        QtyLine_GT.Text := Descript_P;
        QtyLine_GT."Item No." := Item2_Gt."No.";
        QtyLine_GT."Size Run" := SizeRunsAssi_GT."Size Run";
        QtyLine_GT.Colour := Rec."Colour Code";
        QtyLine_GT."Line No." := LineNo_G;
        QtyLine_GT."Source Type" := QtyLine_GT."Source Type"::"Master Record";
        QtyLine_GT."User ID" := CopyStr(UserId(), 1, MaxStrLen(QtyLine_GT."User ID"));
        QtyLine_GT."Location Code" := CheckLocationCode_G;

        if Qty_P[1] <> '' then
            QtyLine_GT."Field 1" := Qty_P[1];
        if Qty_P[2] <> '' then
            QtyLine_GT."Field 2" := Qty_P[2];
        if Qty_P[3] <> '' then
            QtyLine_GT."Field 3" := Qty_P[3];
        if Qty_P[4] <> '' then
            QtyLine_GT."Field 4" := Qty_P[4];
        if Qty_P[5] <> '' then
            QtyLine_GT."Field 5" := Qty_P[5];
        if Qty_P[6] <> '' then
            QtyLine_GT."Field 6" := Qty_P[6];
        if Qty_P[7] <> '' then
            QtyLine_GT."Field 7" := Qty_P[7];
        if Qty_P[8] <> '' then
            QtyLine_GT."Field 8" := Qty_P[8];
        if Qty_P[9] <> '' then
            QtyLine_GT."Field 9" := Qty_P[9];
        if Qty_P[10] <> '' then
            QtyLine_GT."Field 10" := Qty_P[10];
        if Qty_P[11] <> '' then
            QtyLine_GT."Field 11" := Qty_P[11];
        if Qty_P[12] <> '' then
            QtyLine_GT."Field 12" := Qty_P[12];
        if Qty_P[13] <> '' then
            QtyLine_GT."Field 13" := Qty_P[13];
        if Qty_P[14] <> '' then
            QtyLine_GT."Field 14" := Qty_P[14];
        if Qty_P[15] <> '' then
            QtyLine_GT."Field 15" := Qty_P[15];
        if Qty_P[16] <> '' then
            QtyLine_GT."Field 16" := Qty_P[16];
        if Qty_P[17] <> '' then
            QtyLine_GT."Field 17" := Qty_P[17];
        if Qty_P[18] <> '' then
            QtyLine_GT."Field 18" := Qty_P[18];
        if Qty_P[19] <> '' then
            QtyLine_GT."Field 19" := Qty_P[19];
        if Qty_P[20] <> '' then
            QtyLine_GT."Field 20" := Qty_P[20];
        if Qty_P[21] <> '' then
            QtyLine_GT."Field 21" := Qty_P[21];
        if Qty_P[22] <> '' then
            QtyLine_GT."Field 22" := Qty_P[22];
        if Qty_P[23] <> '' then
            QtyLine_GT."Field 23" := Qty_P[23];
        if Qty_P[24] <> '' then
            QtyLine_GT."Field 24" := Qty_P[24];
        if Qty_P[25] <> '' then
            QtyLine_GT."Field 25" := Qty_P[25];
        if Qty_P[26] <> '' then
            QtyLine_GT."Field 26" := Qty_P[26];
        if Qty_P[27] <> '' then
            QtyLine_GT."Field 27" := Qty_P[27];
        if Qty_P[28] <> '' then
            QtyLine_GT."Field 28" := Qty_P[28];
        if Qty_P[29] <> '' then
            QtyLine_GT."Field 29" := Qty_P[29];
        if Qty_P[30] <> '' then
            QtyLine_GT."Field 30" := Qty_P[30];
        if Qty_P[31] <> '' then
            QtyLine_GT."Field 31" := Qty_P[31];
        if Qty_P[32] <> '' then
            QtyLine_GT."Field 32" := Qty_P[32];
        if Qty_P[33] <> '' then
            QtyLine_GT."Field 33" := Qty_P[33];
        if Qty_P[34] <> '' then
            QtyLine_GT."Field 34" := Qty_P[34];
        if Qty_P[35] <> '' then
            QtyLine_GT."Field 35" := Qty_P[35];
        if Qty_P[36] <> '' then
            QtyLine_GT."Field 36" := Qty_P[36];
        if Qty_P[37] <> '' then
            QtyLine_GT."Field 37" := Qty_P[37];
        if Qty_P[38] <> '' then
            QtyLine_GT."Field 38" := Qty_P[38];
        if Qty_P[39] <> '' then
            QtyLine_GT."Field 39" := Qty_P[39];
        if Qty_P[40] <> '' then
            QtyLine_GT."Field 40" := Qty_P[40];
        QtyLine_GT."Total Quantity" :=
          QtyLine_GT.CalculateSummary(QtyLine_GT);
        QtyLine_GT."Start Date" := FromDate_P;
        QtyLine_GT."End Date" := ToDate_P;
        QtyLine_GT.Insert();
    end;

    procedure CalculateAvailability()
    var
        AvailLine_LT: Record "BET FN Whole Sale Availability";
        NextLine_LT: Record "BET FN Whole Sale Availability";
        PreviousLine_LT: Record "BET FN Whole Sale Availability";
        AvailLineRef_LTR: RecordRef;
        NextLineRef_LTR: RecordRef;
        PreviousLineRef_LTR: RecordRef;
        AvailFieldRef_L: FieldRef;
        NextFieldRef_L: FieldRef;
        PreviousFieldRef_L: FieldRef;
        Amount_L: Decimal;
        NextAmount_L: Decimal;
        PreviousAmount_L: Decimal;
        RestAmount_L: Decimal;
        LocFieldNo_L: Integer;
    begin
        AvailLine_LT.SetRange("User ID", UserId());
        AvailLine_LT.SetRange("Source Type", AvailLine_LT."Source Type"::"Master Record");
        AvailLine_LT.SetRange("Item No.", Rec."Item No.");
        AvailLine_LT.SetRange("Size Run", SizeRunsAssi_GT."Size Run");
        AvailLine_LT.SetRange(Colour, Rec."Colour Code");
        AvailLine_LT.SetRange("Line Type", AvailLine_LT."Line Type"::Available);
        PreviousLine_LT.CopyFilters(AvailLine_LT);
        NextLine_LT.CopyFilters(AvailLine_LT);
        if AvailLine_LT.Find('-') then
            repeat
                AvailLineRef_LTR.GetTable(AvailLine_LT);
                for LocFieldNo_L := AvailLine_LT.FieldNo(AvailLine_LT."Field 1") to AvailLine_LT.FieldNo(AvailLine_LT."Field 40") do begin
                    AvailFieldRef_L := AvailLineRef_LTR.Field(LocFieldNo_L);
                    if not Evaluate(Amount_L, Format(AvailFieldRef_L.Value())) then
                        Amount_L := 0;
                    if Amount_L < 0 then begin
                        RestAmount_L := Amount_L;
                        PreviousLine_LT.SetFilter(Date, '<%1', AvailLine_LT.Date);
                        if PreviousLine_LT.Find('+') then
                            repeat
                                PreviousLineRef_LTR.GetTable(PreviousLine_LT);
                                PreviousFieldRef_L := PreviousLineRef_LTR.Field(LocFieldNo_L);
                                if not Evaluate(PreviousAmount_L, Format(PreviousFieldRef_L.Value())) then
                                    PreviousAmount_L := 0;
                                if PreviousAmount_L > 0 then begin
                                    if PreviousAmount_L + RestAmount_L > 0 then begin
                                        PreviousAmount_L := PreviousAmount_L + RestAmount_L;
                                        RestAmount_L := 0;
                                    end else begin
                                        RestAmount_L := PreviousAmount_L + RestAmount_L;
                                        PreviousAmount_L := 0;
                                    end;
                                    PreviousFieldRef_L.Value(Format(PreviousAmount_L));
                                    PreviousLineRef_LTR.Modify();
                                    AvailFieldRef_L.Value(Format(RestAmount_L));
                                    AvailLineRef_LTR.Modify();
                                end;
                            until (RestAmount_L = 0) or (PreviousLine_LT.Next(-1) = 0);
                        if RestAmount_L < 0 then begin  // nach hinten suchen
                            NextLine_LT.SetFilter(Date, '>%1', AvailLine_LT.Date);
                            if NextLine_LT.Find('-') then
                                repeat
                                    NextLineRef_LTR.GetTable(NextLine_LT);
                                    NextFieldRef_L := NextLineRef_LTR.Field(LocFieldNo_L);
                                    if not Evaluate(NextAmount_L, Format(NextFieldRef_L.Value())) then
                                        NextAmount_L := 0;
                                    if NextAmount_L > 0 then begin
                                        if NextAmount_L + RestAmount_L > 0 then begin
                                            NextAmount_L := NextAmount_L + RestAmount_L;
                                            RestAmount_L := 0;
                                        end else begin
                                            RestAmount_L := NextAmount_L + RestAmount_L;
                                            NextAmount_L := 0;
                                        end;
                                        NextFieldRef_L.Value(Format(NextAmount_L));
                                        NextLineRef_LTR.Modify();
                                        AvailFieldRef_L.Value(Format(RestAmount_L));
                                        AvailLineRef_LTR.Modify();
                                    end;
                                until (RestAmount_L = 0) or (NextLine_LT.Next() = 0);
                        end;
                    end;
                end;
            until AvailLine_LT.Next() = 0;
        if AvailLine_LT.Find('-') then
            repeat
                AvailLine_LT.Validate(AvailLine_LT."Field 1");
                AvailLine_LT.Modify();
            until AvailLine_LT.Next() = 0;
    end;

    procedure DeleteEmptyAvailLine()
    var
        AvailLine_LT: Record "BET FN Whole Sale Availability";
    begin
        AvailLine_LT.Reset();
        AvailLine_LT.SetRange("Source Type", AvailLine_LT."Source Type"::"Master Record");
        AvailLine_LT.SetRange("User ID", UserId());
        AvailLine_LT.SetRange("Item No.", Rec."Item No.");
        AvailLine_LT.SetRange("Size Run", SizeRunsAssi_GT."Size Run");
        AvailLine_LT.SetRange(Colour, Rec."Colour Code");
        AvailLine_LT.SetRange("Line Type", AvailLine_LT."Line Type"::Available);
        if AvailLine_LT.Find('-') then
            repeat
                if AvailLine_LT."No Values" then
                    AvailLine_LT.Delete();
            until AvailLine_LT.Next() = 0;
    end;

    procedure TheoreticalInventory()
    var
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        CalculateLbl: Label 'Calculate';
    begin
        QtyLine_GT.DeleteAll();
        LineNo_G := 0;
        Item2_Gt.Get(Rec."Item No.");
        SizeRunsAssi_GT.SetCurrentKey("Item No.");
        SizeRunsAssi_GT.SetRange("Item No.", Item2_Gt."No.");
        if SizeRunsAssi_GT.FindSet() then begin
            DialogMgt_LC.OpenDialog(SizeRunsAssi_GT.Count(), CalculateLbl);
            repeat
                GetSizeRun();
                PlanCode_G := '';
                GetAvailabilityDate();
                FillDateBufferWithWeeks();
                CalculateTheoreticalInventory();
            until SizeRunsAssi_GT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    procedure FillDateBufferWithWeeks()
    var
        WeekDate_L: Date;
    begin
        TempAvailDateBuffer_GT.DeleteAll();
        FromDate_G := WorkDate();

        // Planung
        if FullAvailFrom_G <> 0D then
            if not TempAvailDateBuffer_GT.Get(CalcDate(CalcDateMinusCurrWeekTxt, FullAvailFrom_G)) then begin
                TempAvailDateBuffer_GT.Init();
                TempAvailDateBuffer_GT.Date := CalcDate(CalcDateMinusCurrWeekTxt, FullAvailFrom_G);
                TempAvailDateBuffer_GT."Last of week" := CalcDate(CalcDateCurrWeekTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT."Calendar Week" := Date2DWY(TempAvailDateBuffer_GT.Date, 2);
                TempAvailDateBuffer_GT.Monday := CalcDate(CalcDateMinusCurrWeekTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT.Tuesday := CalcDate(CalcDateMinusCurrWeekPlus1DayTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT.Wednesday := CalcDate(CalcDateMinusCurrWeekPlus2DaysTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT.Thursday := CalcDate(CalcDateMinusCurrWeekPlus3DaysTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT.Friday := CalcDate(CalcDateMinusCurrWeekPlus4DaysTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT.Saturday := CalcDate(CalcDateMinusCurrWeekPlus5DaysTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT.Sunday := CalcDate(CalcDateMinusCurrWeekPlus6DaysTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT.Description := 'PL ' + Format(FullAvailFrom_G);
                TempAvailDateBuffer_GT.Insert();
            end;
        if FullAvailFrom_G = 0D then
            ToDate_G := WorkDate() + 365
        else
            ToDate_G := FullAvailFrom_G;

        // Wochen
        WeekDate_L := CalcDate(CalcDateMinusCurrWeekTxt, FromDate_G);
        while WeekDate_L <= ToDate_G do begin
            if not TempAvailDateBuffer_GT.Get(WeekDate_L) then begin
                TempAvailDateBuffer_GT.Init();
                TempAvailDateBuffer_GT.Date := WeekDate_L;
                TempAvailDateBuffer_GT."Last of week" := CalcDate(CalcDateCurrWeekTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT."Calendar Week" := Date2DWY(TempAvailDateBuffer_GT.Date, 2);
                TempAvailDateBuffer_GT.Monday := CalcDate(CalcDateMinusCurrWeekTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT.Tuesday := CalcDate(CalcDateMinusCurrWeekPlus1DayTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT.Wednesday := CalcDate(CalcDateMinusCurrWeekPlus2DaysTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT.Thursday := CalcDate(CalcDateMinusCurrWeekPlus3DaysTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT.Friday := CalcDate(CalcDateMinusCurrWeekPlus4DaysTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT.Saturday := CalcDate(CalcDateMinusCurrWeekPlus5DaysTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT.Sunday := CalcDate(CalcDateMinusCurrWeekPlus6DaysTxt, TempAvailDateBuffer_GT.Date);
                TempAvailDateBuffer_GT.Insert();
            end;
            WeekDate_L := WeekDate_L + 7;
        end;
    end;

    procedure CalculateTheoreticalInventory()
    var
        PurchaseLine_LT: Record "Purchase Line";
        SalesLine_LT: Record "Sales Line";
        ValueEntry_LT: Record "Value Entry";
        FoundNegative_L: Boolean;
        IsHandled: Boolean;
        i_L: Integer;
        TheoInventoryTxt: Label 'Theo. Inventory';
        PurchaseOrderDateFilter: Text;
    begin
        if CompName_G <> '' then begin
            ValueEntry_LT.ChangeCompany(CompName_G);
            SalesLine_LT.ChangeCompany(CompName_G);
            PurchaseLine_LT.ChangeCompany(CompName_G);
        end;

        TempAvailDateBuffer_GT.Reset();
        if TempAvailDateBuffer_GT.Find('-') then
            repeat
                Clear(A_G);
                Clear(B_G);
                Clear(O_G);
                Clear(F_G);
                Clear(FStr_G);
                FoundNegative_L := false;
                for i_L := 1 to NosOfSizes_G do begin
                    SalesLine_LT.Reset();
                    SalesLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
                    SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                    SalesLine_LT.SetRange("No.", Rec."Item No.");
                    SalesLine_LT.SetRange("BET FN Size Run", SizeRunsAssi_GT."Size Run");
                    SalesLine_LT.SetRange("BET FN Colour", Rec."Colour Code");
                    SalesLine_LT.SetRange("BET FN Size", G_G[i_L]);
                    SalesLine_LT.SetRange("Shipment Date", 0D, TempAvailDateBuffer_GT."Last of week");
                    SalesLine_LT.SetFilter("Location Code", CheckLocationCode_G);
                    SalesLine_LT.CalcSums("Outstanding Qty. (Base)");

                    IsHandled := false;
                    PurchaseLine_LT.Reset();
                    PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
                    PurchaseLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                    PurchaseLine_LT.SetRange("No.", Rec."Item No.");
                    PurchaseLine_LT.SetRange("BET FN Size Run", SizeRunsAssi_GT."Size Run");
                    PurchaseLine_LT.SetRange("BET FN Colour", Rec."Colour Code");
                    PurchaseLine_LT.SetRange("BET FN Size", G_G[i_L]);
                    OnbeforeSetPurchaseFilter(PurchaseOrderDateFilter, TempAvailDateBuffer_GT."Last of week", IsHandled);
                    if IsHandled then
                        PurchaseLine_LT.SetFilter("Expected Receipt Date", PurchaseOrderDateFilter)
                    else
                        PurchaseLine_LT.SetRange("Expected Receipt Date", 0D, TempAvailDateBuffer_GT."Last of week");
                    PurchaseLine_LT.SetRange("Location Code", CheckLocationCode_G);
                    PurchaseLine_LT.CalcSums("Outstanding Qty. (Base)");

                    ValueEntry_LT.Reset();
                    ValueEntry_LT.SetRange("Item No.", Rec."Item No.");
                    ValueEntry_LT.SetRange("BET FN Size Run", SizeRunsAssi_GT."Size Run");
                    ValueEntry_LT.SetRange("BET FN Colour", Rec."Colour Code");
                    ValueEntry_LT.SetRange("Location Code", CheckLocationCode_G);
                    ValueEntry_LT.SetRange("BET FN Size", G_G[i_L]);
                    ValueEntry_LT.SetRange("Posting Date", 0D, TempAvailDateBuffer_GT."Last of week");
                    IsHandled := false;
                    OnCalculateTheoreticalInventoryBeforeCalcSumsOnValueEntry(ValueEntry_LT, B_G[i_L], IsHandled);
                    if not IsHandled then
                        ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");

                    A_G[i_L] := SalesLine_LT."Outstanding Qty. (Base)";
                    O_G[i_L] := PurchaseLine_LT."Outstanding Qty. (Base)";

                    if not IsHandled then
                        B_G[i_L] := ValueEntry_LT."Item Ledger Entry Quantity";
                    F_G[i_L] := B_G[i_L] + O_G[i_L] - A_G[i_L];
                    if F_G[i_L] < 0 then
                        FoundNegative_L := true;
                    if F_G[i_L] <> 0 then
                        FStr_G[i_L] := Format(F_G[i_L]);
                end;
                if FoundNegative_L or (not OnlyNegat_G) then
                    CreateQtyLine(2, TempAvailDateBuffer_GT.Thursday, FStr_G, TempAvailDateBuffer_GT.Date, TempAvailDateBuffer_GT."Last of week",
                TheoInventoryTxt);     // Bestand

            until TempAvailDateBuffer_GT.Next() = 0;
    end;

    procedure Changes()
    var
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        CalculateLbl: Label 'Calculate';
    begin
        QtyLine_GT.DeleteAll();

        LineNo_G := 0;
        Item2_Gt.Get(Rec."Item No.");
        SizeRunsAssi_GT.SetCurrentKey("Item No.");
        SizeRunsAssi_GT.SetRange("Item No.", Item2_Gt."No.");
        if SizeRunsAssi_GT.FindSet() then begin
            DialogMgt_LC.OpenDialog(SizeRunsAssi_GT.Count(), CalculateLbl);
            repeat
                GetSizeRun();
                CalculateChanges();
                DialogMgt_LC.UpdateDialog(0);
            until SizeRunsAssi_GT.Next() = 0;
            DialogMgt_LC.CloseDialog();
            ;
        end;
    end;

    procedure CalculateChanges()
    var
        PurchaseLine_LT: Record "Purchase Line";
        SalesLine_LT: Record "Sales Line";
        ValueEntry_LT: Record "Value Entry";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        IsHandled: Boolean;
        i_L: Integer;
        AllocatedTxt: Label 'Allocated';
        AvailableTxt: Label 'Available';
        InventoryTxt: Label 'Inventory';
        NotAllocatedInventoryTxt: Label 'Not allocated Inventory';
        PackedTxt: Label '...Packed';
        PurchOrderTxt: Label 'Purch. Order';
        ReleasedTxt: Label '...Released';
        SalesOrderTxt: Label 'Sales Order';
        CheckLocation_L: Text;
    begin
        if CompName_G <> '' then begin
            ValueEntry_LT.ChangeCompany(CompName_G);
            SalesLine_LT.ChangeCompany(CompName_G);
            PurchaseLine_LT.ChangeCompany(CompName_G);
            WarehouseShipmentLine_LT.ChangeCompany(CompName_G);
        end;

        TempAvailDateBuffer_GT.Reset();
        Clear(A_G);
        Clear(B_G);
        Clear(O_G);
        Clear(L1_G);
        Clear(L2_G);
        Clear(L3_G);
        Clear(F_G);
        Clear(FStr_G);

        ValueEntry_LT.Reset();
        ValueEntry_LT.SetRange("Item No.", Rec."Item No.");
        ValueEntry_LT.SetRange("BET FN Size Run", SizeRunsAssi_GT."Size Run");
        ValueEntry_LT.SetRange("BET FN Colour", Rec."Colour Code");
        ValueEntry_LT.SetRange("Location Code", CheckLocationCode_G);

        for i_L := 1 to NosOfSizes_G do begin
            ValueEntry_LT.SetRange("BET FN Size", G_G[i_L]);
            IsHandled := false;
            OnCalculateChangesBeforeCalcSumsOnValueEntry(ValueEntry_LT, B_G[i_L], IsHandled);
            if not IsHandled then begin
                ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");
                B_G[i_L] := ValueEntry_LT."Item Ledger Entry Quantity";
            end;
            if B_G[i_L] <> 0 then
                FStr_G[i_L] := Format(B_G[i_L]);
        end;
        CreateQtyLine(2, WorkDate(), FStr_G, 0D, 0D, InventoryTxt);         // Bestand

        IsHandled := false;
        OnBeforeCalculateOrdersCalculateChanges(CheckLocation_L, CheckLocationCode_G, IsHandled);
        Clear(FStr_G);
        for i_L := 1 to NosOfSizes_G do begin
            PurchaseLine_LT.Reset();
            PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
            PurchaseLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
            PurchaseLine_LT.SetRange("No.", Rec."Item No.");
            PurchaseLine_LT.SetRange("BET FN Size Run", SizeRunsAssi_GT."Size Run");
            PurchaseLine_LT.SetRange("BET FN Colour", Rec."Colour Code");
            if IsHandled then
                PurchaseLine_LT.SetFilter("Location Code", CheckLocation_L)
            else
                PurchaseLine_LT.SetRange("Location Code", CheckLocationCode_G);
            PurchaseLine_LT.SetRange("BET FN Size", G_G[i_L]);
            PurchaseLine_LT.CalcSums("Outstanding Qty. (Base)");

            O_G[i_L] := PurchaseLine_LT."Outstanding Qty. (Base)";
            if O_G[i_L] <> 0 then
                FStr_G[i_L] := Format(O_G[i_L]);
        end;
        CreateQtyLine(7, WorkDate(), FStr_G, 0D, 0D, PurchOrderTxt);         // Order

        Clear(FStr_G);
        for i_L := 1 to NosOfSizes_G do begin
            SalesLine_LT.Reset();
            SalesLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
            SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
            SalesLine_LT.SetRange("No.", Rec."Item No.");
            SalesLine_LT.SetRange("BET FN Size Run", SizeRunsAssi_GT."Size Run");
            SalesLine_LT.SetRange("BET FN Colour", Rec."Colour Code");
            SalesLine_LT.SetRange("BET FN Size", G_G[i_L]);
            SalesLine_LT.SetRange("Location Code", CheckLocationCode_G);
            SalesLine_LT.CalcSums("Outstanding Qty. (Base)");

            A_G[i_L] := SalesLine_LT."Outstanding Qty. (Base)";
            if A_G[i_L] <> 0 then
                FStr_G[i_L] := Format(A_G[i_L]);
        end;
        CreateQtyLine(1, WorkDate(), FStr_G, 0D, 0D, SalesOrderTxt);         // Auftrag

        Clear(FStr_G);
        for i_L := 1 to NosOfSizes_G do begin
            WarehouseShipmentLine_LT.Reset();
            WarehouseShipmentLine_LT.SetRange("Item No.", Rec."Item No.");
            WarehouseShipmentLine_LT.SetRange("BET FN Size Run", SizeRunsAssi_GT."Size Run");
            WarehouseShipmentLine_LT.SetRange("BET FN Colour", Rec."Colour Code");
            WarehouseShipmentLine_LT.SetRange("Location Code", CheckLocationCode_G);
            WarehouseShipmentLine_LT.SetRange("BET FN Size", G_G[i_L]);
            WarehouseShipmentLine_LT.CalcSums("Qty. Outstanding");
            L1_G[i_L] := WarehouseShipmentLine_LT."Qty. Outstanding";
            if L1_G[i_L] <> 0 then
                FStr_G[i_L] := Format(L1_G[i_L]);
        end;
        CreateQtyLine(8, WorkDate(), FStr_G, 0D, 0D, AllocatedTxt);        // Zugeteilt, offen oder freigegeben
        Clear(FStr_G);
        for i_L := 1 to NosOfSizes_G do begin
            WarehouseShipmentLine_LT.Reset();
            WarehouseShipmentLine_LT.SetRange("Item No.", Rec."Item No.");
            WarehouseShipmentLine_LT.SetRange("BET FN Size Run", SizeRunsAssi_GT."Size Run");
            WarehouseShipmentLine_LT.SetRange("BET FN Colour", Rec."Colour Code");
            WarehouseShipmentLine_LT.SetRange("Location Code", CheckLocationCode_G);
            WarehouseShipmentLine_LT.SetRange("BET FN Size", G_G[i_L]);
            WarehouseShipmentLine_LT.SetRange("BET FN Header Status", WarehouseShipmentLine_LT."BET FN Header Status"::Released);
            WarehouseShipmentLine_LT.CalcSums("Qty. Outstanding");
            L2_G[i_L] := WarehouseShipmentLine_LT."Qty. Outstanding";
            if L2_G[i_L] <> 0 then
                FStr_G[i_L] := Format(L2_G[i_L]);
        end;
        CreateQtyLine(4, WorkDate(), FStr_G, 0D, 0D, ReleasedTxt);       // Zugeteilt und freigegeben
        Clear(FStr_G);
        for i_L := 1 to NosOfSizes_G do begin
            WarehouseShipmentLine_LT.Reset();
            WarehouseShipmentLine_LT.SetRange("Item No.", Rec."Item No.");
            WarehouseShipmentLine_LT.SetRange("BET FN Size Run", SizeRunsAssi_GT."Size Run");
            WarehouseShipmentLine_LT.SetRange("BET FN Colour", Rec."Colour Code");
            WarehouseShipmentLine_LT.SetRange("Location Code", CheckLocationCode_G);
            WarehouseShipmentLine_LT.SetRange("BET FN Size", G_G[i_L]);
            WarehouseShipmentLine_LT.CalcSums("Qty. to Ship");
            L3_G[i_L] := WarehouseShipmentLine_LT."Qty. to Ship";
            if L3_G[i_L] <> 0 then
                FStr_G[i_L] := Format(L3_G[i_L]);
        end;
        CreateQtyLine(9, WorkDate(), FStr_G, 0D, 0D, PackedTxt);        // Zugeteilt, freigeben und gepackt

        Clear(FStr_G);
        for i_L := 1 to NosOfSizes_G do
            if B_G[i_L] - L1_G[i_L] <> 0 then
                FStr_G[i_L] := Format(B_G[i_L] - L1_G[i_L]);
        CreateQtyLine(10, WorkDate(), FStr_G, 0D, 0D, NotAllocatedInventoryTxt);      // Nicht zugeteilter Bestand

        Clear(FStr_G);
        for i_L := 1 to NosOfSizes_G do
            if B_G[i_L] + O_G[i_L] - A_G[i_L] <> 0 then
                FStr_G[i_L] := Format(B_G[i_L] + O_G[i_L] - A_G[i_L]);
        CreateQtyLine(11, WorkDate(), FStr_G, 0D, 0D, AvailableTxt);      // Freier Bestand
    end;

    procedure Orders()
    var
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        CalculateLbl: Label 'Calculate';
    begin
        SetCompany();
        QtyLine_GT.DeleteAll();
        LineNo_G := 0;
        Item2_Gt.Get(Rec."Item No.");
        SizeRunsAssi_GT.SetCurrentKey("Item No.");
        SizeRunsAssi_GT.SetRange("Item No.", Item2_Gt."No.");
        if SizeRunsAssi_GT.FindSet() then begin
            DialogMgt_LC.OpenDialog(SizeRunsAssi_GT.Count(), CalculateLbl);
            repeat
                GetSizeRun();
                GetOrders();
                DialogMgt_LC.UpdateDialog(0);
            until SizeRunsAssi_GT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    procedure GetOrders()
    var
        QtyLine2_LT: Record "BET FN Whole Sale Availability";
        SalesLine2_LT: Record "Sales Line";
        SalesLine_LT: Record "Sales Line";
        i_L: Integer;
    begin
        if CompName_G <> '' then begin
            SalesLine_LT.ChangeCompany(CompName_G);
            SalesLine2_LT.ChangeCompany(CompName_G);
        end;
        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document Type", Type, "No.", "Shipment Date", "BET FN Size Run", "BET FN Colour",
                                "Document No.", "Location Code", "BET FN Size");
        SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetRange("No.", Rec."Item No.");
        SalesLine_LT.SetRange("BET FN Colour", Rec."Colour Code");
        SalesLine_LT.SetRange("BET FN Size Run", SizeRunsAssi_GT."Size Run");
        SalesLine_LT.SetRange("Location Code", CheckLocationCode_G);
        SalesLine_LT.SetFilter("Outstanding Quantity", '<>0');
        if SalesLine_LT.Find('-') then
            repeat
                QtyLine2_LT.Reset();
                QtyLine2_LT.SetRange("Item No.", SalesLine_LT."No.");
                QtyLine2_LT.SetRange(Colour, SalesLine_LT."BET FN Colour");
                QtyLine2_LT.SetRange("Size Run", SalesLine_LT."BET FN Size Run");
                QtyLine2_LT.SetRange(Date, SalesLine_LT."Shipment Date");
                QtyLine2_LT.SetRange("Source Document No.", SalesLine_LT."Document No.");
                QtyLine2_LT.SetRange("Line Type", QtyLine2_LT."Line Type"::Order);
                if QtyLine2_LT.IsEmpty() then begin
                    Clear(A_G);
                    Clear(AG_G);
                    SalesLine2_LT.Reset();
                    SalesLine2_LT.SetCurrentKey(
                    "Document Type", "Document No.", Type, "No.", "BET FN Size Run", "BET FN Size", "BET FN Colour", "BET FN Lot Code", "Location Code", "Shipment Date");

                    SalesLine2_LT.SetRange("Document Type", SalesLine_LT."Document Type");
                    SalesLine2_LT.SetRange("Document No.", SalesLine_LT."Document No.");
                    SalesLine2_LT.SetRange(Type, SalesLine2_LT.Type::Item);
                    SalesLine2_LT.SetRange("No.", SalesLine_LT."No.");
                    SalesLine2_LT.SetRange("BET FN Size Run", SalesLine_LT."BET FN Size Run");
                    SalesLine2_LT.SetRange("Location Code", CheckLocationCode_G);
                    SalesLine2_LT.SetRange("BET FN Colour", SalesLine_LT."BET FN Colour");
                    SalesLine2_LT.SetRange("Shipment Date", SalesLine_LT."Shipment Date");
                    SalesLine2_LT.Find('-');
                    for i_L := 1 to NosOfSizes_G do begin
                        SalesLine2_LT.SetRange("BET FN Size", G_G[i_L]);
                        SalesLine2_LT.CalcSums("Outstanding Quantity");
                        A_G[i_L] := SalesLine2_LT."Outstanding Quantity";
                        AG_G := AG_G + SalesLine2_LT."Outstanding Quantity";
                    end;
                    if AG_G <> 0 then
                        CreateOrderLine(SalesLine2_LT);
                end;
            until SalesLine_LT.Next() = 0;
    end;

    procedure CreateOrderLine(SalesLine_PT: Record "Sales Line")
    var
        Cust_LT: Record Customer;
        SalesHeader_LT: Record "Sales Header";
    begin
        QtyLine_GT.Init();
        QtyLine_GT."Item No." := SalesLine_PT."No.";
        QtyLine_GT.Colour := SalesLine_PT."BET FN Colour";
        QtyLine_GT."Size Run" := SalesLine_PT."BET FN Size Run";
        QtyLine_GT."Location Code" := SalesLine_PT."Location Code";
        QtyLine_GT.Date := SalesLine_PT."Shipment Date";

        QtyLine_GT."Line Type" := QtyLine_GT."Line Type"::Order;
        QtyLine_GT."User ID" := CopyStr(UserId(), 1, MaxStrLen(QtyLine_GT."User ID"));

        QtyLine_GT."Destination Type" := QtyLine_GT."Destination Type"::Customer;
        QtyLine_GT."Destination No." := SalesLine_PT."Sell-to Customer No.";

        QtyLine_GT."Source Document Type" := SalesLine_PT."Document Type";
        QtyLine_GT."Source Document No." := SalesLine_PT."Document No.";
        if SalesLine_PT."Document No." <> '' then begin
            if CompName_G <> '' then
                SalesHeader_LT.ChangeCompany(CompName_G);
            SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, SalesLine_PT."Document No.");
            Cust_LT.Get(SalesHeader_LT."Sell-to Customer No.");
            QtyLine_GT.Text := Cust_LT.Name;
        end;

        LineNo_G := LineNo_G + 100000;
        QtyLine_GT."Line No." := LineNo_G;
        if A_G[1] <> 0 then
            QtyLine_GT."Field 1" := Format(A_G[1]);
        if A_G[2] <> 0 then
            QtyLine_GT."Field 2" := Format(A_G[2]);
        if A_G[3] <> 0 then
            QtyLine_GT."Field 3" := Format(A_G[3]);
        if A_G[4] <> 0 then
            QtyLine_GT."Field 4" := Format(A_G[4]);
        if A_G[5] <> 0 then
            QtyLine_GT."Field 5" := Format(A_G[5]);
        if A_G[6] <> 0 then
            QtyLine_GT."Field 6" := Format(A_G[6]);
        if A_G[7] <> 0 then
            QtyLine_GT."Field 7" := Format(A_G[7]);
        if A_G[8] <> 0 then
            QtyLine_GT."Field 8" := Format(A_G[8]);
        if A_G[9] <> 0 then
            QtyLine_GT."Field 9" := Format(A_G[9]);
        if A_G[10] <> 0 then
            QtyLine_GT."Field 10" := Format(A_G[10]);
        if A_G[11] <> 0 then
            QtyLine_GT."Field 11" := Format(A_G[11]);
        if A_G[12] <> 0 then
            QtyLine_GT."Field 12" := Format(A_G[12]);
        if A_G[13] <> 0 then
            QtyLine_GT."Field 13" := Format(A_G[13]);
        if A_G[14] <> 0 then
            QtyLine_GT."Field 14" := Format(A_G[14]);
        if A_G[15] <> 0 then
            QtyLine_GT."Field 15" := Format(A_G[15]);
        if A_G[16] <> 0 then
            QtyLine_GT."Field 16" := Format(A_G[16]);
        if A_G[17] <> 0 then
            QtyLine_GT."Field 17" := Format(A_G[17]);
        if A_G[18] <> 0 then
            QtyLine_GT."Field 18" := Format(A_G[18]);
        if A_G[19] <> 0 then
            QtyLine_GT."Field 19" := Format(A_G[19]);
        if A_G[20] <> 0 then
            QtyLine_GT."Field 20" := Format(A_G[20]);
        if A_G[21] <> 0 then
            QtyLine_GT."Field 21" := Format(A_G[21]);
        if A_G[22] <> 0 then
            QtyLine_GT."Field 22" := Format(A_G[22]);
        if A_G[23] <> 0 then
            QtyLine_GT."Field 23" := Format(A_G[23]);
        if A_G[24] <> 0 then
            QtyLine_GT."Field 24" := Format(A_G[24]);
        if A_G[25] <> 0 then
            QtyLine_GT."Field 25" := Format(A_G[25]);
        if A_G[26] <> 0 then
            QtyLine_GT."Field 26" := Format(A_G[26]);
        if A_G[27] <> 0 then
            QtyLine_GT."Field 27" := Format(A_G[27]);
        if A_G[28] <> 0 then
            QtyLine_GT."Field 28" := Format(A_G[28]);
        if A_G[29] <> 0 then
            QtyLine_GT."Field 29" := Format(A_G[29]);
        if A_G[30] <> 0 then
            QtyLine_GT."Field 30" := Format(A_G[30]);
        if A_G[31] <> 0 then
            QtyLine_GT."Field 31" := Format(A_G[31]);
        if A_G[32] <> 0 then
            QtyLine_GT."Field 32" := Format(A_G[32]);
        if A_G[33] <> 0 then
            QtyLine_GT."Field 33" := Format(A_G[33]);
        if A_G[34] <> 0 then
            QtyLine_GT."Field 34" := Format(A_G[34]);
        if A_G[35] <> 0 then
            QtyLine_GT."Field 35" := Format(A_G[35]);
        if A_G[36] <> 0 then
            QtyLine_GT."Field 36" := Format(A_G[36]);
        if A_G[37] <> 0 then
            QtyLine_GT."Field 37" := Format(A_G[37]);
        if A_G[38] <> 0 then
            QtyLine_GT."Field 38" := Format(A_G[38]);
        if A_G[39] <> 0 then
            QtyLine_GT."Field 39" := Format(A_G[39]);
        if A_G[40] <> 0 then
            QtyLine_GT."Field 40" := Format(A_G[40]);
        QtyLine_GT."Total Quantity" := QtyLine_GT.CalculateSummary(QtyLine_GT);
        QtyLine_GT.Insert();
    end;

    procedure PurchOrders()
    var
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        CalculateLbl: Label 'Calculate';
    begin
        SetCompany();
        QtyLine_GT.DeleteAll();
        LineNo_G := 0;
        Item2_Gt.Get(Rec."Item No.");
        SizeRunsAssi_GT.SetCurrentKey("Item No.");
        SizeRunsAssi_GT.SetRange("Item No.", Item2_Gt."No.");
        if SizeRunsAssi_GT.FindSet() then begin
            DialogMgt_LC.OpenDialog(SizeRunsAssi_GT.Count(), CalculateLbl);
            repeat
                GetSizeRun();
                GetPurchOrders();
                DialogMgt_LC.UpdateDialog(0);
            until SizeRunsAssi_GT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    procedure GetPurchOrders()
    var
        QtyLine2_LT: Record "BET FN Whole Sale Availability";
        PurchLine2_LT: Record "Purchase Line";
        PurchLine_LT: Record "Purchase Line";
        IsHandled: Boolean;
        i_L: Integer;
        PurchaseLocationFilter_L: Text;
    begin
        PurchaseLocationFilter_L := LocationFilter_G;

        IsHandled := false;
        OnAfterGetPurchaseLocationFilterGetPurchOrders(PurchaseLocationFilter_L, LocationFilter_G, IsHandled);

        if CompName_G <> '' then begin
            PurchLine_LT.ChangeCompany(CompName_G);
            PurchLine2_LT.ChangeCompany(CompName_G);
        end;

        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document Type", "Document No.", Type, "No.", "BET FN Colour", "BET FN Size Run", "Expected Receipt Date",
                                "Location Code", "BET FN Size");
        PurchLine_LT.SetRange("Document Type", PurchLine_LT."Document Type"::Order);
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
        PurchLine_LT.SetRange("No.", Rec."Item No.");
        PurchLine_LT.SetRange("BET FN Colour", Rec."Colour Code");
        PurchLine_LT.SetFilter("Location Code", PurchaseLocationFilter_L);
        PurchLine_LT.SetRange("BET FN Size Run", SizeRunsAssi_GT."Size Run");
        PurchLine_LT.SetFilter("Outstanding Quantity", '<>0');

        if PurchLine_LT.Find('-') then
            repeat
                QtyLine2_LT.Reset();
                QtyLine2_LT.SetRange("Item No.", PurchLine_LT."No.");
                QtyLine2_LT.SetRange(Colour, PurchLine_LT."BET FN Colour");
                QtyLine2_LT.SetRange("Size Run", PurchLine_LT."BET FN Size Run");
                QtyLine2_LT.SetRange(Date, PurchLine_LT."Expected Receipt Date");
                QtyLine2_LT.SetRange("Source Document No.", PurchLine_LT."Document No.");
                QtyLine2_LT.SetRange("Line Type", QtyLine_GT."Line Type"::PurchOrder);
                if QtyLine2_LT.IsEmpty() then begin
                    Clear(A_G);
                    Clear(AG_G);
                    PurchLine2_LT.Reset();
                    PurchLine2_LT.SetCurrentKey("Document Type", "Document No.", Type, "No.", "BET FN Colour", "BET FN Size Run",
                                             "Expected Receipt Date", "Location Code", "BET FN Size");
                    PurchLine2_LT.SetRange("Document Type", PurchLine_LT."Document Type");
                    PurchLine2_LT.SetRange("Document No.", PurchLine_LT."Document No.");
                    PurchLine2_LT.SetRange(Type, PurchLine2_LT.Type::Item);
                    PurchLine2_LT.SetRange("No.", PurchLine_LT."No.");
                    PurchLine2_LT.SetRange("BET FN Size Run", PurchLine_LT."BET FN Size Run");
                    PurchLine2_LT.SetRange("BET FN Colour", PurchLine_LT."BET FN Colour");
                    PurchLine2_LT.SetRange("Expected Receipt Date", PurchLine_LT."Expected Receipt Date");

                    PurchLine2_LT.FindFirst();
                    for i_L := 1 to NosOfSizes_G do begin
                        PurchLine2_LT.SetRange("BET FN Size", G_G[i_L]);
                        PurchLine2_LT.CalcSums("Outstanding Quantity");
                        A_G[i_L] := PurchLine2_LT."Outstanding Quantity";
                        AG_G := AG_G + PurchLine2_LT."Outstanding Quantity";
                    end;
                    if AG_G <> 0 then
                        CreatePurchOrderLine(PurchLine2_LT);
                end;
            until PurchLine_LT.Next() = 0;
    end;

    procedure CreatePurchOrderLine(PurchLine_PT: Record "Purchase Line")
    var
        Purchheader_LT: Record "Purchase Header";
        Vendor_LT: Record Vendor;
    begin
        QtyLine_GT.Init();
        QtyLine_GT."Item No." := PurchLine_PT."No.";
        QtyLine_GT.Colour := PurchLine_PT."BET FN Colour";
        QtyLine_GT."Size Run" := PurchLine_PT."BET FN Size Run";
        QtyLine_GT."Location Code" := PurchLine_PT."Location Code";
        QtyLine_GT.Date := PurchLine_PT."Expected Receipt Date";

        QtyLine_GT."Line Type" := QtyLine_GT."Line Type"::PurchOrder;
        QtyLine_GT."User ID" := CopyStr(UserId(), 1, MaxStrLen(QtyLine_GT."User ID"));

        QtyLine_GT."Destination Type" := QtyLine_GT."Destination Type"::Vendor;
        QtyLine_GT."Destination No." := PurchLine_PT."Buy-from Vendor No.";

        QtyLine_GT."Source Document Type" := PurchLine_PT."Document Type";
        QtyLine_GT."Source Document No." := PurchLine_PT."Document No.";
        if PurchLine_PT."Document No." <> '' then begin
            if CompName_G <> '' then
                Purchheader_LT.ChangeCompany(CompName_G);
            Purchheader_LT.Get(Purchheader_LT."Document Type"::Order, PurchLine_PT."Document No.");
            Vendor_LT.Get(Purchheader_LT."Buy-from Vendor No.");
            QtyLine_GT.Text := Vendor_LT.Name;
        end;

        LineNo_G := LineNo_G + 100000;
        QtyLine_GT."Line No." := LineNo_G;
        if A_G[1] <> 0 then
            QtyLine_GT."Field 1" := Format(A_G[1]);
        if A_G[2] <> 0 then
            QtyLine_GT."Field 2" := Format(A_G[2]);
        if A_G[3] <> 0 then
            QtyLine_GT."Field 3" := Format(A_G[3]);
        if A_G[4] <> 0 then
            QtyLine_GT."Field 4" := Format(A_G[4]);
        if A_G[5] <> 0 then
            QtyLine_GT."Field 5" := Format(A_G[5]);
        if A_G[6] <> 0 then
            QtyLine_GT."Field 6" := Format(A_G[6]);
        if A_G[7] <> 0 then
            QtyLine_GT."Field 7" := Format(A_G[7]);
        if A_G[8] <> 0 then
            QtyLine_GT."Field 8" := Format(A_G[8]);
        if A_G[9] <> 0 then
            QtyLine_GT."Field 9" := Format(A_G[9]);
        if A_G[10] <> 0 then
            QtyLine_GT."Field 10" := Format(A_G[10]);
        if A_G[11] <> 0 then
            QtyLine_GT."Field 11" := Format(A_G[11]);
        if A_G[12] <> 0 then
            QtyLine_GT."Field 12" := Format(A_G[12]);
        if A_G[13] <> 0 then
            QtyLine_GT."Field 13" := Format(A_G[13]);
        if A_G[14] <> 0 then
            QtyLine_GT."Field 14" := Format(A_G[14]);
        if A_G[15] <> 0 then
            QtyLine_GT."Field 15" := Format(A_G[15]);
        if A_G[16] <> 0 then
            QtyLine_GT."Field 16" := Format(A_G[16]);
        if A_G[17] <> 0 then
            QtyLine_GT."Field 17" := Format(A_G[17]);
        if A_G[18] <> 0 then
            QtyLine_GT."Field 18" := Format(A_G[18]);
        if A_G[19] <> 0 then
            QtyLine_GT."Field 19" := Format(A_G[19]);
        if A_G[20] <> 0 then
            QtyLine_GT."Field 20" := Format(A_G[20]);
        if A_G[21] <> 0 then
            QtyLine_GT."Field 21" := Format(A_G[21]);
        if A_G[22] <> 0 then
            QtyLine_GT."Field 22" := Format(A_G[22]);
        if A_G[23] <> 0 then
            QtyLine_GT."Field 23" := Format(A_G[23]);
        if A_G[24] <> 0 then
            QtyLine_GT."Field 24" := Format(A_G[24]);
        if A_G[25] <> 0 then
            QtyLine_GT."Field 25" := Format(A_G[25]);
        if A_G[26] <> 0 then
            QtyLine_GT."Field 26" := Format(A_G[26]);
        if A_G[27] <> 0 then
            QtyLine_GT."Field 27" := Format(A_G[27]);
        if A_G[28] <> 0 then
            QtyLine_GT."Field 28" := Format(A_G[28]);
        if A_G[29] <> 0 then
            QtyLine_GT."Field 29" := Format(A_G[29]);
        if A_G[30] <> 0 then
            QtyLine_GT."Field 30" := Format(A_G[30]);
        if A_G[31] <> 0 then
            QtyLine_GT."Field 31" := Format(A_G[31]);
        if A_G[32] <> 0 then
            QtyLine_GT."Field 32" := Format(A_G[32]);
        if A_G[33] <> 0 then
            QtyLine_GT."Field 33" := Format(A_G[33]);
        if A_G[34] <> 0 then
            QtyLine_GT."Field 34" := Format(A_G[34]);
        if A_G[35] <> 0 then
            QtyLine_GT."Field 35" := Format(A_G[35]);
        if A_G[36] <> 0 then
            QtyLine_GT."Field 36" := Format(A_G[36]);
        if A_G[37] <> 0 then
            QtyLine_GT."Field 37" := Format(A_G[37]);
        if A_G[38] <> 0 then
            QtyLine_GT."Field 38" := Format(A_G[38]);
        if A_G[39] <> 0 then
            QtyLine_GT."Field 39" := Format(A_G[39]);
        if A_G[40] <> 0 then
            QtyLine_GT."Field 40" := Format(A_G[40]);
        QtyLine_GT."Total Quantity" := QtyLine_GT.CalculateSummary(QtyLine_GT);
        QtyLine_GT.Insert();
    end;

    local procedure LocationFilterGOnAfterValidate()
    begin
        Calculate();
    end;

    local procedure CurrentSeasonGOnAfterValidate()
    var
        Season_LT: Record "BET FN Season";
    begin
        if CurrentSeason_G = '' then
            CurrentSeason_G := FashionSetup_GT."Current Sales Season"
        else
            Season_LT.Get(CurrentSeason_G);
        Calculate();
    end;

    local procedure OnlyNegatGOnPush()
    begin
        TheoreticalInventory();
        NurNegativeWaehlenEnable := true;
        CurrPage.Subform.Page.ShowColumn(2);
    end;

    local procedure WithPlanGOnPush()
    begin
        NurNegativeWaehlenEnable := false;
        MitPlanAnzeigeEnable := true;
        GetAvailability();
        CurrPage.Subform.Page.ShowColumn(1);
    end;

    local procedure SalesOrderAnalysTypeGOnPush()
    begin
        Calculate();
    end;

    local procedure TheoInventoryAnalysTypeGOnPush()
    begin
        Calculate();
    end;

    local procedure AvailabilityAnalysTypeGOnPush()
    begin
        Calculate();
    end;

    local procedure InventoryAnalysTypeGOnPush()
    begin
        Calculate();
    end;

    local procedure OrderAnalysTypeGOnPush()
    begin
        Calculate();
    end;

    local procedure InventoryAnalysTypeGOnValidate()
    begin
        InventoryAnalysTypeGOnPush();
    end;

    local procedure AvailabilityAnalysTypeGOnValid()
    begin
        AvailabilityAnalysTypeGOnPush();
    end;

    local procedure TheoInventoryAnalysTypeGOnVali()
    begin
        TheoInventoryAnalysTypeGOnPush();
    end;

    local procedure SalesOrderAnalysTypeGOnValidat()
    begin
        SalesOrderAnalysTypeGOnPush();
    end;

    local procedure OrderAnalysTypeGOnValidate()
    begin
        OrderAnalysTypeGOnPush();
    end;

    local procedure ItemNoFilterOnAfterValidate()
    var
        Item_LT: Record Item;
        IsHandled: Boolean;
        Apostrophe_L: Char;
    begin
        OnBeforeItemNoFilterOnAfterValidate(ItemNoFilter, IsHandled);
        if IsHandled then
            exit;

        Clear(ItemNo2Filter);

        //Herausfiltern der Hochkomma aus Filterstring
        Apostrophe_L := 39;
        ItemNoFilter := DelChr(ItemNoFilter, '=', Format(Apostrophe_L));

        if ItemNoFilter <> '' then begin
            Item_LT.Get(CopyStr(ItemNoFilter, 1, 20)); //TODO: Check functionality if filter steing exceeds 20
            ItemNo2Filter := Item_LT."No. 2";
        end;
        if (ItemColour_G <> '') and (ItemNoFilter <> '') then
            Calculate();

        //CurrPage.SaveRecord();
    end;

    local procedure ItemNo2FilterOnAfterValidate()
    var
        Item_LT: Record Item;
        Apostrophe_L: Char;
    begin
        Clear(ItemNoFilter);

        //Herausfiltern der Hochkomma aus Filterstring
        Apostrophe_L := 39;
        ItemNo2Filter := DelChr(ItemNo2Filter, '=', Format(Apostrophe_L));

        if ItemNo2Filter <> '' then begin
            Item_LT.Reset();
            Item_LT.SetCurrentKey("No. 2");
            Item_LT.SetRange("No. 2", ItemNo2Filter);
            Item_LT.FindFirst();

            ItemNoFilter := Item_LT."No.";

        end;

        if (ItemColour_G <> '') and (ItemNoFilter <> '') then
            Calculate();

        //CurrPage.SaveRecord();
    end;

    local procedure ItemColourFilterOnAfterValidate()
    begin
        if (ItemColour_G <> '') and (ItemNoFilter <> '') then
            Calculate();
        CurrPage.Update(false);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCalculateInventoryBeforeCalcSumsOnValueEntry(var ValueEntry: Record "Value Entry"; var ItemVariantInventory: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCalculateTheoreticalInventoryBeforeCalcSumsOnValueEntry(var ValueEntry: Record "Value Entry"; var ItemVariantInventory: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCalculateChangesBeforeCalcSumsOnValueEntry(var ValueEntry: Record "Value Entry"; var ItemVariantInventory: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeItemNoFilterOnAfterValidate(var ItemNoFilter: Code[100]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalculateOrdersCalculateChanges(var PurchaseLocationFilter: Text; LocationFilter: Code[10]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetPurchaseLocationFilterGetPurchOrders(var PurchaseLocationFilter: Text; LocationFilter: Code[10]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetPurchaseLocationFilterCalculateInventory(var PurchaseLocationFilter: Text; LocationFilter: Code[10]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalcOutDatedPurchOrdes(var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnbeforeSetPurchaseFilter(var PurchaseLineDateFT: Text; EndDate: Date; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeShowColumnOrder(var IsHandled: Boolean)
    begin
    end;

    var
        UseAssignedColours: Boolean;
}

