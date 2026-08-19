/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
report 5407617 "BET FN Order Analysis"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';
    ApplicationArea = All;
    UsageCategory = None;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/OrderAnalysis.rdlc';
    Caption = 'Orders by Vendors';
    Extensible = true;
    Permissions = tabledata "BET FN OLAP Setup" = r,
        tabledata "BET FN Parameter Order Analy" = rmi,
        tabledata "Item" = r,
        tabledata "Vendor" = r;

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
        dataitem(Parameter; "BET FN Parameter Order Analy")
        {
            DataItemTableView = sorting("Request ID");
            MaxIteration = 1;
            column(DeliveryDatefromParameter; Parameter."Delivery Date from")
            {
            }
            column(DeliveryDatetoParameter; Parameter."Delivery Date to")
            {
            }
            column(OrderDatefromParameter; Parameter."Order Date from")
            {
            }
            column(OrderDatetoParameter; Parameter."Order Date to")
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
            column(OrderTypeFilterTextParameter; Parameter."Order Type Filter Text")
            {
            }
            column(DeliveryDateFilterText; DeliveryDateFilterText)
            {
            }
            column(OrderDateFilterText; OrderDateFilterText)
            {
            }
            dataitem(Results; "BET FN Results Order Analysis")
            {
                DataItemLink = "Request ID" = field("Request ID");
                DataItemTableView = sorting("Rec ID");
                column(RecIDResults; Results."Rec ID")
                {
                }
                column(RequestIDResults; Results."Request ID")
                {
                }
                column(ItemNoResults; Results."Item No.")
                {
                }
                column(ColourCodeResults; Results."Colour Code")
                {
                }
                column(SizeResults; Results.Size)
                {
                }
                column(VendorNoResults; Results."Vendor No.")
                {
                }
                column(SeasonCodeResults; Results."Season Code")
                {
                }
                column(OrderCodeResults; Results."Order Code")
                {
                }
                column(DocumentNoResults; Results."Document No.")
                {
                }
                column(OrderDateResults; Results."Order Date")
                {
                }
                column(DeliveryDateResults; Results."Delivery Date")
                {
                }
                column(TotalQuantityResults; Results."Total Quantity")
                {
                }
                column(QuantityOutstOrderResults; Results."Quantity Outst. Order")
                {
                }
                column(QuantityAdviceResults; Results."Quantity Advice")
                {
                }
                column(TotalAmountResults; Results."Total Amount")
                {
                }
                column(AmountOutstOrderResults; Results."Amount Outst. Order")
                {
                }
                column(SalesGrossAmountResults; Results."Sales Gross Amount")
                {
                }
                column(SalesGrossProfitResults; Results."Sales Gross Profit")
                {
                }
                column(ItemDescription; ItemDescription)
                {
                }
                column(VendorName; VendorName)
                {
                }
                column(ItemCategoryCode; ItemCategoryCode)
                {
                }
                column(Brand; BrandVar)
                {
                }

                trigger OnAfterGetRecord()
                var
                    Item: Record Item;
                    Vendor: Record Vendor;
                begin
                    if Item.Get("Item No.") then begin
                        ItemDescription := Item.Description;
                        ItemCategoryCode := Item."Item Category Code";
                        BrandVar := Item."BET FN Brand";
                    end else begin
                        ItemDescription := '';
                        ItemCategoryCode := '';
                        BrandVar := '';
                    end;

                    if Vendor.Get("Vendor No.") then
                        VendorName := Vendor.Name
                    else
                        VendorName := '';
                end;

                trigger OnPreDataItem()
                begin
                    Reset();
                    SetRange("Request ID", BETFNParameterOrderAnaly."Request ID");  //wieder einkommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!!
                    //SetRange("Request ID",1);  //nur für Test, wieder auskommentieren!!!!!!!!!!!!!!!!!!!!!!!!!
                end;
            }

            trigger OnAfterGetRecord()
            begin
                if (DeliveryDateFrom <> 0D) and (DeliveryDateTo <> 0D) then
                    DeliveryDateFilterText := StrSubstNo('%1 - %2', DeliveryDateFrom, DeliveryDateTo);

                if (DeliveryDateFrom <> 0D) and (DeliveryDateTo = 0D) then
                    DeliveryDateFilterText := Format(DeliveryDateFrom);

                if (DeliveryDateFrom = 0D) and (DeliveryDateTo <> 0D) then
                    DeliveryDateFilterText := Format(DeliveryDateTo);

                if (OrderDateFrom <> 0D) and (OrderDateTo <> 0D) then
                    OrderDateFilterText := StrSubstNo('%1 - %2', OrderDateFrom, OrderDateTo);

                if (OrderDateFrom <> 0D) and (OrderDateTo = 0D) then
                    OrderDateFilterText := Format(OrderDateFrom);

                if (OrderDateFrom = 0D) and (OrderDateTo <> 0D) then
                    OrderDateFilterText := Format(OrderDateTo);
            end;

            trigger OnPreDataItem()
            begin
                Reset();
                SetRange("Request ID", BETFNParameterOrderAnaly."Request ID");  //wieder einkommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!!
                //SetRange("Request ID",1);  //nur für Test, wieder auskommentieren!!!!!!!!!!!!!!!!!!!!!!!!!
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
                    field("from Delivery Date"; DeliveryDateFrom)
                    {
                        ApplicationArea = All;
                        Caption = 'from Delivery Date';
                        ToolTip = 'Specifies the value of the from Delivery Date field.';
                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckStartDate(DeliveryDateFrom);
                        end;
                    }
                    field("to Delivery Date"; DeliveryDateTo)
                    {
                        ApplicationArea = All;
                        Caption = 'to Delivery Date';
                        ToolTip = 'Specifies the value of the to Delivery Date field.';
                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckEndDate(DeliveryDateFrom, DeliveryDateTo);
                        end;
                    }
                    field("from Order Date"; OrderDateFrom)
                    {
                        ApplicationArea = All;
                        Caption = 'from Order Date';
                        ToolTip = 'Specifies the value of the from Order Date field.';
                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckStartDate(OrderDateFrom);
                        end;
                    }
                    field("to Order Date"; OrderDateTo)
                    {
                        ApplicationArea = All;
                        Caption = 'to Order Date';
                        ToolTip = 'Specifies the value of the to Order Date field.';
                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckEndDate(OrderDateFrom, OrderDateTo);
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
                    field("Order Type"; OrderTypeFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Order Type';
                        ToolTip = 'Specifies the value of the Order Type field.';
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            OrderTypes: Page "BET FN Order Types";
                        begin
                            OrderTypes.LookupMode(true);
                            if OrderTypes.RunModal() = Action::LookupOK then begin
                                Text := OrderTypes.GetSelectionFilter_FN();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckOrderTypeFilter(OrderTypeFilterText);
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
        AdviceLbl = 'Advice';
        AmountLbl = 'Amount';
        BrandLbl = 'Brand';
        BrandFilterLbl = 'Brand Filter';
        ColourLbl = 'Colour';
        DateLbl = 'Date';
        DeliveryDateLbl = 'Delivery Date';
        DeliveryDateFilterLbl = 'Delivery Date Filter';
        DescriptionLbl = 'Description';
        DivisionFilterLbl = 'Division Filter';
        EvaluationPeriodLbl = 'Evaluation Period';
        FromLbl = 'from';
        ItemLbl = 'Item';
        ItemCategoryLbl = 'Item Cat.';
        ItemCategoryFilterLbl = 'Item Category Filter';
        ItemFilterLbl = 'Item Filter';
        LocationFilterLbl = 'Location Filter';
        MainWaregroupFilterLbl = 'Main Waregroup Filter';
        MarginLbl = 'Margin';
        NoLbl = 'No.';
        OfLbl = 'of';
        OrderLbl = 'Order';
        OrderDateFilterLbl = 'Order Date Filter';
        OrderTypeLbl = 'Order Type';
        OrderTypeFilterLbl = 'Auftragsartenfilter';
        OutstandingLbl = 'Outstanding';
        OverallLbl = 'Overall';
        PageLbl = 'Page';
        QuantityLbl = 'Quantity';
        SizeLbl = 'Size';
        SeasonLbl = 'Season';
        SeasonFilterLbl = 'Season Filter';
        VendorLbl = 'Vendor';
        VendorFilterLbl = 'Vendor Filter';
    }

    trigger OnPostReport()
    begin
        //wieder einkommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!!
        //ResultsOrderAnalysis.SetRange("Request ID",ParamOrderAnalysis."Request ID");
        //ResultsOrderAnalysis.DeleteAll();
        //wieder einkommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!!
    end;

    trigger OnPreReport()
    var
        OLAPManagement: Codeunit "BET FN OLAP Mgt";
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

        //neuen Datensatz in Parametertabelle anlegen
        BETFNParameterOrderAnaly.Reset();
        BETFNParameterOrderAnaly.ReadIsolation := BETFNParameterOrderAnaly.ReadIsolation::UpdLock;

        if BETFNParameterOrderAnaly.FindLast() then
            RequestID := BETFNParameterOrderAnaly."Request ID";

        RequestID := RequestID + 1;

        BETFNParameterOrderAnaly.Init();
        BETFNParameterOrderAnaly."Request ID" := RequestID;
        BETFNParameterOrderAnaly."List ID" := ListID;
        BETFNParameterOrderAnaly."Delivery Date from" := DeliveryDateFrom;
        BETFNParameterOrderAnaly."Delivery Date to" := DeliveryDateTo;
        BETFNParameterOrderAnaly."Order Date from" := OrderDateFrom;
        BETFNParameterOrderAnaly."Order Date to" := OrderDateTo;
        BETFNParameterOrderAnaly."Brand Filter Text" := DelChr(BrandFilterText, '=', Format(Apostrophe));
        BETFNParameterOrderAnaly."Division Filter Text" := DelChr(DivisionFilterText, '=', Format(Apostrophe));
        BETFNParameterOrderAnaly."Item Filter Text" := DelChr(ItemFilterText, '=', Format(Apostrophe));
        BETFNParameterOrderAnaly."Item Category Filter Text" := DelChr(ItemCategoryFilterText, '=', Format(Apostrophe));
        BETFNParameterOrderAnaly."Location Filter Text" := DelChr(LocationFilterText, '=', Format(Apostrophe));
        BETFNParameterOrderAnaly."Main Waregroup Filter Text" := DelChr(MainWaregroupFilterText, '=', Format(Apostrophe));
        BETFNParameterOrderAnaly."Season Filter Text" := DelChr(SeasonFilterText, '=', Format(Apostrophe));
        BETFNParameterOrderAnaly."Vendor Filter Text" := DelChr(VendorFilterText, '=', Format(Apostrophe));
        BETFNParameterOrderAnaly."Order Type Filter Text" := DelChr(OrderTypeFilterText, '=', Format(Apostrophe));
        BETFNParameterOrderAnaly.Insert();

        //Trigger ansteuern
        BETFNParameterOrderAnaly.Processed := true;
        BETFNParameterOrderAnaly.Modify();

        //TEST --> wieder auskommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!
        OLAPManagement.FillTable5407657WithRandomValues(RequestID);
        //TEST --> wieder auskommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!
    end;

    var
        // ResultsOrderAnalysis: Record "Results Order Analysis";
        BETFNOLAPSetup: Record "BET FN OLAP Setup";
        BETFNParameterOrderAnaly: Record "BET FN Parameter Order Analy";
        BETFNOLAPMgt: Codeunit "BET FN OLAP Mgt";
        Apostrophe: Char;
        BrandVar: Code[10];
        ItemCategoryCode: Code[20];
        DeliveryDateFrom: Date;
        DeliveryDateTo: Date;
        OrderDateFrom: Date;
        OrderDateTo: Date;
        ListID: Integer;
        RequestID: Integer;
        CompanyName: Text;
        DeliveryDateFilterText: Text;
        ItemDescription: Text;
        OrderDateFilterText: Text;
        ReportName: Text;
        ServerName: Text;
        VendorName: Text;
        BrandFilterText: Text[250];
        DivisionFilterText: Text[250];
        ItemCategoryFilterText: Text[250];
        ItemFilterText: Text[250];
        LocationFilterText: Text[250];
        MainWaregroupFilterText: Text[250];
        OrderTypeFilterText: Text[250];
        SeasonFilterText: Text[250];
        VendorFilterText: Text[250];
}