/// <summary>
/// [edi]
/// Modules: 
/// </summary>
report 5079467 "BET FN Crt Qte As PRICAT Ctlg"
{

    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Create Quote as PRICAT Catalog';
    ProcessingOnly = true;
    Extensible = true;
    Permissions = tabledata "BET FN EDI Export Handler" = r,
                      tabledata "Item Reference" = r,
                      tabledata "Sales Header" = rmi,
                      tabledata "Sales Line" = rmi,
                      tabledata Item = r,
                      tabledata "Item Variant" = r,
                      tabledata Customer = r;

    dataset
    {
        dataitem(Customer; Customer)
        {
            RequestFilterFields = "No.", "Chain Name", "Statistics Group";
            dataitem(Item; Item)
            {
                RequestFilterFields = "Item Category Code", "BET FN Season", "No.", "BET FN Colour Filter", "BET FN Size Run Filter", "BET FN Sizes Filter";
                dataitem("Item Variant"; "Item Variant")
                {
                    DataItemLink = "Item No." = field("No.");
                    DataItemTableView = sorting("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");

                    trigger OnAfterGetRecord()
                    var
                        ItemReference: Record "Item Reference";
                        SaleLine_LT: Record "Sales Line";
                    begin
                        ItemReference.Reset();
                        ItemReference.SetCurrentKey("Item No.", "Variant Code");
                        ItemReference.SetRange("Item No.", Item."No.");
                        ItemReference.SetRange("Variant Code", Code);
                        ItemReference.SetRange("Reference Type", ItemReference."Reference Type"::"BET FN GTIN");
                        ItemReference.SetFilter("Reference No.", '<>2*');

                        if ItemReference.FindFirst() then begin
                            SaleLine_LT.Reset();
                            SaleLine_LT.SetRange("Document Type", SalesHeader_GT."Document Type");
                            SaleLine_LT.SetRange("Document No.", SalesHeader_GT."No.");
                            SaleLine_LT.SetRange("BET FN GTIN Code", ItemReference."Reference No.");

                            if not SaleLine_LT.FindFirst() then begin
                                SaleLine_LT.Init();
                                SaleLine_LT."Document Type" := SalesHeader_GT."Document Type";
                                SaleLine_LT."Document No." := SalesHeader_GT."No.";
                                NextLineNo_G := NextLineNo_G + 10000;
                                SaleLine_LT."Line No." := NextLineNo_G;
                                SaleLine_LT.Insert();
                                SaleLine_LT.Validate(Type, SaleLine_LT.Type::Item);
                                SaleLine_LT.Validate("BET FN GTIN Code", ItemReference."Reference No.");
                                SaleLine_LT.Modify();
                            end;
                        end;

                        IndexItemVariant_G := IndexItemVariant_G + 1;
                        Window_G.Update(3, Round(IndexItemVariant_G / CountItemVariant_G * 10000, 1));
                    end;

                    trigger OnPostDataItem()
                    begin
                        IndexItem_G := IndexItem_G + 1;
                        Window_G.Update(2, Round(IndexItem_G / CountItem_G * 10000, 1));
                    end;

                    trigger OnPreDataItem()
                    begin
                        if Item.GetFilter("BET FN Colour Filter") <> '' then
                            SetFilter("BET FN Colour", Item.GetFilter("BET FN Colour Filter"));

                        if Item.GetFilter("BET FN Size Run Filter") <> '' then
                            SetFilter("BET FN Size Run", Item.GetFilter("BET FN Size Run Filter"));

                        if Item.GetFilter("BET FN Sizes Filter") <> '' then
                            SetFilter("BET FN Size", Item.GetFilter("BET FN Sizes Filter"));

                        IndexItemVariant_G := 0;
                        CountItemVariant_G := Count();
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    Commit(); // persist the generated catalog data before processing the next record
                end;

                trigger OnPostDataItem()
                begin
                    IndexCustomer_G := IndexCustomer_G + 1;
                    Window_G.Update(1, Round(IndexCustomer_G / CountCustomer_G * 10000, 1));
                end;

                trigger OnPreDataItem()
                begin
                    SetRange("BET FN Ident Nos Type Enum", Item."BET FN Ident Nos Type Enum"::GTIN);
                    IndexItem_G := 0;
                    CountItem_G := Count();
                end;
            }

            trigger OnAfterGetRecord()
            var
                SaleLine_LT: Record "Sales Line";
            begin
                if not NoHeaderCreation_G then begin
                    SalesHeader_GT.Init();
                    SalesHeader_GT."Document Type" := SalesHeader_GT."Document Type"::Quote;
                    SalesHeader_GT."No." := '';
                    SalesHeader_GT.Insert(true);
                    SalesHeader_GT.Validate("Sell-to Customer No.", Customer."No.");
                end;

                SalesHeader_GT."BET FN PRICAT Catalog" := true;
                SalesHeader_GT.Modify();

                if CreateOUTPRICAT_G then begin
                    TempSalesHeader_GT.Init();
                    TempSalesHeader_GT.TransferFields(SalesHeader_GT);
                    TempSalesHeader_GT.Insert();
                end;

                SaleLine_LT.Reset();
                SaleLine_LT.SetRange("Document Type", SalesHeader_GT."Document Type");
                SaleLine_LT.SetRange("Document No.", SalesHeader_GT."No.");
                if SaleLine_LT.FindLast() then
                    NextLineNo_G := SaleLine_LT."Line No."
                else
                    NextLineNo_G := 0;
            end;

            trigger OnPreDataItem()
            var
                CreatingPricatLbl: Label 'Creating PRICAT Catalog';
                CustomerLbl: Label 'Customers';
                ItemLbl: Label 'Item';
                ItemVariantLbl: Label 'Item Variant';
            begin
                Window_G.Open(CreatingPricatLbl + '\' + ItemVariantLbl + '@3@@@@@@@@@@@@@@@@@@@@\' +
                ItemLbl + '@2@@@@@@@@@@@@@@@@@@@@\' + CustomerLbl + '@1@@@@@@@@@@@@@@@@@@@@');

                if NoHeaderCreation_G then
                    Customer.SetRange("No.", SalesHeader_GT."Sell-to Customer No.");

                CountCustomer_G := Count();
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(CreateOUTPRICAT; CreateOUTPRICAT_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Create OUT PRICAT';
                        ToolTip = 'Specifies if OUT PRICAT will be created.';

                        trigger OnValidate()
                        begin
                            UpdateRequestPage();
                        end;
                    }
                    field(ExportToFile; ExportToFile_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Export to file';
                        Editable = ExportToFileEditable;
                        ToolTip = 'Specifies if PRICAT will be exported as file.';
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnInit()
        begin
            ExportToFileEditable := true;
        end;

        trigger OnOpenPage()
        begin
            UpdateRequestPage();
        end;
    }

    labels
    {
    }

    trigger OnPostReport()
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        SalesHeader_LT: Record "Sales Header";
        SaleLine_LT: Record "Sales Line";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
    // OUTPRICATHeader_LT: Record "OUT PRICAT Header";
    // OUTPRICATMgt_LC: Codeunit "OUT PRICAT Mgt.";
    begin
        if CreateOUTPRICAT_G then begin
            TempSalesHeader_GT.Reset();
            if TempSalesHeader_GT.Find('-') then
                repeat
                    SaleLine_LT.Reset();
                    SaleLine_LT.SetRange("Document Type", TempSalesHeader_GT."Document Type");
                    SaleLine_LT.SetRange("Document No.", TempSalesHeader_GT."No.");
                    if not SaleLine_LT.IsEmpty() then begin
                        SalesHeader_LT.Get(TempSalesHeader_GT."Document Type", TempSalesHeader_GT."No.");
                        if EDIExportMgt_LC.CreateEdiExportHandlerEntryEx(Database::"Sales Header", SalesHeader_LT."Document Type".AsInteger(), SalesHeader_LT."No.",
                                                                       EDIExportHandler_LT."EDI Document Type"::"OUT PRICAT", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, true, Enum::"BET FN EDI OUT Processing Type"::" ")
                        then begin
                            EDIExportHandler_LT.SetRecFilter();
                            EDIExportMgt_LC.StartCalcEntriesForCreate(EDIExportHandler_LT);
                        end;

                        if ExportToFile_G then
                            EDIExportMgt_LC.ProcessEntryForExport(EDIExportHandler_LT);
                    end;
                /*statt:
                if SaleLine_LT.FindFirst() then begin
                  SalesHeader_LT.Get(TempSalesHeader_GT."Document Type",TempSalesHeader_GT."No.");
                  OUTPRICATMgt_LC.CreatePRICATFromSalesQuote(SalesHeader_LT,OUTPRICATHeader_LT);
                  if ExportToFile_G then
                    OUTPRICATMgt_LC.AddPRICATToGlobalTempRec(OUTPRICATHeader_LT);
                end;
                */
                until TempSalesHeader_GT.Next() = 0;
        end;

        /*BEDAV BL 14.03.2016 - auskommentiert
        if ExportToFile_G then
          OUTPRICATMgt_LC.ExportGlobalTempRecToFile;
        */

    end;

    var
        SalesHeader_GT: Record "Sales Header";
        TempSalesHeader_GT: Record "Sales Header" temporary;
        CreateOUTPRICAT_G: Boolean;
        ExportToFile_G: Boolean;
        ExportToFileEditable: Boolean;
        NoHeaderCreation_G: Boolean;
        Window_G: Dialog;
        CountCustomer_G: Integer;
        CountItem_G: Integer;
        CountItemVariant_G: Integer;
        IndexCustomer_G: Integer;
        IndexItem_G: Integer;
        IndexItemVariant_G: Integer;
        NextLineNo_G: Integer;

    procedure SetSalesHeader(SalesHeader_PT: Record "Sales Header")
    begin
        SalesHeader_GT.Get(SalesHeader_PT."Document Type", SalesHeader_PT."No.");
        SalesHeader_GT.TestField("Document Type", SalesHeader_GT."Document Type"::Quote);
        NoHeaderCreation_G := true;
    end;

    procedure SetParameters(CreateOUPRICAT_P: Boolean; ExportToFile_P: Boolean)
    begin
        CreateOUTPRICAT_G := CreateOUPRICAT_P;
        ExportToFile_G := ExportToFile_P;
    end;

    local procedure UpdateRequestPage()
    begin
        ExportToFileEditable := CreateOUTPRICAT_G;
        if not CreateOUTPRICAT_G then
            ExportToFile_G := false;
    end;
}