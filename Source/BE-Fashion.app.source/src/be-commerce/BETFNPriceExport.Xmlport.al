/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
xmlport 5407547 "BET FN Price Export"
{
    // Fashion [be-commerce]
    // BEDAV SF 16.02.16 price includes vat

    Caption = 'Price Export';
    Direction = Export;
    Encoding = UTF8;
    FormatEvaluate = Xml;
    UseDefaultNamespace = true;

    schema
    {
        textelement(items)
        {
            MaxOccurs = Once;
            tableelement("Webshop Item Selection"; "BET FN WS Item Selection")
            {
                MinOccurs = Zero;
                RequestFilterFields = "Webshop Channel Code", "Source Type";
                XmlName = 'item';
                SourceTableView = SORTING("Webshop Channel Code", "Source Type", "Source Code 1", "Source Code 2", "Source Code 3") WHERE("Source Type" = CONST(27));
                fieldattribute(no; "Webshop Item Selection"."Source Code 1")
                {
                }
                textelement(itemVariants)
                {
                    MaxOccurs = Once;
                    tableelement(webshopitemselectionvariant; "BET FN WS Item Selection")
                    {
                        LinkFields = "Webshop Channel Code" = FIELD("Webshop Channel Code"), "Source Code 1" = FIELD("Source Code 1");
                        LinkTable = "Webshop Item Selection";
                        MinOccurs = Zero;
                        XmlName = 'itemVariant';
                        SourceTableView = SORTING("Webshop Channel Code", "Source Type", "Source Code 1", "Source Code 2", "Source Code 3") WHERE("Source Type" = CONST(5401), "First Released Date" = FILTER(<> 0D));
                        fieldattribute(code; WebshopItemSelectionVariant."Variant Code")
                        {
                        }
                        fieldelement(sizeRun; WebshopItemSelectionVariant."Size Run")
                        {
                        }
                        fieldelement(size; WebshopItemSelectionVariant.Size)
                        {
                        }
                        fieldelement(colour; WebshopItemSelectionVariant.Colour)
                        {
                            MaxOccurs = Once;
                        }
                        textelement(prices)
                        {
                            MaxOccurs = Once;
                            tableelement("Webshop Daily Sales Price"; "BET FN WS Daily Sales Price")
                            {
                                LinkFields = "Webshop Channel Code" = FIELD("Webshop Channel Code"), "Item No." = FIELD("Source Code 1"), "Item Variant" = FIELD("Source Code 2");
                                LinkTable = WebshopItemSelectionVariant;
                                MinOccurs = Zero;
                                XmlName = 'price';
                                SourceTableView = SORTING("Webshop Channel Code", "Item No.", "Item Variant", "Sales Type");
                                textelement(currency_g)
                                {
                                    MaxOccurs = Once;
                                    XmlName = 'currency';
                                }
                                textelement(unitprice_g)
                                {
                                    MaxOccurs = Once;
                                    XmlName = 'itemPrice';
                                }
                                textelement(labelprice_g)
                                {
                                    XmlName = 'itemUVP';
                                }
                                textelement(customerpricegroup_g)
                                {
                                    XmlName = 'customerPriceGroup';
                                }
                                textelement(priceincludesvat_g)
                                {
                                    XmlName = 'priceIncludesVAT';
                                }

                                trigger OnAfterGetRecord()
                                var
                                    GeneralLedgerSetup_LT: Record "General Ledger Setup";
                                begin
                                    if "Webshop Daily Sales Price".Currency <> '' then
                                        Currency_G := "Webshop Daily Sales Price".Currency
                                    else begin
                                        GeneralLedgerSetup_LT.Get();
                                        Currency_G := GeneralLedgerSetup_LT."LCY Code";
                                    end;

                                    UnitPrice_G := FormatAmount("Webshop Daily Sales Price"."Current Unit Price", "Webshop Daily Sales Price".Currency);
                                    LabelPrice_G := FormatAmount("Webshop Daily Sales Price"."Current Label Price", "Webshop Daily Sales Price".Currency);

                                    CustomerPriceGroup_G := "Webshop Daily Sales Price"."Sales Code";
                                    PriceIncludesVAT_G := Format("Webshop Daily Sales Price"."Price Includes VAT"); //BEDAV SF 16.02.16
                                end;
                            }
                        }
                    }
                }

                trigger OnAfterGetRecord()
                var
                    WebshopItemSelectionVariant_LT: Record "BET FN WS Item Selection";
                    WebshopItemSelectionItem_LT: Record "BET FN WS Item Selection";
                begin
                    DialogMgt_GC.UpdateDialog(0);

                    WebshopItemSelectionVariant_LT.Reset();
                    WebshopItemSelectionVariant_LT.SetRange("Webshop Channel Code", "Webshop Item Selection"."Webshop Channel Code");
                    WebshopItemSelectionVariant_LT.SetRange("Source Type", Database::"Item Variant");
                    WebshopItemSelectionVariant_LT.SetRange("Source Code 1", "Webshop Item Selection"."Source Code 1");
                    WebshopItemSelectionVariant_LT.SetFilter("First Released Date", '<>%1', 0D);
                    if WebshopItemSelectionVariant_LT.IsEmpty() then
                        currXMLport.Skip();

                    if CallFromWebservice_G then begin
                        WebshopItemSelectionItem_LT.Get("Webshop Item Selection"."Webshop Channel Code",
                                                        "Webshop Item Selection"."Source Type",
                                                        "Webshop Item Selection"."Source Code 1",
                                                        "Webshop Item Selection"."Source Code 2",
                                                        "Webshop Item Selection"."Source Code 3");
                        WebshopItemSelectionItem_LT."Sales Prices Sent to Webshop" := true;
                        WebshopItemSelectionItem_LT.Modify();
                    end;
                end;

                trigger OnPreXmlItem()
                var
                    ExportInventoriesTxt: Label 'Export Inventories';
                begin
                    WebshopEventJournal_GT.Filter := "Webshop Item Selection".GetFilters();
                    DialogMgt_GC.OpenDialog("Webshop Item Selection".Count(), ExportInventoriesTxt);
                end;
            }
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    trigger OnPostXmlPort()
    begin
        if not "Webshop Item Selection".IsEmpty() then
            "Webshop Item Selection".ModifyAll("Sales Prices Sent to Webshop", true);

        WebshopMgt_GC.FinishWebshopEventJournalEntry(WebshopEventJournal_GT, false, '');
        DialogMgt_GC.CloseDialog();
    end;

    trigger OnPreXmlPort()
    begin
        Clear(WebshopEventJournal_GT);
        WebshopMgt_GC.CreateWebshopEventJournalEntry(WebshopEventJournal_GT, false, 6, Xmlport::"BET FN Price Export", WebshopChannel_G);
    end;

    var
        WebshopEventJournal_GT: Record "BET FN WS Event Journal";
        DialogMgt_GC: Codeunit "BET FN Dialog Mgt";
        WebshopMgt_GC: Codeunit "BET FN WS Mgt";
        WebshopChannel_G: Code[10];
        CallFromWebservice_G: Boolean;

    [Scope('OnPrem')]
    procedure SetWebshopChannel(WebshopChannel_P: Code[10])
    begin
        WebshopChannel_G := WebshopChannel_P;
    end;

    [Scope('OnPrem')]
    procedure FormatAmount(Amount_P: Decimal; CurrencyCode_P: Code[10]): Text[30]
    var
        Currency_LT: Record Currency;
        GeneralLedgerSetup_LT: Record "General Ledger Setup";
        Rounding_L: Decimal;
    begin
        // Preis in Cent formatieren
        if CurrencyCode_P <> '' then begin
            Currency_LT.Get(CurrencyCode_P);  // muss existieren
            Rounding_L := Currency_LT."Amount Rounding Precision";
        end else begin
            GeneralLedgerSetup_LT.Get();
            Rounding_L := GeneralLedgerSetup_LT."Amount Rounding Precision";
        end;

        exit(Format(Amount_P / Rounding_L, 0, '<Precision,0:0><Standard Format,1>'));
    end;

    [Scope('OnPrem')]
    procedure GetXMLDate(Date_P: Date): Text[30]
    begin
        // XML-Datum ermitteln um leere Datumstags zu vermeiden
        if Date_P <> 0D then
            exit(Format(Date_P, 0, 9));

        exit('0001-01-01');
    end;

    [Scope('OnPrem')]
    procedure SetCalledFromWebservice(CallFromWebservice_P: Boolean)
    begin
        //BEDAV SF 27.04.15
        CallFromWebservice_G := CallFromWebservice_P;
    end;
}

