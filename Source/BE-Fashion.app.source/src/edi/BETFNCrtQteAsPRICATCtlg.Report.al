/// <summary>
/// [edi]
/// Modules: 
/// </summary>
report 5079467 "BET FN Crt Qte As PRICAT Ctlg"
{
    // BEDAV BL 14.03.2016 : Anpassung an Erstelllung über EDI Export Handler
    // BEDAV CZ 11.04.16 Parameter ergänzt
    // beterna SCH BL 27.04.2017 : SETRECFILTER vor Erstellung PRICAT Beleg

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Create Quote as PRICAT Catalog';
    ProcessingOnly = true;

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
                    DataItemLink = "Item No." = FIELD("No.");
                    DataItemTableView = SORTING("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");

                    trigger OnAfterGetRecord()
                    var
                        EAN_LT: Record "BET FN EAN";
                        SaleLine_LT: Record "Sales Line";
                    begin
                        EAN_LT.Reset();
                        EAN_LT.SetCurrentKey("Item No.", "Variant Code");
                        EAN_LT.SetRange("Item No.", Item."No.");
                        EAN_LT.SetRange("Variant Code", Code);
                        EAN_LT.SetRange("EAN Type", EAN_LT."EAN Type"::"Item Variant");
                        EAN_LT.SetFilter(Code, '<>2*');
                        if EAN_LT.FindFirst() then begin
                            SaleLine_LT.Reset();
                            SaleLine_LT.SetRange("Document Type", SalesHeader_GT."Document Type");
                            SaleLine_LT.SetRange("Document No.", SalesHeader_GT."No.");
                            SaleLine_LT.SetRange("BET FN EAN Code", EAN_LT.Code);
                            if not SaleLine_LT.FindFirst() then begin
                                SaleLine_LT.Init();
                                SaleLine_LT."Document Type" := SalesHeader_GT."Document Type";
                                SaleLine_LT."Document No." := SalesHeader_GT."No.";
                                NextLineNo_G := NextLineNo_G + 10000;
                                SaleLine_LT."Line No." := NextLineNo_G;
                                SaleLine_LT.Insert();
                                SaleLine_LT.Validate(Type, SaleLine_LT.Type::Item);
                                SaleLine_LT.Validate("BET FN EAN Code", EAN_LT.Code);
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
                    Commit();
                end;

                trigger OnPostDataItem()
                begin
                    IndexCustomer_G := IndexCustomer_G + 1;
                    Window_G.Update(1, Round(IndexCustomer_G / CountCustomer_G * 10000, 1));
                end;

                trigger OnPreDataItem()
                begin
                    SetRange("BET FN Identification Nos Type", Item."BET FN Identification Nos Type"::EAN);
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
                ItemVariantLbl: Label 'Item Variant';
                ItemLbl: Label 'Item';
                CustomerLbl: Label 'Customers';
                CreatingPricatLbl: Label 'Creating PRICAT Catalog';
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
            area(content)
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
        SaleLine_LT: Record "Sales Line";
        SalesHeader_LT: Record "Sales Header";
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
    // OUTPRICATHeader_LT: Record "OUT PRICAT Header";
    // OUTPRICATMgt_LC: Codeunit "OUT PRICAT Mgt.";
    begin
        if CreateOUTPRICAT_G then begin
            TempSalesHeader_GT.Reset();
            if TempSalesHeader_GT.Find('-') then begin
                repeat
                    SaleLine_LT.Reset();
                    SaleLine_LT.SetRange("Document Type", TempSalesHeader_GT."Document Type");
                    SaleLine_LT.SetRange("Document No.", TempSalesHeader_GT."No.");
                    //BEDAV BL 14.03.2016 ...
                    if not SaleLine_LT.IsEmpty() then begin
                        SalesHeader_LT.Get(TempSalesHeader_GT."Document Type", TempSalesHeader_GT."No.");
                        if EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Sales Header", SalesHeader_LT."Document Type".AsInteger(), SalesHeader_LT."No.",
                                                                       EDIExportHandler_LT."EDI Document Type"::"OUT PRICAT", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, true, 0)   // BEDAV CZ 11.04.16 Parameter ergänzt
                        then begin
                            EDIExportHandler_LT.SetRecFilter(); //beterna BL 27.04.2017
                            EDIExportMgt_LC.StartCalcEntriesForCreate(EDIExportHandler_LT);
                        end; //beterna SCH BL 27.04.2017

                        if ExportToFile_G then
                            EDIExportMgt_LC.ProcessEntryForExport(EDIExportHandler_LT);
                    end;
                /*statt:
                IF SaleLine_LT.FindFirst() then begin
                  SalesHeader_LT.Get(TempSalesHeader_GT."Document Type",TempSalesHeader_GT."No.");
                  OUTPRICATMgt_LC.CreatePRICATFromSalesQuote(SalesHeader_LT,OUTPRICATHeader_LT);
                  IF ExportToFile_G THEN
                    OUTPRICATMgt_LC.AddPRICATToGlobalTempRec(OUTPRICATHeader_LT);
                end;
                */
                // ... BEDAV BL 14.03.2016
                until TempSalesHeader_GT.Next() = 0;
            end;
        end;

        /*BEDAV BL 14.03.2016 - auskommentiert
        IF ExportToFile_G THEN
          OUTPRICATMgt_LC.ExportGlobalTempRecToFile;
        */

    end;

    var
        SalesHeader_GT: Record "Sales Header";
        TempSalesHeader_GT: Record "Sales Header" temporary;
        Window_G: Dialog;
        CountCustomer_G: Integer;
        IndexCustomer_G: Integer;
        CountItem_G: Integer;
        IndexItem_G: Integer;
        CountItemVariant_G: Integer;
        IndexItemVariant_G: Integer;
        NextLineNo_G: Integer;
        NoHeaderCreation_G: Boolean;
        CreateOUTPRICAT_G: Boolean;
        ExportToFile_G: Boolean;
        [InDataSet]
        ExportToFileEditable: Boolean;

    [Scope('OnPrem')]
    procedure SetSalesHeader(SalesHeader_PT: Record "Sales Header")
    begin
        SalesHeader_GT.Get(SalesHeader_PT."Document Type", SalesHeader_PT."No.");
        SalesHeader_GT.TestField("Document Type", SalesHeader_GT."Document Type"::Quote);
        //SalesHeader_GT.TestField("PRICAT Catalog",FALSE); //BEDAV BL 14.03.2016
        NoHeaderCreation_G := true;
    end;

    [Scope('OnPrem')]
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

