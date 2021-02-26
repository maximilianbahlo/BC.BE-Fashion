/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
report 5407611 "BET FN Sales Analysis Dynamic"
{
    // FN CLI 18.01.15 RDLC-Layout angepasst
    // FN CLI 19.01.16 Umstellung auf SQL-Verbindung mit ODBC
    // FN CLI 20.01.16 Ausführungsmodus geändert
    // FN CLI 26.01.16 Detailfilter geändert

    ApplicationArea = All;
    UsageCategory = Lists;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/SalesAnalysisDynamic.rdlc';

    Caption = 'Sales Analysis Dynamic';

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
            column(ObjectID_G; ObjectID_G)
            {
            }
        }
        dataitem("Param. Sales Analysis Dynamic"; "BET FN Param Sales Analy Dyn")
        {
            DataItemTableView = SORTING("Request ID");
            MaxIteration = 1;
            column(StartDate_Parameter; "Param. Sales Analysis Dynamic"."Start Date")
            {
            }
            column(EndDate_Parameter; "Param. Sales Analysis Dynamic"."End Date")
            {
            }
            column(Detail_Parameter; Detail_G)
            {
                OptionCaption = 'Item,Item Category,Main Waregroup,Vendor,Location,Brand,Customer,Agent';
                OptionMembers = Item,"Item Category","Main Waregroup",Vendor,Location,Brand,Customer,Agent;
            }
            column(DetailFilter_Parameter; "Param. Sales Analysis Dynamic"."Detail Filter")
            {
            }
            column(Filter1_Parameter; Filter1_G)
            {
                OptionCaption = '(no),Item,Item Category,Main Waregroup,Vendor,Location,Brand,Customer,Agent';
                OptionMembers = "(no)",Item,"Item Category","Main Waregroup",Vendor,Location,Brand,Customer,Agent;
            }
            column(FilterSelection1_Parameter; "Param. Sales Analysis Dynamic"."Filter Selection 1")
            {
            }
            column(Filter2_Parameter; Filter2_G)
            {
                OptionCaption = '(no),Item,Item Category,Main Waregroup,Vendor,Location,Brand,Customer,Agent';
                OptionMembers = "(no)",Item,"Item Category","Main Waregroup",Vendor,Location,Brand,Customer,Agent;
            }
            column(FilterSelection2_Parameter; "Param. Sales Analysis Dynamic"."Filter Selection 2")
            {
            }
            column(SortOrder_Parameter; "Param. Sales Analysis Dynamic"."Sort Order")
            {
            }
            column(SortKey_Parameter; "Param. Sales Analysis Dynamic"."Sort Key")
            {
            }
            dataitem("Results Sales Analysis Dynamic"; "BET FN Results Sales Analy Dyn")
            {
                DataItemLink = "Request ID" = FIELD("Request ID");
                DataItemTableView = SORTING("Rec ID");
                column(TopText_G; TopText_G)
                {
                }
                column(RecID_Results; "Results Sales Analysis Dynamic"."Rec ID")
                {
                }
                column(RequestID_Results; "Results Sales Analysis Dynamic"."Request ID")
                {
                }
                column(No_Results; "Results Sales Analysis Dynamic"."No.")
                {
                }
                column(Description_Results; "Results Sales Analysis Dynamic".Description)
                {
                }
                column(Text_Results; "Results Sales Analysis Dynamic".Text)
                {
                }
                column(Sale_Quantity_Results; "Results Sales Analysis Dynamic"."Sale Quantity")
                {
                }
                column(Sale_RealizedAmountGross_Results; "Results Sales Analysis Dynamic"."Sale Realized Amount Gross")
                {
                }
                column(Sale_GrossProfit_Results; "Results Sales Analysis Dynamic"."Sale Gross Profit")
                {
                }
                column(Sale_MarginSales_Results; "Results Sales Analysis Dynamic"."Sale Margin Sales")
                {
                }
                column(Inventory_Quantity_Results; "Results Sales Analysis Dynamic"."Closing Inventory Quantity")
                {
                }
                column(Inventory_SaleAmount_Results; "Results Sales Analysis Dynamic"."Closing Inventory Sale Amount")
                {
                }
                column(Purchase_Quantity_Results; "Results Sales Analysis Dynamic"."Purch Quantity incl Transfer")
                {
                }
                column(Purchase_OrderQuantity_Results; "Results Sales Analysis Dynamic"."Purch Order Quantity Outstand")
                {
                }
                column(Purchase_OrderSaleAmount_Results; "Results Sales Analysis Dynamic"."Purch Order Sale Amt LCY Outst")
                {
                }
                column(KeyFigure_SaleRateCostAmount_Results; "Results Sales Analysis Dynamic"."Sale Rate Cost Amount")
                {
                }
                column(KeyFigure_LUG_Results; "Results Sales Analysis Dynamic".LUG)
                {
                }
                column(Total_Sale_Quantity_Results; "Results Sales Analysis Dynamic"."Total Sale Quantity")
                {
                }
                column(Total_Sale_RealizedAmountGross_Results; "Results Sales Analysis Dynamic"."Total Sale Realized Amt Gross")
                {
                }
                column(Total_Sale_GrossProfit_Results; "Results Sales Analysis Dynamic"."Total Sale Gross Profit")
                {
                }
                column(Total_Sale_MarginSales_Results; "Results Sales Analysis Dynamic"."Total Sale Margin Sales")
                {
                }
                column(Total_Inventory_Quantity_Results; "Results Sales Analysis Dynamic"."Total Closing Inv Quantity")
                {
                }
                column(Total_Inventory_SaleAmount_Results; "Results Sales Analysis Dynamic"."Total Closing Inv Sale Amount")
                {
                }
                column(Total_Purchase_Quantity_Results; "Results Sales Analysis Dynamic"."Total Purch Qty incl Transfer")
                {
                }
                column(Total_Purchase_OrderQuantity_Results; "Results Sales Analysis Dynamic"."Total Purch Order Qty Out")
                {
                }
                column(Total_Purchase_OrderSaleAmount_Results; "Results Sales Analysis Dynamic"."Total Purch Order Sale Amt Out")
                {
                }
                column(Total_KeyFigure_SaleRateCostAmount_Results; "Results Sales Analysis Dynamic"."Total Sale Rate Cost Amount")
                {
                }
                column(Total_KeyFigure_LUG_Results; "Results Sales Analysis Dynamic"."Total LUG")
                {
                }

                trigger OnPreDataItem()
                begin
                    Reset();
                    SetRange("Request ID", ParamSalesAnalysisDynamic_GT."Request ID");
                end;
            }

            trigger OnPreDataItem()
            begin
                Reset();
                SetRange("Request ID", ParamSalesAnalysisDynamic_GT."Request ID");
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
                    field(From; StartDate_G)
                    {
                        ApplicationArea = All;
                        Caption = 'From';
                        ToolTip = 'Specifies From.';
                        NotBlank = true;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckStartDate(StartDate_G);
                        end;
                    }
                    field("To"; EndDate_G)
                    {
                        ApplicationArea = All;
                        Caption = 'To';
                        ToolTip = 'Specifies To.';
                        NotBlank = true;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckEndDate(StartDate_G, EndDate_G);
                        end;
                    }
                    field(Details; Detail_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Details';
                        ToolTip = 'Specifies the Details.';
                        OptionCaption = ',Item,Item Category,Main Waregroup,Vendor,Location,Brand,Customer,Agent';
                    }
                    field("Detail Filter"; DetailFilter_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Detail Filter';
                        ToolTip = 'Specifies the Detail Filter.';

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            Text := GetLookupText(0);
                            exit(true);
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            CheckFilter(0);
                        end;
                    }
                }
                group("Filter")
                {
                    Caption = 'Filter';
                    field("Filter 1"; Filter1_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Filter 1';
                        ToolTip = 'Specifies the Filter 1.';
                        OptionCaption = '(no),Item,Item Category,Main Waregroup,Vendor,Location,Brand,Customer,Agent';
                    }
                    field("Filter Selection 1"; FilterSelection1_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Filter Selection 1';
                        ToolTip = 'Specifies the Filter Selection 1.';

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            Text := GetLookupText(1);
                            exit(true);
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            CheckFilter(1);
                        end;
                    }
                    field("Filter 2"; Filter2_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Filter 2';
                        ToolTip = 'Specifies the Filter 2.';
                        OptionCaption = '(no),Item,Item Category,Main Waregroup,Vendor,Location,Brand,Customer,Agent';
                    }
                    field("Filter Selection 2"; FilterSelection2_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Filter Selection 2';
                        ToolTip = 'Specifies the Filter Selection 2.';

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            Text := GetLookupText(2);
                            exit(true);
                        end;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            CheckFilter(2);
                        end;
                    }
                }
                group(Options)
                {
                    Caption = 'Options';
                    field(Top; Top_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Top';
                        ToolTip = 'Specifies the Top.';
                    }
                    field("Sort Key"; SortKey_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Sort Key';
                        ToolTip = 'Specifies the Sort Key.';
                        OptionCaption = 'Code,Description,Sales Quantity,Sales Value,Inventory Qty.,Inventory,Value,Sales Quote %,Margin %,Inventory Turnover';
                    }
                    field("Sort Order"; SortOrder_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Sort Order';
                        ToolTip = 'Specifies the Sort Order.';
                        OptionCaption = 'ascending,descending';
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnInit()
        begin
            Clear(OLAPManagement_GC);
            OLAPManagement_GC.SetInitDate(StartDate_G, EndDate_G);

            Detail_G := 1;
            Top_G := 10;
            SortOrder_G := 0;
            SortKey_G := 0;
        end;
    }

    labels
    {
        Description_Lbl = 'Description';
        Detail_Lbl = 'Details';
        DetailFilter_Lbl = 'Detail Filter';
        EvaluationPeriod_Lbl = 'Evaluation Period';
        Filter1_Lbl = 'Filter 1';
        FilterSelection1_Lbl = 'Filter Selection 1';
        Filter2_Lbl = 'Filter 2';
        FilterSelection2_Lbl = 'Filter Selection 2';
        GrossEarning_Lbl = 'Gross Earn.';
        GrossValue_Lbl = 'Gross Val.';
        Inventory_Lbl = 'Inventory';
        InventoryTurnover_Lbl = 'Invt. Turno.';
        KeyFigure_Lbl = 'Key Figures';
        Margin_Lbl = 'Margin';
        No_Lbl = 'No.';
        Of_Lbl = 'of';
        Order_Lbl = 'Order';
        Page_Lbl = 'Page';
        Purchase_Lbl = 'Goods Rec.';
        Quantity_Lbl = 'Quantity';
        Sales_Lbl = 'Sales';
        SalesQuote_Lbl = 'Sales Quote';
        SortOrder_Lbl = 'Sort Order';
        Text_Lbl = 'Text';
        Total_Lbl = 'Total';
        Vendor_Lbl = 'Vendor';
    }

    trigger OnPostReport()
    begin
        ResultsSalesAnalysisDynamic_GT.SetRange("Request ID", ParamSalesAnalysisDynamic_GT."Request ID");
        ResultsSalesAnalysisDynamic_GT.DeleteAll();
    end;

    trigger OnPreReport()
    var
        CompanyTxt: Label 'Company';
        TopTxt: Label 'Top';
        ObjectIdTxt: Label '5407611';
    begin
        RequestID_G := 0;
        ReportName_G := StrSubstNo('%1 %2', TopTxt, Top_G);
        CompanyName_G := StrSubstNo('%1: %2', CompanyTxt, CompanyName());
        ServerName_G := StrSubstNo('%1', WorkDate());
        ObjectID_G := ObjectIdTxt;

        TopText_G := StrSubstNo('%1 %2', TopTxt, Top_G);

        //Setuptabelle auf Pflichtfelder prüfen
        OLAPSetup_GT.Get();
        OLAPSetup_GT.TestField("OLEDB User");
        OLAPSetup_GT.TestField("OLEDB PW");
        OLAPSetup_GT.TestField("Connection Timeout");
        OLAPSetup_GT.TestField("Command Timeout");

        //Steuerzeichen zum Ersetzen der Hochkommas
        Apostrophe_G := 39;

        //neuen Datensatz in Parametertabelle anlegen
        ParamSalesAnalysisDynamic_GT.Reset();
        ParamSalesAnalysisDynamic_GT.LockTable();
        if ParamSalesAnalysisDynamic_GT.FindLast() then
            RequestID_G := ParamSalesAnalysisDynamic_GT."Request ID";
        RequestID_G := RequestID_G + 1;

        ParamSalesAnalysisDynamic_GT.Init();
        ParamSalesAnalysisDynamic_GT."Request ID" := RequestID_G;
        ParamSalesAnalysisDynamic_GT."List ID" := ListID_G;
        ParamSalesAnalysisDynamic_GT."Start Date" := StartDate_G;
        ParamSalesAnalysisDynamic_GT."End Date" := EndDate_G;
        ParamSalesAnalysisDynamic_GT.Top := Top_G;
        ParamSalesAnalysisDynamic_GT."Sort Order" := SortOrder_G;
        ParamSalesAnalysisDynamic_GT."Sort Key" := SortKey_G;
        ParamSalesAnalysisDynamic_GT.Detail := Format(Detail_G);
        ParamSalesAnalysisDynamic_GT."Detail Filter" := DelChr(DetailFilter_G, '=', Format(Apostrophe_G));
        ParamSalesAnalysisDynamic_GT."Filter 1" := Format(Filter1_G);
        ParamSalesAnalysisDynamic_GT."Filter Selection 1" := DelChr(FilterSelection1_G, '=', Format(Apostrophe_G));
        ParamSalesAnalysisDynamic_GT."Filter 2" := Format(Filter2_G);
        ParamSalesAnalysisDynamic_GT."Filter Selection 2" := DelChr(FilterSelection2_G, '=', Format(Apostrophe_G));
        ParamSalesAnalysisDynamic_GT.Insert();

        //Trigger ansteuern
        ParamSalesAnalysisDynamic_GT.Processed := true;
        ParamSalesAnalysisDynamic_GT.Modify();
    end;

    var
        OLAPSetup_GT: Record "BET FN OLAP Setup";
        ParamSalesAnalysisDynamic_GT: Record "BET FN Param Sales Analy Dyn";
        ResultsSalesAnalysisDynamic_GT: Record "BET FN Results Sales Analy Dyn";
        OLAPManagement_GC: Codeunit "BET FN OLAP Mgt";
        Apostrophe_G: Char;
        EndDate_G: Date;
        StartDate_G: Date;
        ListID_G: Integer;
        Top_G: Integer;
        SortOrder_G: Option "ascending","descending";
        SortKey_G: Option "Item No.",Description,"Sales Quantity","Sales Value","Inventory Quantity","Inventory Value","Sales Quote",Margin,"Inventory Turnover";
        ReportName_G: Text;
        ServerName_G: Text;
        CompanyName_G: Text;
        Detail_G: Option "(keine)",Artikel,Warengruppe,Hauptwarengruppe,Lieferant,Lagerort,Marke,Debitor,Vertreter;
        DetailFilter_G: Text;
        Filter1_G: Option "(keine)",Artikel,Warengruppe,Hauptwarengruppe,Lieferant,Lagerort,Marke,Debitor,Vertreter;
        FilterSelection1_G: Text;
        Filter2_G: Option "(keine)",Artikel,Warengruppe,Hauptwarengruppe,Lieferant,Lagerort,Marke,Debitor,Vertreter;
        FilterSelection2_G: Text;
        TopText_G: Text;
        RequestID_G: Integer;
        ObjectID_G: Text;

    [Scope('OnPrem')]
    procedure SetListID(ListID_P: Integer)
    begin
        ListID_G := ListID_P;
    end;

    local procedure CheckFilter(FilterType_P: Option Detail,Filter1,Filter2)
    begin
        Clear(OLAPManagement_GC);

        case FilterType_P of
            FilterType_P::Detail:
                case Detail_G of
                    1:
                        OLAPManagement_GC.CheckItemFilter(DetailFilter_G);
                    2:
                        OLAPManagement_GC.CheckItemCategoryFilter(DetailFilter_G);
                    3:
                        OLAPManagement_GC.CheckMainWaregroupFilter(DetailFilter_G);
                    4:
                        OLAPManagement_GC.CheckVendorFilter(DetailFilter_G);
                    5:
                        OLAPManagement_GC.CheckLocationFilter(DetailFilter_G);
                    6:
                        OLAPManagement_GC.CheckBrandFilter(DetailFilter_G);
                    7:
                        OLAPManagement_GC.CheckCustomerFilter(DetailFilter_G);
                    8:
                        OLAPManagement_GC.CheckAgentFilter(DetailFilter_G);
                end;
            FilterType_P::Filter1:
                case Filter1_G of
                    0:
                        exit;
                    1:
                        OLAPManagement_GC.CheckItemFilter(FilterSelection1_G);
                    2:
                        OLAPManagement_GC.CheckItemCategoryFilter(FilterSelection1_G);
                    3:
                        OLAPManagement_GC.CheckMainWaregroupFilter(FilterSelection1_G);
                    4:
                        OLAPManagement_GC.CheckVendorFilter(FilterSelection1_G);
                    5:
                        OLAPManagement_GC.CheckLocationFilter(FilterSelection1_G);
                    6:
                        OLAPManagement_GC.CheckBrandFilter(FilterSelection1_G);
                    7:
                        OLAPManagement_GC.CheckCustomerFilter(FilterSelection1_G);
                    8:
                        OLAPManagement_GC.CheckAgentFilter(FilterSelection1_G);
                end;
            FilterType_P::Filter2:
                case Filter2_G of
                    0:
                        exit;
                    1:
                        OLAPManagement_GC.CheckItemFilter(FilterSelection2_G);
                    2:
                        OLAPManagement_GC.CheckItemCategoryFilter(FilterSelection2_G);
                    3:
                        OLAPManagement_GC.CheckMainWaregroupFilter(FilterSelection2_G);
                    4:
                        OLAPManagement_GC.CheckVendorFilter(FilterSelection2_G);
                    5:
                        OLAPManagement_GC.CheckLocationFilter(FilterSelection2_G);
                    6:
                        OLAPManagement_GC.CheckBrandFilter(FilterSelection2_G);
                    7:
                        OLAPManagement_GC.CheckCustomerFilter(FilterSelection2_G);
                    8:
                        OLAPManagement_GC.CheckAgentFilter(FilterSelection2_G);
                end;
        end;
    end;

    local procedure GetLookupText(LookupFrom_P: Option Detail,Filter1,Filter2) LookupText_R: Text
    var
        BrandsList_LP: Page "BET FN Brands List";
        ItemList_LP: Page "Item List";
        ItemCategories_LP: Page "Item Categories";
        MainWaregroup_LP: Page "BET FN Main Waregroup";
        VendorList_LP: Page "Vendor List";
        LocationList_LP: Page "Location List";
        CustomerList_LP: Page "Customer List";
        AgentList_LP: Page "BET FN Agent List";
        LookupType_L: Option "(keine)",Artikel,Warengruppe,Hauptwarengruppe,Lieferant,Lagerort,Marke,Debitor,Vertreter;
    begin
        case LookupFrom_P of
            LookupFrom_P::Detail:
                LookupType_L := Detail_G;

            LookupFrom_P::Filter1:
                LookupType_L := Filter1_G;

            LookupFrom_P::Filter2:
                LookupType_L := Filter2_G;
        end;

        case LookupType_L of
            LookupType_L::Artikel:
                begin
                    ItemList_LP.LookupMode(true);
                    if ItemList_LP.RunModal() = Action::LookupOK then
                        LookupText_R := ItemList_LP.GetSelectionFilter();
                end;

            LookupType_L::Warengruppe:
                begin
                    ItemCategories_LP.LookupMode(true);
                    if ItemCategories_LP.RunModal() = Action::LookupOK then
                        LookupText_R := ItemCategories_LP.GetSelectionFilter();
                end;

            LookupType_L::Hauptwarengruppe:
                begin
                    MainWaregroup_LP.LookupMode(true);
                    if MainWaregroup_LP.RunModal() = Action::LookupOK then
                        LookupText_R := MainWaregroup_LP.GetSelectionFilter();
                end;

            LookupType_L::Lieferant:
                begin
                    VendorList_LP.LookupMode(true);
                    if VendorList_LP.RunModal() = Action::LookupOK then
                        LookupText_R := VendorList_LP.GetSelectionFilter();
                end;

            LookupType_L::Lagerort:
                begin
                    LocationList_LP.LookupMode(true);
                    if LocationList_LP.RunModal() = Action::LookupOK then
                        LookupText_R := LocationList_LP.GetSelectionFilter();
                end;

            LookupType_L::Marke:
                begin
                    BrandsList_LP.LookupMode(true);
                    if BrandsList_LP.RunModal() = Action::LookupOK then
                        LookupText_R := BrandsList_LP.GetSelectionFilter();
                end;

            LookupType_L::Debitor:
                begin
                    CustomerList_LP.LookupMode(true);
                    if CustomerList_LP.RunModal() = Action::LookupOK then
                        LookupText_R := CustomerList_LP.GetSelectionFilter();
                end;

            LookupType_L::Vertreter:
                begin
                    AgentList_LP.LookupMode(true);
                    if AgentList_LP.RunModal() = Action::LookupOK then
                        LookupText_R := AgentList_LP.GetSelectionFilter_FN();
                end;
        end;
    end;
}

