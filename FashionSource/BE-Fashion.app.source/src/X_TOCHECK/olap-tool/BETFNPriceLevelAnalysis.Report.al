/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
report 5407619 "BET FN Price Level Analysis"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';
    ApplicationArea = All;
    UsageCategory = None;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/PriceLevelAnalysis.rdlc';
    Caption = 'Price Level Analysis';
    Extensible = true;
    Permissions = tabledata "BET FN Main Waregroup" = r,
        tabledata "BET FN OLAP Setup" = r,
        tabledata "BET FN Parameter Pr Lvl Analy" = rmi,
        tabledata "Date" = r,
        tabledata "Item Category" = r;

    dataset
    {
        dataitem("Integer"; "Integer")
        {
            DataItemTableView = sorting(Number);
            MaxIteration = 1;
            column(ReportName; ReportName)
            {
            }
            column(ServerName; ServerName)
            {
            }
            column(CompanyName; CompanyName)
            {
            }
        }
        dataitem(Parameter; "BET FN Parameter Pr Lvl Analy")
        {
            DataItemTableView = sorting("Request ID");
            column(KeyDateParameter; Parameter."Key Date")
            {
            }
            column(ItemFilterTextParameter; Parameter."Item Filter Text")
            {
            }
            column(BrandFilterTextParameter; Parameter."Brand Filter Text")
            {
            }
            column(LocationFilterTextParameter; Parameter."Location Filter Text")
            {
            }
            column(SeasonFilterTextParameter; Parameter."Season Filter Text")
            {
            }
            column(ItemCategoryFilterTextParameter; Parameter."Item Category Filter Text")
            {
            }
            column(MainWaregroupFilterTextParameter; Parameter."Main Waregroup Filter Text")
            {
            }
            column(DivisionFilterTextParameter; Parameter."Division Filter Text")
            {
            }
            column(VendorFilterTextParameter; Parameter."Vendor Filter Text")
            {
            }
            dataitem(Results; "BET FN Results Pr Lvl Analy")
            {
                DataItemLink = "Request ID" = field("Request ID");
                DataItemTableView = sorting("Rec ID");
                column(RecIDResults; Results."Rec ID")
                {
                }
                column(RequestIDResults; Results."Request ID")
                {
                }
                column(KeyDateResults; Results."Key Date")
                {
                }
                column(MainWaregroupResults; Results."Main Waregroup")
                {
                }
                column(ItemCategoryResults; Results."Item Category")
                {
                }
                column(PriceClassResults; Results."Price Class")
                {
                }
                column(PriceAreaResults; Results."Price Area")
                {
                }
                column(FromSalesPriceLevelResults; Results."From Sales Price Level")
                {
                }
                column(ToSalesPriceLevelResults; Results."To Sales Price Level")
                {
                }
                column(InventoryQuantityResults; Results."Inventory Quantity")
                {
                }
                column(InventoryCostAmountResults; Results."Inventory Cost Amount")
                {
                }
                column(KeyDateSalesQuantityResults; Results."Key Date Sales Quantity")
                {
                }
                column(KeyDateSalesGrossAmountResults; Results."Key Date Sales Gross Amount")
                {
                }
                column(KeyDateSalesGrossProfitResults; Results."Key Date Sales Gross Profit")
                {
                }
                column(MonthSalesQuantityResults; Results."Month Sales Quantity")
                {
                }
                column(MonthSalesGrossAmountResults; Results."Month Sales Gross Amount")
                {
                }
                column(MonthSalesGrossProfitResults; Results."Month Sales Gross Profit")
                {
                }
                column(YearSalesQuantityResults; Results."Year Sales Quantity")
                {
                }
                column(YearSalesGrossAmountResults; Results."Year Sales Gross Amount")
                {
                }
                column(YearSalesGrossProfitResults; Results."Year Sales Gross Profit")
                {
                }
                column(InventoryDateText; InventoryDateText)
                {
                }
                column(YearText; YearText)
                {
                }
                column(MonthText; MonthText)
                {
                }
                column(ItemCatDescr; ItemCatDescr)
                {
                }
                column(MainWaregroupDescr; MainWaregroupDescr)
                {
                }
                column(EvaluationPeriodText; EvaluationPeriodText)
                {
                }

                trigger OnAfterGetRecord()
                var
                    MainWaregroup: Record "BET FN Main Waregroup";
                    ItemCategory: Record "Item Category";
                begin
                    if ItemCategory.Get("Item Category") then
                        ItemCatDescr := ItemCategory.Description
                    else
                        ItemCatDescr := '';

                    if MainWaregroup.Get("Main Waregroup") then
                        MainWaregroupDescr := MainWaregroup.Description
                    else
                        MainWaregroupDescr := '';
                end;

                trigger OnPreDataItem()
                begin
                    Reset();
                    SetRange("Request ID", BETFNParameterPrLvlAnaly."Request ID");  //TEST -> wieder einkommentieren!!!!!!!!!!!!!!!!!!!!!!!!!
                    //SetRange("Request ID",1);  //TEST -> wieder auskommentieren!!!!!!!!!!!!!!!!!!!!!!!!!
                end;
            }

            trigger OnPreDataItem()
            begin
                Reset();
                SetRange("Request ID", BETFNParameterPrLvlAnaly."Request ID");  //TEST -> wieder einkommentieren!!!!!!!!!!!!!!!!!!!!!!!!!
                //SetRange("Request ID",1);  //TEST -> wieder auskommentieren!!!!!!!!!!!!!!!!!!!!!!!!!
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(Content)
            {
                group("Evaluation Period")
                {
                    Caption = 'Evaluation Period';
                    field("Key Date"; KeyDate)
                    {
                        ApplicationArea = All;
                        Caption = 'Key Date';
                        NotBlank = true;
                        ToolTip = 'Specifies the value of the Key Date field.';
                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckStartDate(KeyDate);
                        end;
                    }
                }
                group("Filter")
                {
                    Caption = 'Filter';
                    field(Item; ItemFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Item';
                        Editable = true;
                        HideValue = false;
                        ToolTip = 'Specifies the value of the Item field.';
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            ItemList: Page "Item List";
                        begin
                            ItemList.LookupMode(true);
                            if ItemList.RunModal() = Action::LookupOK then begin
                                Text := ItemList.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckItemFilter(ItemFilterText);
                        end;
                    }
                    field(Brand; BrandFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Brand';
                        ToolTip = 'Specifies the value of the Brand field.';
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            BrandsList: Page "BET FN Brands List";
                        begin
                            BrandsList.LookupMode(true);
                            if BrandsList.RunModal() = Action::LookupOK then begin
                                Text := BrandsList.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckBrandFilter(BrandFilterText);
                        end;
                    }
                    field(Division; DivisionFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Division';
                        ToolTip = 'Specifies the value of the Division field.';
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            Division: Page "BET FN Division";
                        begin
                            Division.LookupMode(true);
                            if Division.RunModal() = Action::LookupOK then begin
                                Text := Division.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckDivisionFilter(DivisionFilterText);
                        end;
                    }
                    field("Item Category"; ItemCategoryFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Item Category';
                        ToolTip = 'Specifies the value of the Item Category field.';
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            ItemCategories: Page "Item Categories";
                        begin
                            ItemCategories.LookupMode(true);
                            if ItemCategories.RunModal() = Action::LookupOK then begin
                                Text := ItemCategories.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckItemCategoryFilter(ItemCategoryFilterText);
                        end;
                    }
                    field(Location; LocationFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Location';
                        ToolTip = 'Specifies the value of the Location field.';
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            LocationList: Page "Location List";
                        begin
                            LocationList.LookupMode(true);
                            if LocationList.RunModal() = Action::LookupOK then begin
                                Text := LocationList.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckLocationFilter(LocationFilterText);
                        end;
                    }
                    field("Main Waregroup"; MainWaregroupFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Main Waregroup';
                        ToolTip = 'Specifies the value of the Main Waregroup field.';
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            MainWaregroup: Page "BET FN Main Waregroup";
                        begin
                            MainWaregroup.LookupMode(true);
                            if MainWaregroup.RunModal() = Action::LookupOK then begin
                                Text := MainWaregroup.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckMainWaregroupFilter(MainWaregroupFilterText);
                        end;
                    }
                    field(Season; SeasonFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Season';
                        ToolTip = 'Specifies the value of the Season field.';
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            Season: Page "BET FN Season";
                        begin
                            Season.LookupMode(true);
                            if Season.RunModal() = Action::LookupOK then begin
                                Text := Season.GetSelectionFilter_FN();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckSeasonFilter(SeasonFilterText);
                        end;
                    }
                    field(Vendor; VendorFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Vendor';
                        ToolTip = 'Specifies the value of the Vendor field.';
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            VendorList: Page "Vendor List";
                        begin
                            VendorList.LookupMode(true);
                            if VendorList.RunModal() = Action::LookupOK then begin
                                Text := VendorList.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckVendorFilter(VendorFilterText);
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
        BrandFilterLbl = 'Brand Filter';
        CostAmountLbl = 'Cost Amount';
        CustomerFilterLbl = 'Customer Filter';
        DescriptionLbl = 'Description';
        DivisionFilterLbl = 'Division Filter';
        EvaluationPeriodLbl = 'Evaluation Period';
        GrossAmountLbl = 'Gross Amount';
        GrossProfitLbl = 'Gross Profit';
        GrossProfitPctgLbl = 'GP %';
        InventoryLbl = 'Inventory';
        ItemCategoryLbl = 'Item Cat.';
        ItemCategoryFilterLbl = 'Item Category Filter';
        ItemFilterLbl = 'Item Filter';
        KeyDate = 'Key Date';
        LocationFilterLbl = 'Location Filter';
        MainWaregroupLbl = 'Main Waregroup';
        MainWaregroupFilterLbl = 'Main Waregroup Filter';
        OfLbl = 'of';
        OverallLbl = 'Overall';
        PageLbl = 'Page';
        PriceLevelLbl = 'Price Level';
        QuantityLbl = 'Quantity';
        SalesLbl = 'Sales';
        SeasonFilterLbl = 'Season Filter';
        SumLbl = 'Sum';
        UpToAndIncludingLbl = 'up to and including';
        VendorFilterLbl = 'Vendor Filter';
    }

    trigger OnPostReport()
    begin
        //TEST -> wieder einkommentieren!!!!!!!!!!!!!!!!!!!!!!!!!
        //ResultsPriceLevelAnalysis.SetRange("Request ID",ParamPriceLevelAnalysis."Request ID");
        //ResultsPriceLevelAnalysis.DeleteAll();
        //TEST -> wieder einkommentieren!!!!!!!!!!!!!!!!!!!!!!!!!
    end;

    trigger OnPreReport()
    var
        MonthDate: Record Date;
        YearDate: Record Date;
        BETFNOLAPMgtLocal: Codeunit "BET FN OLAP Mgt";
        Month: Date;
        Year: Date;
        CompanyTxt: Label 'Company';
    begin
        ListID := 0;
        RequestID := 0;
        ReportName := CurrReport.ObjectId();
        ReportName := DelStr(ReportName, 1, 7);
        CompanyName := StrSubstNo('%1: %2', CompanyTxt, CompanyName());
        ServerName := StrSubstNo('%1', WorkDate());

        //Setuptabelle auf Pflichtfelder prüfen
        BETFNOLAPSetup.Get();
        BETFNOLAPSetup.TestField("OLEDB User");
        BETFNOLAPSetup.TestField("OLEDB PW");
        BETFNOLAPSetup.TestField("Connection Timeout");
        BETFNOLAPSetup.TestField("Command Timeout");

        //Steuerzeichen zum Ersetzen der Hochkommas
        Apostrophe := 39;

        //Datumstexte
        if KeyDate = 0D then
            KeyDate := WorkDate();

        Month := CalcDate('<CM-1M+1D>', KeyDate);
        Year := CalcDate('<CY-1Y+1D>', KeyDate);

        MonthDate.Reset();
        MonthDate.Get(MonthDate."Period Type"::Month, Month);
        MonthText := MonthDate."Period Name";
        InventoryDateText := Format(MonthDate."Period Start");

        YearDate.Reset();
        YearDate.Get(YearDate."Period Type"::Year, Year);
        YearText := YearDate."Period Name";
        EvaluationPeriodText := StrSubstNo('%1 - %2', YearDate."Period Start", KeyDate);

        //neuen Datensatz in Parametertabelle anlegen
        BETFNParameterPrLvlAnaly.Reset();
        BETFNParameterPrLvlAnaly.ReadIsolation := BETFNParameterPrLvlAnaly.ReadIsolation::UpdLock;

        if BETFNParameterPrLvlAnaly.FindLast() then
            RequestID := BETFNParameterPrLvlAnaly."Request ID";

        RequestID := RequestID + 1;

        BETFNParameterPrLvlAnaly.Init();
        BETFNParameterPrLvlAnaly."Request ID" := RequestID;
        BETFNParameterPrLvlAnaly."List ID" := ListID;
        BETFNParameterPrLvlAnaly."Key Date" := KeyDate;
        BETFNParameterPrLvlAnaly."Brand Filter Text" := DelChr(BrandFilterText, '=', Format(Apostrophe));
        BETFNParameterPrLvlAnaly."Division Filter Text" := DelChr(DivisionFilterText, '=', Format(Apostrophe));
        BETFNParameterPrLvlAnaly."Item Filter Text" := DelChr(ItemFilterText, '=', Format(Apostrophe));
        BETFNParameterPrLvlAnaly."Item Category Filter Text" := DelChr(ItemCategoryFilterText, '=', Format(Apostrophe));
        BETFNParameterPrLvlAnaly."Location Filter Text" := DelChr(LocationFilterText, '=', Format(Apostrophe));
        BETFNParameterPrLvlAnaly."Main Waregroup Filter Text" := DelChr(MainWaregroupFilterText, '=', Format(Apostrophe));
        BETFNParameterPrLvlAnaly."Season Filter Text" := DelChr(SeasonFilterText, '=', Format(Apostrophe));
        BETFNParameterPrLvlAnaly."Vendor Filter Text" := DelChr(VendorFilterText, '=', Format(Apostrophe));
        BETFNParameterPrLvlAnaly.Insert();

        //Trigger ansteuern
        BETFNParameterPrLvlAnaly.Processed := true;
        BETFNParameterPrLvlAnaly.Modify();

        //TEST --> wieder auskommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!
        BETFNOLAPMgtLocal.FillTable5407661WithRandomValues(RequestID);
        //TEST --> wieder auskommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!
    end;

    var
        // ResultsPriceLevelAnalysis: Record "Results Price Level Analysis";
        BETFNOLAPSetup: Record "BET FN OLAP Setup";
        BETFNParameterPrLvlAnaly: Record "BET FN Parameter Pr Lvl Analy";
        BETFNOLAPMgt: Codeunit "BET FN OLAP Mgt";
        Apostrophe: Char;
        KeyDate: Date;
        ListID: Integer;
        RequestID: Integer;
        CompanyName: Text;
        EvaluationPeriodText: Text;
        InventoryDateText: Text;
        ItemCatDescr: Text;
        MainWaregroupDescr: Text;
        MonthText: Text;
        ReportName: Text;
        ServerName: Text;
        YearText: Text;
        BrandFilterText: Text[250];
        DivisionFilterText: Text[250];
        ItemCategoryFilterText: Text[250];
        ItemFilterText: Text[250];
        LocationFilterText: Text[250];
        MainWaregroupFilterText: Text[250];
        SeasonFilterText: Text[250];
        VendorFilterText: Text[250];
}

