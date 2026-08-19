/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
report 5407614 "BET FN Sales Analysis Item Pic"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';
    // 

    ApplicationArea = All;
    UsageCategory = None;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/SalesAnalysisItemPicture.rdlc';

    Caption = 'Sales Analysis Item with Picture';
    Extensible = true;
    Permissions = tabledata "BET FN OLAP Setup" = r,
        tabledata "BET FN Param Sales Analy Item" = rmi,
        tabledata "BET FN Rslts Sales Analy Item" = d,
        tabledata "Item" = r;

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
            column(ObjectID; ObjectID)
            {
            }
        }
        dataitem("Param. Sales Analysis Item"; "BET FN Param Sales Analy Item")
        {
            DataItemTableView = sorting("Request ID");
            column(StartDateParameter; "Param. Sales Analysis Item"."Start Date")
            {
            }
            column(EndDateParameter; "Param. Sales Analysis Item"."End Date")
            {
            }
            column(TopParameter; "Param. Sales Analysis Item".Top)
            {
            }
            column(SortOrderParameter; "Param. Sales Analysis Item"."Sort Order")
            {
            }
            column(SortKeyParameter; "Param. Sales Analysis Item"."Sort Key")
            {
            }
            column(ItemFilterTextParameter; "Param. Sales Analysis Item"."Item Filter Text")
            {
            }
            column(BrandFilterTextParameter; "Param. Sales Analysis Item"."Brand Filter Text")
            {
            }
            column(LocationFilterTextParameter; "Param. Sales Analysis Item"."Location Filter Text")
            {
            }
            column(SeasonFilterTextParameter; "Param. Sales Analysis Item"."Season Filter Text")
            {
            }
            column(ItemCategoryFilterTextParameter; "Param. Sales Analysis Item"."Item Category Filter Text")
            {
            }
            column(MainWaregroupFilterTextParameter; "Param. Sales Analysis Item"."Main Waregroup Filter Text")
            {
            }
            column(DivisionFilterTextParameter; "Param. Sales Analysis Item"."Division Filter Text")
            {
            }
            column(VendorFilterTextParameter; "Param. Sales Analysis Item"."Vendor Filter Text")
            {
            }
            dataitem("Results Sales Analysis Item"; "BET FN Rslts Sales Analy Item")
            {
                DataItemLink = "Request ID" = field("Request ID");
                DataItemTableView = sorting("Rec ID");
                column(RecIDResults; "Results Sales Analysis Item"."Rec ID")
                {
                }
                column(RequestIDResults; "Results Sales Analysis Item"."Request ID")
                {
                }
                column(ItemNoResults; "Results Sales Analysis Item"."Item No.")
                {
                }
                column(DescriptionResults; "Results Sales Analysis Item".Description)
                {
                }
                column(ColourResults; "Results Sales Analysis Item".Colour)
                {
                }
                column(ColourDescriptionResults; "Results Sales Analysis Item"."Colour Description")
                {
                }
                column(StartDateResults; "Results Sales Analysis Item"."Start Date")
                {
                }
                column(EndDateResults; "Results Sales Analysis Item"."End Date")
                {
                }
                column(SaleQuantityResults; "Results Sales Analysis Item"."Sale Quantity")
                {
                }
                column(SaleCostAmountResults; "Results Sales Analysis Item"."Sale Cost Amount")
                {
                }
                column(SaleRealizedAmountGrossResults; "Results Sales Analysis Item"."Sale Realized Amount Gross")
                {
                }
                column(SaleGrossAmountLPResults; "Results Sales Analysis Item"."Sale Gross Amount %LP")
                {
                }
                column(InventoryQuantityResults; "Results Sales Analysis Item"."Closing Inventory Quantity")
                {
                }
                column(InventoryCostAmountResults; "Results Sales Analysis Item"."Closing Inventory Cost Amount")
                {
                }
                column(InventorySaleAmountResults; "Results Sales Analysis Item"."Closing Inventory Sale Amount")
                {
                }
                column(InventorySaleAmountLPResults; "Results Sales Analysis Item"."Closing Inv Sale Amount %LP")
                {
                }
                column(KeyFigureSaleRateCostAmountResults; "Results Sales Analysis Item"."Sale Rate Cost Amount")
                {
                }
                column(KeyFigureSaleMarginSalesResults; "Results Sales Analysis Item"."Sale Margin Sales")
                {
                }
                column(KeyFigureLUGResults; "Results Sales Analysis Item".LUG)
                {
                }
                column(PYStartDateResults; "Results Sales Analysis Item"."PY Start Date")
                {
                }
                column(PYEndDateResults; "Results Sales Analysis Item"."PY End Date")
                {
                }
                column(PYSaleQuantityResults; "Results Sales Analysis Item"."PY Sale Quantity")
                {
                }
                column(PYSaleCostAmountResults; "Results Sales Analysis Item"."PY Sale Cost Amount")
                {
                }
                column(PYSaleRealizedAmountGrossResults; "Results Sales Analysis Item"."PY Sale Realized Amount Gross")
                {
                }
                column(PYInventoryQuantityResults; "Results Sales Analysis Item"."PY Closing Inventory Quantity")
                {
                }
                column(PYInventoryCostAmountResults; "Results Sales Analysis Item"."PY Closing Inventory Cost Amt")
                {
                }
                column(PYInventorySaleAmountResults; "Results Sales Analysis Item"."PY Closing Inventory Sale Amt")
                {
                }
                column(PYKeyFigureSaleRateCostAmountResults; "Results Sales Analysis Item"."PY Sale Rate Cost Amount")
                {
                }
                column(PYKeyFigureSaleMarginSalesResults; "Results Sales Analysis Item"."PY Sale Margin Sales")
                {
                }
                column(PYKeyFigureLUGResults; "Results Sales Analysis Item"."PY LUG")
                {
                }
                column(ItemPictureResults; TempTenantMedia.Content)
                {
                }
                column(ShowPictureResults; ShowPicture)
                {
                }

                trigger OnAfterGetRecord()
                var
                    OLAPDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                    RecRef: RecordRef;
                    InStream: InStream;
                    OutStream: OutStream;
                begin
                    //Artikelbild
                    ShowPicture := false;
                    if "Item No." <> '' then begin
                        if LastItemNo <> "Item No." then begin
                            Clear(TempBlob);
                            TempTenantMedia.Reset();
                            TempTenantMedia.DeleteAll();
                            if ItemRecord.Get("Item No.") then begin
                                LastItemNo := "Item No.";
                                RecRef.GetTable(ItemRecord);
                                if OLAPDocumentMgt.GetPictureForRecord(TempBlob, RecRef) then begin
                                    TempBlob.CreateInStream(InStream);
                                    TempTenantMedia.Content.CreateOutStream(OutStream);
                                    CopyStream(OutStream, InStream);
                                    ShowPicture := true;
                                end;
                            end;
                        end;
                    end else
                        CurrReport.Skip();
                end;

                trigger OnPreDataItem()
                begin
                    Reset();
                    SetRange("Request ID", BETFNParamSalesAnalyItem."Request ID");
                    LastItemNo := '';
                end;
            }

            trigger OnPreDataItem()
            begin
                Reset();
                SetRange("Request ID", BETFNParamSalesAnalyItem."Request ID");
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
                    field(From; StartDate)
                    {
                        ApplicationArea = All;
                        Caption = 'From';
                        NotBlank = true;
                        ToolTip = 'Specifies the value of the From field.';
                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckStartDate(StartDate);
                        end;
                    }
                    field("To"; EndDate)
                    {
                        ApplicationArea = All;
                        Caption = 'To';
                        NotBlank = true;
                        ToolTip = 'Specifies the value of the To field.';
                        trigger OnValidate()
                        begin
                            Clear(BETFNOLAPMgt);
                            BETFNOLAPMgt.CheckEndDate(StartDate, EndDate);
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
                group(Options)
                {
                    Caption = 'Options';
                    field(Top; TopVar)
                    {
                        ApplicationArea = All;
                        Caption = 'Top';
                        ToolTip = 'Specifies the value of the Top field.';
                        trigger OnValidate()
                        begin
                            if TopVar = 0 then
                                TopVar := 10;
                        end;
                    }
                    field("Sort Order"; SortOrder)
                    {
                        ApplicationArea = All;
                        Caption = 'Sort Order';
                        ToolTip = 'Specifies the value of the Sort Order field.';
                    }
                    field("Sort Key"; SortKey)
                    {
                        ApplicationArea = All;
                        Caption = 'Sort Key';
                        ToolTip = 'Specifies the value of the Sort Key field.';
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnInit()
        begin
            Clear(BETFNOLAPMgt);
            BETFNOLAPMgt.SetInitDate(StartDate, EndDate);

            TopVar := 10;
            SortOrder := SortOrder::Ascending;
            SortKey := SortKey::"Item No.";
        end;
    }

    labels
    {
        AmountLbl = 'Amount';
        BrandFilterTextLbl = 'Brand Filter';
        CodeLbl = 'Code';
        DescriptionLbl = 'Description';
        DivisionFilterTextLbl = 'Division Filter';
        EvaluationPeriodLbl = 'Evaluation Period';
        InventoryLbl = 'Inventory';
        InventoryTurnoverLbl = 'Invt. Turno.';
        ItemLbl = 'Item';
        ItemCategoryFilterTextLbl = 'Item Category Filter';
        ItemColourLbl = 'Item / Colour';
        ItemFilterTextLbl = 'Item Filter';
        LocationFilterTextLbl = 'Location Filter';
        MainWaregroupFilterTextLbl = 'Main Waregroup Filter';
        MarginLbl = 'Margin';
        OfLbl = 'of';
        PageLbl = 'Page';
        ProfitRatioLbl = 'Profit Ratio';
        QuantityLbl = 'Quantity';
        RateLbl = 'Prev. Year %';
        SalesQuoteLbl = 'Sales Quote';
        SeasonFilterTextLbl = 'Season Filter';
        ShareLbl = 'Share %';
        SortOrderLbl = 'Sort Order';
        TopLbl = 'Top';
        TurnoverLbl = 'Turnover';
        VendorFilterTextLbl = 'Vendor Filter';
    }

    trigger OnPostReport()
    begin
        BETFNRsltsSalesAnalyItem.SetRange("Request ID", BETFNParamSalesAnalyItem."Request ID");
        BETFNRsltsSalesAnalyItem.DeleteAll();
    end;

    trigger OnPreReport()
    var
        CompanyTxt: Label 'Mandant';
        ItemTxt: Label 'Item';
        ObjectidTxt: Label '5407610';
        TopTxt: Label 'Top';
    begin
        ListID := 0;
        RequestID := 0;
        ReportName := StrSubstNo('%1 %2 %3', TopTxt, TopVar, ItemTxt);
        CompanyName := StrSubstNo('%1: %2', CompanyTxt, CompanyName());
        ServerName := StrSubstNo('%1', WorkDate());
        ObjectID := ObjectidTxt;

        //Setuptabelle auf Pflichtfelder prüfen
        BETFNOLAPSetup.Get();
        BETFNOLAPSetup.TestField("OLEDB User");
        BETFNOLAPSetup.TestField("OLEDB PW");
        BETFNOLAPSetup.TestField("Connection Timeout");
        BETFNOLAPSetup.TestField("Command Timeout");

        //Steuerzeichen zum Ersetzen der Hochkommas
        Apostrophe := 39;

        //neuen Datensatz in Parametertabelle anlegen
        BETFNParamSalesAnalyItem.Reset();
        BETFNParamSalesAnalyItem.ReadIsolation := BETFNRsltsSalesAnalyItem.ReadIsolation::UpdLock;

        if BETFNParamSalesAnalyItem.FindLast() then
            RequestID := BETFNParamSalesAnalyItem."Request ID";

        RequestID := RequestID + 1;

        BETFNParamSalesAnalyItem.Init();
        BETFNParamSalesAnalyItem."Request ID" := RequestID;
        BETFNParamSalesAnalyItem."List ID" := ListID;
        BETFNParamSalesAnalyItem."Start Date" := StartDate;
        BETFNParamSalesAnalyItem."End Date" := EndDate;
        BETFNParamSalesAnalyItem.Top := TopVar;
        BETFNParamSalesAnalyItem."Sort Order" := SortOrder;
        BETFNParamSalesAnalyItem."Sort Key" := SortKey;
        BETFNParamSalesAnalyItem."Brand Filter Text" := DelChr(BrandFilterText, '=', Format(Apostrophe));
        BETFNParamSalesAnalyItem."Division Filter Text" := DelChr(DivisionFilterText, '=', Format(Apostrophe));
        BETFNParamSalesAnalyItem."Item Filter Text" := DelChr(ItemFilterText, '=', Format(Apostrophe));
        BETFNParamSalesAnalyItem."Item Category Filter Text" := DelChr(ItemCategoryFilterText, '=', Format(Apostrophe));
        BETFNParamSalesAnalyItem."Location Filter Text" := DelChr(LocationFilterText, '=', Format(Apostrophe));
        BETFNParamSalesAnalyItem."Main Waregroup Filter Text" := DelChr(MainWaregroupFilterText, '=', Format(Apostrophe));
        BETFNParamSalesAnalyItem."Season Filter Text" := DelChr(SeasonFilterText, '=', Format(Apostrophe));
        BETFNParamSalesAnalyItem."Vendor Filter Text" := DelChr(VendorFilterText, '=', Format(Apostrophe));
        BETFNParamSalesAnalyItem.Insert();

        //Trigger ansteuern
        BETFNParamSalesAnalyItem.Processed := true;
        BETFNParamSalesAnalyItem.Modify();
    end;

    var
        BETFNOLAPSetup: Record "BET FN OLAP Setup";
        BETFNParamSalesAnalyItem: Record "BET FN Param Sales Analy Item";
        BETFNRsltsSalesAnalyItem: Record "BET FN Rslts Sales Analy Item";
        ItemRecord: Record Item;
        TempTenantMedia: Record "Tenant Media" temporary;
        BETFNOLAPMgt: Codeunit "BET FN OLAP Mgt";
        TempBlob: Codeunit "Temp Blob";
        ShowPicture: Boolean;
        Apostrophe: Char;
        LastItemNo: Code[20];
        EndDate: Date;
        StartDate: Date;
        SortKey: Enum "BET FN Sales Any Dyn Sort Key";
        SortOrder: Enum "BET FN Sort Order";
        ListID: Integer;
        RequestID: Integer;
        TopVar: Integer;
        CompanyName: Text;
        ObjectID: Text;
        ReportName: Text;
        ServerName: Text;
        BrandFilterText: Text[250];
        DivisionFilterText: Text[250];
        ItemCategoryFilterText: Text[250];
        ItemFilterText: Text[250];
        LocationFilterText: Text[250];
        MainWaregroupFilterText: Text[250];
        SeasonFilterText: Text[250];
        VendorFilterText: Text[250];
}

