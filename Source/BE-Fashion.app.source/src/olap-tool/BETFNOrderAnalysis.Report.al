/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
report 5407617 "BET FN Order Analysis"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/OrderAnalysis.rdlc';
    Caption = 'Orders by Vendors';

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
        dataitem(Parameter; "BET FN Parameter Order Analy ")
        {
            DataItemTableView = SORTING("Request ID");
            MaxIteration = 1;
            column(DeliveryDatefrom_Parameter; Parameter."Delivery Date from")
            {
            }
            column(DeliveryDateto_Parameter; Parameter."Delivery Date to")
            {
            }
            column(OrderDatefrom_Parameter; Parameter."Order Date from")
            {
            }
            column(OrderDateto_Parameter; Parameter."Order Date to")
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
            column(OrderTypeFilterText_Parameter; Parameter."Order Type Filter Text")
            {
            }
            column(DeliveryDateFilterText_G; DeliveryDateFilterText_G)
            {
            }
            column(OrderDateFilterText_G; OrderDateFilterText_G)
            {
            }
            dataitem(Results; "BET FN Results Order Analysis")
            {
                DataItemLink = "Request ID" = FIELD("Request ID");
                DataItemTableView = SORTING("Rec ID");
                column(RecID_Results; Results."Rec ID")
                {
                }
                column(RequestID_Results; Results."Request ID")
                {
                }
                column(ItemNo_Results; Results."Item No.")
                {
                }
                column(ColourCode_Results; Results."Colour Code")
                {
                }
                column(Size_Results; Results.Size)
                {
                }
                column(VendorNo_Results; Results."Vendor No.")
                {
                }
                column(SeasonCode_Results; Results."Season Code")
                {
                }
                column(OrderCode_Results; Results."Order Code")
                {
                }
                column(DocumentNo_Results; Results."Document No.")
                {
                }
                column(OrderDate_Results; Results."Order Date")
                {
                }
                column(DeliveryDate_Results; Results."Delivery Date")
                {
                }
                column(TotalQuantity_Results; Results."Total Quantity")
                {
                }
                column(QuantityOutstOrder_Results; Results."Quantity Outst. Order")
                {
                }
                column(QuantityAdvice_Results; Results."Quantity Advice")
                {
                }
                column(TotalAmount_Results; Results."Total Amount")
                {
                }
                column(AmountOutstOrder_Results; Results."Amount Outst. Order")
                {
                }
                column(SalesGrossAmount_Results; Results."Sales Gross Amount")
                {
                }
                column(SalesGrossProfit_Results; Results."Sales Gross Profit")
                {
                }
                column(ItemDescription_G; ItemDescription_G)
                {
                }
                column(VendorName_G; VendorName_G)
                {
                }
                column(ItemCategoryCode_G; ItemCategoryCode_G)
                {
                }
                column(Brand_G; Brand_G)
                {
                }

                trigger OnAfterGetRecord()
                var
                    Item_LT: Record Item;
                    Vendor_LT: Record Vendor;
                begin
                    if Item_LT.Get("Item No.") then begin
                        ItemDescription_G := Item_LT.Description;
                        ItemCategoryCode_G := Item_LT."Item Category Code";
                        Brand_G := Item_LT."BET FN Brand";
                    end else begin
                        ItemDescription_G := '';
                        ItemCategoryCode_G := '';
                        Brand_G := '';
                    end;

                    if Vendor_LT.Get("Vendor No.") then
                        VendorName_G := Vendor_LT.Name
                    else
                        VendorName_G := '';
                end;

                trigger OnPreDataItem()
                begin
                    Reset();
                    SetRange("Request ID", ParamOrderAnalysis_GT."Request ID");  //wieder einkommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!!
                    //SETRANGE("Request ID",1);  //nur für Test, wieder auskommentieren!!!!!!!!!!!!!!!!!!!!!!!!!
                end;
            }

            trigger OnAfterGetRecord()
            begin
                if (DeliveryDateFrom_G <> 0D) and (DeliveryDateTo_G <> 0D) then
                    DeliveryDateFilterText_G := StrSubstNo('%1 - %2', DeliveryDateFrom_G, DeliveryDateTo_G);

                if (DeliveryDateFrom_G <> 0D) and (DeliveryDateTo_G = 0D) then
                    DeliveryDateFilterText_G := Format(DeliveryDateFrom_G);

                if (DeliveryDateFrom_G = 0D) and (DeliveryDateTo_G <> 0D) then
                    DeliveryDateFilterText_G := Format(DeliveryDateTo_G);

                if (OrderDateFrom_G <> 0D) and (OrderDateTo_G <> 0D) then
                    OrderDateFilterText_G := StrSubstNo('%1 - %2', OrderDateFrom_G, OrderDateTo_G);

                if (OrderDateFrom_G <> 0D) and (OrderDateTo_G = 0D) then
                    OrderDateFilterText_G := Format(OrderDateFrom_G);

                if (OrderDateFrom_G = 0D) and (OrderDateTo_G <> 0D) then
                    OrderDateFilterText_G := Format(OrderDateTo_G);
            end;

            trigger OnPreDataItem()
            begin
                Reset();
                SetRange("Request ID", ParamOrderAnalysis_GT."Request ID");  //wieder einkommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!!
                //SETRANGE("Request ID",1);  //nur für Test, wieder auskommentieren!!!!!!!!!!!!!!!!!!!!!!!!!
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
                    field("from Delivery Date"; DeliveryDateFrom_G)
                    {
                        ApplicationArea = All;
                        Caption = 'from Delivery Date';

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckStartDate(DeliveryDateFrom_G);
                        end;
                    }
                    field("to Delivery Date"; DeliveryDateTo_G)
                    {
                        ApplicationArea = All;
                        Caption = 'to Delivery Date';

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckEndDate(DeliveryDateFrom_G, DeliveryDateTo_G);
                        end;
                    }
                    field("from Order Date"; OrderDateFrom_G)
                    {
                        ApplicationArea = All;
                        Caption = 'from Order Date';

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckStartDate(OrderDateFrom_G);
                        end;
                    }
                    field("to Order Date"; OrderDateTo_G)
                    {
                        ApplicationArea = All;
                        Caption = 'to Order Date';

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckEndDate(OrderDateFrom_G, OrderDateTo_G);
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
                    field("Order Type"; OrderTypeFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Order Type';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            OrderTypes_LP: Page "BET FN Order Types";
                        begin
                            OrderTypes_LP.LookupMode(true);
                            if OrderTypes_LP.RunModal() = Action::LookupOK then begin
                                Text := OrderTypes_LP.GetSelectionFilter_FN();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckOrderTypeFilter(OrderTypeFilterText_G);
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
        Advice_Lbl = 'Advice';
        Amount_Lbl = 'Amount';
        Brand_Lbl = 'Brand';
        BrandFilter_Lbl = 'Brand Filter';
        Colour_Lbl = 'Colour';
        Date_Lbl = 'Date';
        DeliveryDate_Lbl = 'Delivery Date';
        DeliveryDateFilter_Lbl = 'Delivery Date Filter';
        Description_Lbl = 'Description';
        DivisionFilter_Lbl = 'Division Filter';
        EvaluationPeriod_Lbl = 'Evaluation Period';
        From_Lbl = 'from';
        Item_Lbl = 'Item';
        ItemCategory_Lbl = 'Item Cat.';
        ItemCategoryFilter_Lbl = 'Item Category Filter';
        ItemFilter_Lbl = 'Item Filter';
        LocationFilter_Lbl = 'Location Filter';
        MainWaregroupFilter_Lbl = 'Main Waregroup Filter';
        Margin_Lbl = 'Margin';
        No_Lbl = 'No.';
        Of_Lbl = 'of';
        Order_Lbl = 'Order';
        OrderDateFilter_Lbl = 'Order Date Filter';
        OrderType_Lbl = 'Order Type';
        OrderTypeFilter_Lbl = 'Auftragsartenfilter';
        Outstanding_Lbl = 'Outstanding';
        Overall_Lbl = 'Overall';
        Page_Lbl = 'Page';
        Quantity_Lbl = 'Quantity';
        Size_Lbl = 'Size';
        Season_Lbl = 'Season';
        SeasonFilter_Lbl = 'Season Filter';
        Vendor_Lbl = 'Vendor';
        VendorFilter_Lbl = 'Vendor Filter';
    }

    trigger OnPostReport()
    begin
        //wieder einkommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!!
        //ResultsOrderAnalysis_GT.SetRange("Request ID",ParamOrderAnalysis_GT."Request ID");
        //ResultsOrderAnalysis_GT.DeleteAll();
        //wieder einkommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!!
    end;

    trigger OnPreReport()
    var
        OLAPManagement_LC: Codeunit "BET FN OLAP Mgt";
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

        //neuen Datensatz in Parametertabelle anlegen
        ParamOrderAnalysis_GT.Reset();
        ParamOrderAnalysis_GT.LockTable();
        if ParamOrderAnalysis_GT.FindLast() then
            RequestID_G := ParamOrderAnalysis_GT."Request ID";
        RequestID_G := RequestID_G + 1;

        ParamOrderAnalysis_GT.Init();
        ParamOrderAnalysis_GT."Request ID" := RequestID_G;
        ParamOrderAnalysis_GT."List ID" := ListID_G;
        ParamOrderAnalysis_GT."Delivery Date from" := DeliveryDateFrom_G;
        ParamOrderAnalysis_GT."Delivery Date to" := DeliveryDateTo_G;
        ParamOrderAnalysis_GT."Order Date from" := OrderDateFrom_G;
        ParamOrderAnalysis_GT."Order Date to" := OrderDateTo_G;
        ParamOrderAnalysis_GT."Brand Filter Text" := DelChr(BrandFilterText_G, '=', Format(Apostrophe_G));
        ParamOrderAnalysis_GT."Division Filter Text" := DelChr(DivisionFilterText_G, '=', Format(Apostrophe_G));
        ParamOrderAnalysis_GT."Item Filter Text" := DelChr(ItemFilterText_G, '=', Format(Apostrophe_G));
        ParamOrderAnalysis_GT."Item Category Filter Text" := DelChr(ItemCategoryFilterText_G, '=', Format(Apostrophe_G));
        ParamOrderAnalysis_GT."Location Filter Text" := DelChr(LocationFilterText_G, '=', Format(Apostrophe_G));
        ParamOrderAnalysis_GT."Main Waregroup Filter Text" := DelChr(MainWaregroupFilterText_G, '=', Format(Apostrophe_G));
        ParamOrderAnalysis_GT."Season Filter Text" := DelChr(SeasonFilterText_G, '=', Format(Apostrophe_G));
        ParamOrderAnalysis_GT."Vendor Filter Text" := DelChr(VendorFilterText_G, '=', Format(Apostrophe_G));
        ParamOrderAnalysis_GT."Order Type Filter Text" := DelChr(OrderTypeFilterText_G, '=', Format(Apostrophe_G));
        ParamOrderAnalysis_GT.Insert();

        //Trigger ansteuern
        ParamOrderAnalysis_GT.Processed := true;
        ParamOrderAnalysis_GT.Modify();

        //TEST --> wieder auskommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!
        OLAPManagement_LC.FillTable5407657WithRandomValues(RequestID_G);
        //TEST --> wieder auskommentieren!!!!!!!!!!!!!!!!!!!!!!!!!!
    end;

    var
        ParamOrderAnalysis_GT: Record "BET FN Parameter Order Analy ";
        // ResultsOrderAnalysis_GT: Record "Results Order Analysis";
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
        OrderTypeFilterText_G: Text;
        SeasonFilterText_G: Text;
        VendorFilterText_G: Text;
        ReportName_G: Text;
        ServerName_G: Text;
        CompanyName_G: Text;
        ItemDescription_G: Text;
        VendorName_G: Text;
        DeliveryDateFrom_G: Date;
        DeliveryDateTo_G: Date;
        OrderDateFrom_G: Date;
        OrderDateTo_G: Date;
        DeliveryDateFilterText_G: Text;
        OrderDateFilterText_G: Text;
        ItemCategoryCode_G: Code[10];
        Brand_G: Code[10];

    [Scope('OnPrem')]
    procedure SetListID(ListID_P: Integer)
    begin
        ListID_G := ListID_P;
    end;
}

