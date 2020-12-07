/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
report 5407614 "BET FN Sales Analysis Item Pic"
{
    // FN CLI 18.01.15 RDLC-Layout angepasst
    // FN CLI 19.01.16 Umstellung auf SQL-Verbindung mit ODBC
    // FN CLI 27.01.16 Ausführungsmodus geändert
    // 
    // BEDAV HW 12.09.16 Results Sales Analysis Item - Picture angepasst

    ApplicationArea = All;
    UsageCategory = Administration;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/SalesAnalysisItemPicture.rdlc';

    Caption = 'Sales Analysis Item with Picture';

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
        dataitem("Param. Sales Analysis Item"; "BET FN Param Sales Analy Item")
        {
            DataItemTableView = SORTING("Request ID");
            column(StartDate_Parameter; "Param. Sales Analysis Item"."Start Date")
            {
            }
            column(EndDate_Parameter; "Param. Sales Analysis Item"."End Date")
            {
            }
            column(Top_Parameter; "Param. Sales Analysis Item".Top)
            {
            }
            column(SortOrder_Parameter; "Param. Sales Analysis Item"."Sort Order")
            {
            }
            column(SortKey_Parameter; "Param. Sales Analysis Item"."Sort Key")
            {
            }
            column(ItemFilterText_Parameter; "Param. Sales Analysis Item"."Item Filter Text")
            {
            }
            column(BrandFilterText_Parameter; "Param. Sales Analysis Item"."Brand Filter Text")
            {
            }
            column(LocationFilterText_Parameter; "Param. Sales Analysis Item"."Location Filter Text")
            {
            }
            column(SeasonFilterText_Parameter; "Param. Sales Analysis Item"."Season Filter Text")
            {
            }
            column(ItemCategoryFilterText_Parameter; "Param. Sales Analysis Item"."Item Category Filter Text")
            {
            }
            column(MainWaregroupFilterText_Parameter; "Param. Sales Analysis Item"."Main Waregroup Filter Text")
            {
            }
            column(DivisionFilterText_Parameter; "Param. Sales Analysis Item"."Division Filter Text")
            {
            }
            column(VendorFilterText_Parameter; "Param. Sales Analysis Item"."Vendor Filter Text")
            {
            }
            dataitem("Results Sales Analysis Item"; "BET FN Rslts Sales Analy Item")
            {
                DataItemLink = "Request ID" = FIELD("Request ID");
                DataItemTableView = SORTING("Rec ID");
                column(RecID_Results; "Results Sales Analysis Item"."Rec ID")
                {
                }
                column(RequestID_Results; "Results Sales Analysis Item"."Request ID")
                {
                }
                column(ItemNo_Results; "Results Sales Analysis Item"."Item No.")
                {
                }
                column(Description_Results; "Results Sales Analysis Item".Description)
                {
                }
                column(Colour_Results; "Results Sales Analysis Item".Colour)
                {
                }
                column(ColourDescription_Results; "Results Sales Analysis Item"."Colour Description")
                {
                }
                column(StartDate_Results; "Results Sales Analysis Item"."Start Date")
                {
                }
                column(EndDate_Results; "Results Sales Analysis Item"."End Date")
                {
                }
                column(Sale_Quantity_Results; "Results Sales Analysis Item"."Sale Quantity")
                {
                }
                column(Sale_CostAmount_Results; "Results Sales Analysis Item"."Sale Cost Amount")
                {
                }
                column(Sale_RealizedAmountGross_Results; "Results Sales Analysis Item"."Sale Realized Amount Gross")
                {
                }
                column(Sale_GrossAmountLP_Results; "Results Sales Analysis Item"."Sale Gross Amount %LP")
                {
                }
                column(Inventory_Quantity_Results; "Results Sales Analysis Item"."Closing Inventory Quantity")
                {
                }
                column(Inventory_CostAmount_Results; "Results Sales Analysis Item"."Closing Inventory Cost Amount")
                {
                }
                column(Inventory_SaleAmount_Results; "Results Sales Analysis Item"."Closing Inventory Sale Amount")
                {
                }
                column(Inventory_SaleAmountLP_Results; "Results Sales Analysis Item"."Closing Inv Sale Amount %LP")
                {
                }
                column(KeyFigure_SaleRateCostAmount_Results; "Results Sales Analysis Item"."Sale Rate Cost Amount")
                {
                }
                column(KeyFigure_SaleMarginSales_Results; "Results Sales Analysis Item"."Sale Margin Sales")
                {
                }
                column(KeyFigure_LUG_Results; "Results Sales Analysis Item".LUG)
                {
                }
                column(PY_StartDate_Results; "Results Sales Analysis Item"."PY Start Date")
                {
                }
                column(PY_EndDate_Results; "Results Sales Analysis Item"."PY End Date")
                {
                }
                column(PY_Sale_Quantity_Results; "Results Sales Analysis Item"."PY Sale Quantity")
                {
                }
                column(PY_Sale_CostAmount_Results; "Results Sales Analysis Item"."PY Sale Cost Amount")
                {
                }
                column(PY_Sale_RealizedAmountGross_Results; "Results Sales Analysis Item"."PY Sale Realized Amount Gross")
                {
                }
                column(PY_Inventory_Quantity_Results; "Results Sales Analysis Item"."PY Closing Inventory Quantity")
                {
                }
                column(PY_Inventory_CostAmount_Results; "Results Sales Analysis Item"."PY Closing Inventory Cost Amt")
                {
                }
                column(PY_Inventory_SaleAmount_Results; "Results Sales Analysis Item"."PY Closing Inventory Sale Amt")
                {
                }
                column(PY_KeyFigure_SaleRateCostAmount_Results; "Results Sales Analysis Item"."PY Sale Rate Cost Amount")
                {
                }
                column(PY_KeyFigure_SaleMarginSales_Results; "Results Sales Analysis Item"."PY Sale Margin Sales")
                {
                }
                column(PY_KeyFigure_LUG_Results; "Results Sales Analysis Item"."PY LUG")
                {
                }
                column(ItemPicture_Results; TempTenantMedia_GTT.Content)
                {
                }
                column(ShowPicture_Results; ShowPicture_G)
                {
                }

                trigger OnAfterGetRecord()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecRef_LTR: RecordRef;
                    OutStream_L: OutStream;
                    InStream_L: InStream;
                begin
                    //Artikelbild
                    ShowPicture_G := false;
                    if "Item No." <> '' then begin
                        if LastItemNo_G <> "Item No." then begin
                            Clear(TempBlob_GC);
                            TempTenantMedia_GTT.Reset();
                            TempTenantMedia_GTT.DeleteAll();
                            if Item_GT.Get("Item No.") then begin
                                LastItemNo_G := "Item No.";
                                RecRef_LTR.GetTable(Item_GT);
                                if FashionDocumentMgt_LC.GetPictureForRecord(TempBlob_GC, RecRef_LTR) then begin
                                    TempBlob_GC.CreateInStream(InStream_L);
                                    TempTenantMedia_GTT.Content.CreateOutStream(OutStream_L);
                                    CopyStream(OutStream_L, InStream_L);
                                    ShowPicture_G := true;
                                end;
                            end;
                        end;
                    end else
                        CurrReport.Skip();
                end;

                trigger OnPreDataItem()
                begin
                    Reset();
                    SetRange("Request ID", ParamSalesAnalysisItem_GT."Request ID");
                    LastItemNo_G := '';
                end;
            }

            trigger OnPreDataItem()
            begin
                Reset();
                SetRange("Request ID", ParamSalesAnalysisItem_GT."Request ID");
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
                        NotBlank = true;

                        trigger OnValidate()
                        begin
                            Clear(OLAPManagement_GC);
                            OLAPManagement_GC.CheckEndDate(StartDate_G, EndDate_G);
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
                group(Options)
                {
                    Caption = 'Options';
                    field(Top; Top_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Top';

                        trigger OnValidate()
                        begin
                            if Top_G = 0 then
                                Top_G := 10;
                        end;
                    }
                    field("Sort Order"; SortOrder_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Sort Order';
                        OptionCaption = 'ascending,descending';
                    }
                    field("Sort Key"; SortKey_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Sort Key';
                        OptionCaption = 'Item No.,Description,Sales Quantity,Sales Value,Inventory Quantity,Inventory Value,Sales Quote,Margin,Inventory Turnover';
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

            Top_G := 10;
            SortOrder_G := 0;
            SortKey_G := 0;
        end;
    }

    labels
    {
        Amount_Lbl = 'Amount';
        BrandFilterText_Lbl = 'Brand Filter';
        Code_Lbl = 'Code';
        Description_Lbl = 'Description';
        DivisionFilterText_Lbl = 'Division Filter';
        EvaluationPeriod_Lbl = 'Evaluation Period';
        Inventory_Lbl = 'Inventory';
        InventoryTurnover_Lbl = 'Invt. Turno.';
        Item_Lbl = 'Item';
        ItemCategoryFilterText_Lbl = 'Item Category Filter';
        ItemColour_Lbl = 'Item / Colour';
        ItemFilterText_Lbl = 'Item Filter';
        LocationFilterText_Lbl = 'Location Filter';
        MainWaregroupFilterText_Lbl = 'Main Waregroup Filter';
        Margin_Lbl = 'Margin';
        Of_Lbl = 'of';
        Page_Lbl = 'Page';
        ProfitRatio_Lbl = 'Profit Ratio';
        Quantity_Lbl = 'Quantity';
        Rate_Lbl = 'Prev. Year %';
        SalesQuote_Lbl = 'Sales Quote';
        SeasonFilterText_Lbl = 'Season Filter';
        Share_Lbl = 'Share %';
        SortOrder_Lbl = 'Sort Order';
        Top_Lbl = 'Top';
        Turnover_Lbl = 'Turnover';
        VendorFilterText_Lbl = 'Vendor Filter';
    }

    trigger OnPostReport()
    begin
        ResultsSalesAnalysisItem_GT.SetRange("Request ID", ParamSalesAnalysisItem_GT."Request ID");
        ResultsSalesAnalysisItem_GT.DeleteAll();
    end;

    trigger OnPreReport()
    var
        CompanyTxt: Label 'Mandant';
        TopTxt: Label 'Top';
        ItemTxt: Label 'Item';
        ObjectidTxt: Label '5407610';
    begin
        RequestID_G := 0;
        ReportName_G := StrSubstNo('%1 %2 %3', TopTxt, Top_G, ItemTxt);
        CompanyName_G := StrSubstNo('%1: %2', CompanyTxt, CompanyName());
        ServerName_G := StrSubstNo('%1', WorkDate());
        ObjectID_G := ObjectidTxt;

        //Setuptabelle auf Pflichtfelder prüfen
        OLAPSetup_GT.Get();
        OLAPSetup_GT.TestField("OLEDB User");
        OLAPSetup_GT.TestField("OLEDB PW");
        OLAPSetup_GT.TestField("Connection Timeout");
        OLAPSetup_GT.TestField("Command Timeout");

        //Steuerzeichen zum Ersetzen der Hochkommas
        Apostrophe_G := 39;

        //neuen Datensatz in Parametertabelle anlegen
        ParamSalesAnalysisItem_GT.Reset();
        ParamSalesAnalysisItem_GT.LockTable();
        if ParamSalesAnalysisItem_GT.FindLast() then
            RequestID_G := ParamSalesAnalysisItem_GT."Request ID";
        RequestID_G := RequestID_G + 1;

        ParamSalesAnalysisItem_GT.Init();
        ParamSalesAnalysisItem_GT."Request ID" := RequestID_G;
        ParamSalesAnalysisItem_GT."List ID" := ListID_G;
        ParamSalesAnalysisItem_GT."Start Date" := StartDate_G;
        ParamSalesAnalysisItem_GT."End Date" := EndDate_G;
        ParamSalesAnalysisItem_GT.Top := Top_G;
        ParamSalesAnalysisItem_GT."Sort Order" := SortOrder_G;
        ParamSalesAnalysisItem_GT."Sort Key" := SortKey_G;
        ParamSalesAnalysisItem_GT."Brand Filter Text" := DelChr(BrandFilterText_G, '=', Format(Apostrophe_G));
        ParamSalesAnalysisItem_GT."Division Filter Text" := DelChr(DivisionFilterText_G, '=', Format(Apostrophe_G));
        ParamSalesAnalysisItem_GT."Item Filter Text" := DelChr(ItemFilterText_G, '=', Format(Apostrophe_G));
        ParamSalesAnalysisItem_GT."Item Category Filter Text" := DelChr(ItemCategoryFilterText_G, '=', Format(Apostrophe_G));
        ParamSalesAnalysisItem_GT."Location Filter Text" := DelChr(LocationFilterText_G, '=', Format(Apostrophe_G));
        ParamSalesAnalysisItem_GT."Main Waregroup Filter Text" := DelChr(MainWaregroupFilterText_G, '=', Format(Apostrophe_G));
        ParamSalesAnalysisItem_GT."Season Filter Text" := DelChr(SeasonFilterText_G, '=', Format(Apostrophe_G));
        ParamSalesAnalysisItem_GT."Vendor Filter Text" := DelChr(VendorFilterText_G, '=', Format(Apostrophe_G));
        ParamSalesAnalysisItem_GT.Insert();

        //Trigger ansteuern
        ParamSalesAnalysisItem_GT.Processed := true;
        ParamSalesAnalysisItem_GT.Modify();
    end;

    var
        ResultsSalesAnalysisItem_GT: Record "BET FN Rslts Sales Analy Item";
        ParamSalesAnalysisItem_GT: Record "BET FN Param Sales Analy Item";
        OLAPSetup_GT: Record "BET FN OLAP Setup";
        TempTenantMedia_GTT: Record "Tenant Media" temporary;
        Item_GT: Record Item;
        TempBlob_GC: Codeunit "Temp Blob";
        OLAPManagement_GC: Codeunit "BET FN OLAP Mgt";
        Apostrophe_G: Char;
        EndDate_G: Date;
        StartDate_G: Date;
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
        Top_G: Integer;
        SortOrder_G: Option "ascending","descending";
        SortKey_G: Option "Item No.",Description,"Sales Quantity","Sales Value","Inventory Quantity","Inventory Value","Sales Quote",Margin,"Inventory Turnover";
        ObjectID_G: Text;
        LastItemNo_G: Code[20];
        ShowPicture_G: Boolean;

    [Scope('OnPrem')]
    procedure SetListID(ListID_P: Integer)
    begin
        ListID_G := ListID_P;
    end;
}

