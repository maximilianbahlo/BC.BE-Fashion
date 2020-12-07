/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
report 5407619 "BET FN Price Level Analysis"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/PriceLevelAnalysis.rdlc';
    Caption = 'Price Level Analysis';

    dataset
    {
        dataitem("Integer"; "Integer")
        {
            DataItemTableView = SORTING(Number);
            MaxIteration = 1;
            column(ReportName_G; ReportName_G)
            {
            }
            column(ServerName_G; ServerName_G)
            {
            }
            column(CompanyName_G; CompanyName_G)
            {
            }
        }
        dataitem(Parameter; "BET FN Parameter Pr Lvl Analy ")
        {
            DataItemTableView = SORTING("Request ID");
            column(KeyDate_Parameter; Parameter."Key Date")
            {
            }
            column(ItemFilterText_Parameter; Parameter."Item Filter Text")
            {
            }
            column(BrandFilterText_Parameter; Parameter."Brand Filter Text")
            {
            }
            column(LocationFilterText_Parameter; Parameter."Location Filter Text")
            {
            }
            column(SeasonFilterText_Parameter; Parameter."Season Filter Text")
            {
            }
            column(ItemCategoryFilterText_Parameter; Parameter."Item Category Filter Text")
            {
            }
            column(MainWaregroupFilterText_Parameter; Parameter."Main Waregroup Filter Text")
            {
            }
            column(DivisionFilterText_Parameter; Parameter."Division Filter Text")
            {
            }
            column(VendorFilterText_Parameter; Parameter."Vendor Filter Text")
            {
            }
            dataitem(Results; "BET FN Results Pr Lvl Analy ")
            {
                DataItemLink = "Request ID" = FIELD("Request ID");
                DataItemTableView = SORTING("Rec ID");
                column(RecID_Results; Results."Rec ID")
                {
                }
                column(RequestID_Results; Results."Request ID")
                {
                }
                column(KeyDate_Results; Results."Key Date")
                {
                }
                column(MainWaregroup_Results; Results."Main Waregroup")
                {
                }
                column(ItemCategory_Results; Results."Item Category")
                {
                }
                column(PriceClass_Results; Results."Price Class")
                {
                }
                column(PriceArea_Results; Results."Price Area")
                {
                }
                column(FromSalesPriceLevel_Results; Results."From Sales Price Level")
                {
                }
                column(ToSalesPriceLevel_Results; Results."To Sales Price Level")
                {
                }
                column(InventoryQuantity_Results; Results."Inventory Quantity")
                {
                }
                column(InventoryCostAmount_Results; Results."Inventory Cost Amount")
                {
                }
                column(KeyDateSalesQuantity_Results; Results."Key Date Sales Quantity")
                {
                }
                column(KeyDateSalesGrossAmount_Results; Results."Key Date Sales Gross Amount")
                {
                }
                column(KeyDateSalesGrossProfit_Results; Results."Key Date Sales Gross Profit")
                {
                }
                column(MonthSalesQuantity_Results; Results."Month Sales Quantity")
                {
                }
                column(MonthSalesGrossAmount_Results; Results."Month Sales Gross Amount")
                {
                }
                column(MonthSalesGrossProfit_Results; Results."Month Sales Gross Profit")
                {
                }
                column(YearSalesQuantity_Results; Results."Year Sales Quantity")
                {
                }
                column(YearSalesGrossAmount_Results; Results."Year Sales Gross Amount")
                {
                }
                column(YearSalesGrossProfit_Results; Results."Year Sales Gross Profit")
                {
                }
                column(InventoryDateText_G; InventoryDateText_G)
                {
                }
                column(YearText_G; YearText_G)
                {
                }
                column(MonthText_G; MonthText_G)
                {
                }
                column(ItemCatDescr_G; ItemCatDescr_G)
                {
                }
                column(MainWaregroupDescr_G; MainWaregroupDescr_G)
                {
                }
                column(EvaluationPeriodText_G; EvaluationPeriodText_G)
                {
                }

                trigger OnAfterGetRecord()
                var
                    ItemCategory_LT: Record "Item Category";
                    MainWaregroup_LT: Record "BET FN Main Waregroup";
                begin
                    if ItemCategory_LT.Get("Item Category") then
                        ItemCatDescr_G := ItemCategory_LT.Description
                    else
                        ItemCatDescr_G := '';

                    if MainWaregroup_LT.Get("Main Waregroup") then
                        MainWaregroupDescr_G := MainWaregroup_LT.Description
                    else
                        MainWaregroupDescr_G := '';
                end;

                trigger OnPreDataItem()
                begin
                    Reset();
                    SetRange("Request ID", ParamPriceLevelAnalysis_GT."Request ID");  //TEST -> wieder einkommentieren!!!!!!!!!!!!!!!!!!!!!!!!!
                    //SETRANGE("Request ID",1);  //TEST -> wieder auskommentieren!!!!!!!!!!!!!!!!!!!!!!!!!
                end;
            }

            trigger OnPreDataItem()
            begin
                Reset();
                SetRange("Request ID", ParamPriceLevelAnalysis_GT."Request ID");  //TEST -> wieder einkommentieren!!!!!!!!!!!!!!!!!!!!!!!!!
                //SETRANGE("Request ID",1);  //TEST -> wieder auskommentieren!!!!!!!!!!!!!!!!!!!!!!!!!
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group("Evaluation Period")
                {
                    Caption = 'Evaluation Period';
                    field("Key Date"; KeyDate_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Key Date';
                        NotBlank = true;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckStartDate(KeyDate_G);
                        end;
                    }
                }
                group("Filter")
                {
                    Caption = 'Filter';
                    field(Item; ItemFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Item';
                        Editable = true;
                        HideValue = false;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            ItemList_LP: Page "Item List";
                        begin
                            ItemList_LP.LookupMode(true);
                            if ItemList_LP.RunModal() = Action::LookupOK then begin
                                Text := ItemList_LP.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckItemFilter(ItemFilterText_G);
                        end;
                    }
                    field(Brand; BrandFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Brand';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            BrandsList_LP: Page "BET FN Brands List";
                        begin
                            BrandsList_LP.LookupMode(true);
                            if BrandsList_LP.RunModal() = Action::LookupOK then begin
                                Text := BrandsList_LP.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckBrandFilter(BrandFilterText_G);
                        end;
                    }
                    field(Division; DivisionFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Division';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            Division_LP: Page "BET FN Division";
                        begin
                            Division_LP.LookupMode(true);
                            if Division_LP.RunModal() = Action::LookupOK then begin
                                Text := Division_LP.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckDivisionFilter(DivisionFilterText_G);
                        end;
                    }
                    field("Item Category"; ItemCategoryFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Item Category';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            ItemCategories_LP: Page "Item Categories";
                        begin
                            ItemCategories_LP.LookupMode(true);
                            if ItemCategories_LP.RunModal() = Action::LookupOK then begin
                                Text := ItemCategories_LP.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckItemCategoryFilter(ItemCategoryFilterText_G);
                        end;
                    }
                    field(Location; LocationFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Location';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            LocationList_LP: Page "Location List";
                        begin
                            LocationList_LP.LookupMode(true);
                            if LocationList_LP.RunModal() = Action::LookupOK then begin
                                Text := LocationList_LP.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckLocationFilter(LocationFilterText_G);
                        end;
                    }
                    field("Main Waregroup"; MainWaregroupFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Main Waregroup';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            MainWaregroup_LP: Page "BET FN Main Waregroup";
                        begin
                            MainWaregroup_LP.LookupMode(true);
                            if MainWaregroup_LP.RunModal() = Action::LookupOK then begin
                                Text := MainWaregroup_LP.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckMainWaregroupFilter(MainWaregroupFilterText_G);
                        end;
                    }
                    field(Season; SeasonFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Season';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            Season_LP: Page "BET FN Season";
                        begin
                            Season_LP.LookupMode(true);
                            if Season_LP.RunModal() = Action::LookupOK then begin
                                Text := Season_LP.GetSelectionFilter_FN();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckSeasonFilter(SeasonFilterText_G);
                        end;
                    }
                    field(Vendor; VendorFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Vendor';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            VendorList_LP: Page "Vendor List";
                        begin
                            VendorList_LP.LookupMode(true);
                            if VendorList_LP.RunModal() = Action::LookupOK then begin
                                Text := VendorList_LP.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckVendorFilter(VendorFilterText_G);
                        end;
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
        BrandFilter_Lbl = 'Brand Filter';
        CostAmount_Lbl = 'Cost Amount';
        CustomerFilter_Lbl = 'Customer Filter';
        Description_Lbl = 'Description';
        DivisionFilter_Lbl = 'Division Filter';
        EvaluationPeriod_Lbl = 'Evaluation Period';
        GrossAmount_Lbl = 'Gross Amount';
        GrossProfit_Lbl = 'Gross Profit';
        GrossProfitPctg_Lbl = 'GP %';
        Inventory_Lbl = 'Inventory';
        ItemCategory_Lbl = 'Item Cat.';
        ItemCategoryFilter_Lbl = 'Item Category Filter';
        ItemFilter_Lbl = 'Item Filter';
        KeyDate_L = 'Key Date';
        LocationFilter_Lbl = 'Location Filter';
        MainWaregroup_Lbl = 'Main Waregroup';
        MainWaregroupFilter_Lbl = 'Main Waregroup Filter';
        Of_Lbl = 'of';
        Overall_Lbl = 'Overall';
        Page_Lbl = 'Page';
        PriceLevel_Lbl = 'Price Level';
        Quantity_Lbl = 'Quantity';
        Sales_Lbl = 'Sales';
        SeasonFilter_Lbl = 'Season Filter';
        Sum_Lbl = 'Sum';
        UpToAndIncluding_Lbl = 'up to and including';
        VendorFilter_Lbl = 'Vendor Filter';
    }

    trigger OnPostReport()
    begin
        //TEST -> wieder einkommentieren!!!!!!!!!!!!!!!!!!!!!!!!!
        //ResultsPriceLevelAnalysis_GT.SetRange("Request ID",ParamPriceLevelAnalysis_GT."Request ID");
        //ResultsPriceLevelAnalysis_GT.DeleteAll();
        //TEST -> wieder einkommentieren!!!!!!!!!!!!!!!!!!!!!!!!!
    end;

    trigger OnPreReport()
    var
        MonthDate_LT: Record Date;
        YearDate_LT: Record Date;
        OLAPManagement_LC: Codeunit "BET FN OLAP Mgt";
        Month_L: Date;
        Year_L: Date;
        CompanyTxt: Label 'Company';
    begin
        RequestID_G := 0;
        ReportName_G := CurrReport.ObjectId();
        ReportName_G := DelStr(ReportName_G, 1, 7);
        CompanyName_G := StrSubstNo('%1: %2', CompanyTxt, CompanyName());
        ServerName_G := StrSubstNo('%1', WorkDate());

        //Setuptabelle auf Pflichtfelder prüfen
        OLAPSetup_GT.Get();
        OLAPSetup_GT.TestField("OLEDB User");
        OLAPSetup_GT.TestField("OLEDB PW");
        OLAPSetup_GT.TestField("Connection Timeout");
        OLAPSetup_GT.TestField("Command Timeout");

        //Steuerzeichen zum Ersetzen der Hochkommas
        Apostrophe_G := 39;

        //Datumstexte
        if KeyDate_G = 0D then
            KeyDate_G := WorkDate();

        Month_L := CalcDate('<CM-1M+1D>', KeyDate_G);
        Year_L := CalcDate('<CY-1Y+1D>', KeyDate_G);

        MonthDate_LT.Reset();
        MonthDate_LT.Get(MonthDate_LT."Period Type"::Month, Month_L);
        MonthText_G := MonthDate_LT."Period Name";
        InventoryDateText_G := Format(MonthDate_LT."Period Start");

        YearDate_LT.Reset();
        YearDate_LT.Get(YearDate_LT."Period Type"::Year, Year_L);
        YearText_G := YearDate_LT."Period Name";
        EvaluationPeriodText_G := StrSubstNo('%1 - %2', YearDate_LT."Period Start", KeyDate_G);

        //neuen Datensatz in Parametertabelle anlegen
        ParamPriceLevelAnalysis_GT.Reset();
        ParamPriceLevelAnalysis_GT.LockTable();
        if ParamPriceLevelAnalysis_GT.FindLast() then
            RequestID_G := ParamPriceLevelAnalysis_GT."Request ID";
        RequestID_G := RequestID_G + 1;

        ParamPriceLevelAnalysis_GT.Init();
        ParamPriceLevelAnalysis_GT."Request ID" := RequestID_G;
        ParamPriceLevelAnalysis_GT."List ID" := ListID_G;
        ParamPriceLevelAnalysis_GT."Key Date" := KeyDate_G;
        ParamPriceLevelAnalysis_GT."Brand Filter Text" := DelChr(BrandFilterText_G, '=', Format(Apostrophe_G));
        ParamPriceLevelAnalysis_GT."Division Filter Text" := DelChr(DivisionFilterText_G, '=', Format(Apostrophe_G));
        ParamPriceLevelAnalysis_GT."Item Filter Text" := DelChr(ItemFilterText_G, '=', Format(Apostrophe_G));
        ParamPriceLevelAnalysis_GT."Item Category Filter Text" := DelChr(ItemCategoryFilterText_G, '=', Format(Apostrophe_G));
        ParamPriceLevelAnalysis_GT."Location Filter Text" := DelChr(LocationFilterText_G, '=', Format(Apostrophe_G));
        ParamPriceLevelAnalysis_GT."Main Waregroup Filter Text" := DelChr(MainWaregroupFilterText_G, '=', Format(Apostrophe_G));
        ParamPriceLevelAnalysis_GT."Season Filter Text" := DelChr(SeasonFilterText_G, '=', Format(Apostrophe_G));
        ParamPriceLevelAnalysis_GT."Vendor Filter Text" := DelChr(VendorFilterText_G, '=', Format(Apostrophe_G));
        ParamPriceLevelAnalysis_GT.Insert();

        //Trigger ansteuern
        ParamPriceLevelAnalysis_GT.Processed := true;
        ParamPriceLevelAnalysis_GT.Modify();

        //TEST --> wieder auskommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!
        OLAPManagement_LC.FillTable5407661WithRandomValues(RequestID_G);
        //TEST --> wieder auskommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!
    end;

    var
        ParamPriceLevelAnalysis_GT: Record "BET FN Parameter Pr Lvl Analy ";
        // ResultsPriceLevelAnalysis_GT: Record "Results Price Level Analysis";
        OLAPSetup_GT: Record "BET FN OLAP Setup";
        OLAPManagement_GC: Codeunit "BET FN OLAP Mgt";
        Apostrophe_G: Char;
        ListID_G: Integer;
        RequestID_G: Integer;
        BrandFilterText_G: Text;
        DivisionFilterText_G: Text;
        ItemFilterText_G: Text;
        ItemCategoryFilterText_G: Text;
        LocationFilterText_G: Text;
        MainWaregroupFilterText_G: Text;
        SeasonFilterText_G: Text;
        VendorFilterText_G: Text;
        ReportName_G: Text;
        ServerName_G: Text;
        CompanyName_G: Text;
        KeyDate_G: Date;
        MonthText_G: Text;
        InventoryDateText_G: Text;
        YearText_G: Text;
        ItemCatDescr_G: Text;
        MainWaregroupDescr_G: Text;
        EvaluationPeriodText_G: Text;

    [Scope('OnPrem')]
    procedure SetListID(ListID_P: Integer)
    begin
        ListID_G := ListID_P;
    end;
}

