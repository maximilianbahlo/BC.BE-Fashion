/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
xmlport 5407541 "BET FN Item Export"
{
    // BEDAV [be-commerce] CW  22.11.13 Objekt angelegt
    // TODO and Sortierung auf Item SORTING(Field70900) WHERE(Field70900=CONST(Yes))
    // BEDAV [be-commerce] ROP 15.12.14 CrossSelling auf Farbe, Größe und Variante erweitert
    //                               Für Kategorie, dynamic Attribute, AttachmentVariant und FreeTextAttribute das Attribut "MinOccurs" auf Zero
    //                               itemVariant -- Filter erweitert --  "First Released Date"
    // BEDAV [be-commerce] SF 26.01.15 Washing Labels

    Caption = 'Item Export';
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
                RequestFilterFields = "Webshop Channel Code", "Source Code 1";
                XmlName = 'item';
                SourceTableView = WHERE("Source Type" = CONST(27));
                textattribute(itemno_g)
                {
                    XmlName = 'no';
                }
                textelement(brand_g)
                {
                    XmlName = 'brand';
                }
                textelement(season_g)
                {
                    XmlName = 'season';
                }
                textelement(vendorno_g)
                {
                    XmlName = 'vendor';
                }
                textelement(vendorname_g)
                {
                    XmlName = 'vendorName';
                }
                textelement(WashingLabels)
                {
                    tableelement("Washing Labels assigned"; "BET FN Washing Labels Assigned")
                    {
                        LinkFields = "Item No." = FIELD("Item No.");
                        LinkTable = "Webshop Item Selection";
                        XmlName = 'washingLabel';
                        fieldattribute(value; "Washing Labels assigned"."Washing Label Code")
                        {
                        }
                    }
                }
                textelement(itemdescriptions_g)
                {
                    XmlName = 'description';
                }
                textelement(itemDescriptions)
                {
                    MaxOccurs = Once;
                    tableelement("Webshop Properties Assigned"; "BET FN WS Properties Assigned")
                    {
                        XmlName = 'language';
                        SourceTableView = SORTING("Source Type", "Source Code 1", "Source Code 2", "Source Code 3", "Destination Type", "Destination Code 1", "Destination Code 2", "Destination Code 3");
                        fieldattribute(language; "Webshop Properties Assigned"."Destination Code 1")
                        {
                        }
                        textelement(metatitle_g)
                        {
                            XmlName = 'metaTitle';
                        }
                        textelement(descriptions)
                        {
                            MaxOccurs = Once;
                            tableelement(Integer; Integer)
                            {
                                MinOccurs = Zero;
                                XmlName = 'description';
                                SourceTableView = SORTING(Number);
                                textattribute(descrtype_g)
                                {
                                    XmlName = 'type';
                                }
                                textattribute(webshopchannel_g)
                                {
                                    XmlName = 'channel';
                                }
                                textelement(descrtext_g)
                                {
                                    MaxOccurs = Once;
                                    TextType = BigText;
                                    XmlName = 'text';
                                }

                                trigger OnAfterGetRecord()
                                var
                                    TempTenantMedia_LTT: Record "Tenant Media" temporary;
                                    // TempBlob_LC: Codeunit "Temp Blob";
                                    BLOBTextEditMgt_LC: Codeunit "BET FN Blob Text Editor Mgt";
                                    RecRef_LRR: RecordRef;
                                begin
                                    if Integer.Number = 1 then
                                        TempTableTranslationDescriptions_GTT.Find('-')
                                    else
                                        TempTableTranslationDescriptions_GTT.Next();

                                    TempTableTranslationDescriptions_GTT.CalcFields("Formatted Text");
                                    TempTenantMedia_LTT.Init();
                                    TempTenantMedia_LTT.ID := CreateGuid();
                                    TempTenantMedia_LTT.Height := TempTableTranslationDescriptions_GTT."Line Type";
                                    TempTenantMedia_LTT.Content := TempTableTranslationDescriptions_GTT."Formatted Text";
                                    TempTenantMedia_LTT.Insert();
                                    DescrType_G := Format(TempTableTranslationDescriptions_GTT."Line Type");

                                    RecRef_LRR.GetTable(TempTenantMedia_LTT);
                                    BLOBTextEditMgt_LC.BLOBtoText(DescrText_G, RecRef_LRR, TempTenantMedia_LTT.FieldNo(Content), false);
                                end;

                                trigger OnPreXmlItem()
                                var
                                    WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
                                begin
                                    WebshopTextMgt_LC.GetTexts(Item_GT, '', "Webshop Properties Assigned"."Destination Code 1", "Webshop Item Selection"."Webshop Channel Code", TempTableTranslationDescriptions_GTT);
                                    Integer.SetRange(Number, 1, TempTableTranslationDescriptions_GTT.Count());
                                end;
                            }
                        }

                        trigger OnAfterGetRecord()
                        var
                            WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
                        begin
                            Clear(TempTableTranslationDescriptions_GTT);
                            TempTableTranslationDescriptions_GTT.DeleteAll();
                            // Meta Titel ...
                            MetaTitle_G := WebshopTextMgt_LC.GetMetaTitle(Item_GT, "Webshop Properties Assigned"."Destination Code 1", "Webshop Item Selection"."Webshop Channel Code");
                            // ... Meta Titel
                        end;

                        trigger OnPreXmlItem()
                        begin
                            "Webshop Properties Assigned".SetRange("Source Type", Database::"BET FN WS Channel");
                            "Webshop Properties Assigned".SetRange("Source Code 1", "Webshop Item Selection"."Webshop Channel Code");
                            "Webshop Properties Assigned".SetRange("Destination Type", Database::Language);
                            "Webshop Properties Assigned".SetFilter("Destination Code 1", '<>%1', '');
                        end;
                    }
                }
                textelement(categories)
                {
                    MaxOccurs = Once;
                    tableelement("Webshop Category Assigned"; "BET FN WS Category Assigned")
                    {
                        LinkFields = "Item No." = FIELD("Source Code 1"), "Webshop Channel Code" = FIELD("Webshop Channel Code");
                        LinkTable = "Webshop Item Selection";
                        MinOccurs = Zero;
                        XmlName = 'category';
                        SourceTableView = SORTING("Item No.", "Webshop Channel Code", "Webshop Category Code");
                        fieldelement(code; "Webshop Category Assigned"."Webshop Category Code")
                        {
                        }
                        fieldelement(main; "Webshop Category Assigned"."Main Category")
                        {
                        }
                    }
                }
                textelement(dynamicAttributes)
                {
                    MaxOccurs = Once;
                    tableelement("Dynamic Attribute Assigned"; "BET FN Dynamic Attribute Assgd")
                    {
                        LinkFields = "Item No." = FIELD("Source Code 1"), "Webshop Channel Code" = FIELD("Webshop Channel Code");
                        LinkTable = "Webshop Item Selection";
                        MinOccurs = Zero;
                        XmlName = 'dynamicAttribute';
                        SourceTableView = SORTING("Item No.", "Variant Code", "Webshop Channel Code", "Dynamic Attribute Code", "Dynamic Attribute Value Code");
                        fieldelement(code; "Dynamic Attribute Assigned"."Dynamic Attribute Code")
                        {
                        }
                        fieldelement(value; "Dynamic Attribute Assigned"."Dynamic Attribute Value Code")
                        {
                        }
                    }
                }
                textelement(freeTextAttributes)
                {
                    MaxOccurs = Once;
                    tableelement("Free Text Attribute Assigned"; "BET FN Free Text Attr Assgd")
                    {
                        LinkFields = "Item No." = FIELD("Source Code 1"), "Webshop Channel Code" = FIELD("Webshop Channel Code");
                        LinkTable = "Webshop Item Selection";
                        MinOccurs = Zero;
                        XmlName = 'freeTextAttribute';
                        SourceTableView = SORTING("Item No.", "Webshop Channel Code", "Free Text Attribute Code");
                        fieldelement(code; "Free Text Attribute Assigned"."Free Text Attribute Code")
                        {
                        }
                        tableelement(freetextlanguage; "BET FN WS Properties Assigned")
                        {
                            XmlName = 'language';
                            SourceTableView = SORTING("Source Type", "Source Code 1", "Source Code 2", "Source Code 3", "Destination Type", "Destination Code 1", "Destination Code 2", "Destination Code 3");
                            fieldattribute(language; FreeTextLanguage."Destination Code 1")
                            {
                            }
                            textelement(freetextvalue_g)
                            {
                                XmlName = 'value';
                            }

                            trigger OnAfterGetRecord()
                            var
                                WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
                            begin
                                FreeTextValue_G := WebshopTextMgt_LC.GetWebshopDescription(Database::"BET FN Free Text Attr Assgd",
                                                                                           "Webshop Item Selection"."Source Code 1",
                                                                                           "Webshop Item Selection"."Webshop Channel Code",
                                                                                           "Free Text Attribute Assigned"."Free Text Attribute Code",
                                                                                           FreeTextLanguage."Destination Code 1",
                                                                                           "Free Text Attribute Assigned".FieldNo("Free Text"));
                            end;

                            trigger OnPreXmlItem()
                            begin
                                FreeTextLanguage.SetRange("Source Type", Database::"BET FN WS Channel");
                                FreeTextLanguage.SetRange("Source Code 1", "Webshop Item Selection"."Webshop Channel Code");
                                FreeTextLanguage.SetRange("Destination Type", Database::Language);
                                FreeTextLanguage.SetFilter("Destination Code 1", '<>%1', '');
                            end;
                        }
                    }
                }
                textelement(crossSellingItems)
                {
                    MaxOccurs = Once;
                    tableelement("Cross Selling Item"; "BET FN Cross Selling Item")
                    {
                        LinkFields = "Item No." = FIELD("Item No."), "Webshop Channel Code" = FIELD("Webshop Channel Code");
                        LinkTable = "Webshop Item Selection";
                        XmlName = 'crossSellingItem';
                        SourceTableView = SORTING("Item No.", "Line No.") WHERE(Type = CONST(Item), "Cross Item No." = FILTER(<> ''));
                        fieldelement(crossItemNo; "Cross Selling Item"."Cross Item No.")
                        {
                        }
                    }
                }
                textelement(itemVariants)
                {
                    MaxOccurs = Once;
                    tableelement(webshopitemselectionvariant; "BET FN WS Item Selection")
                    {
                        LinkFields = "Webshop Channel Code" = FIELD("Webshop Channel Code"), "Source Code 1" = FIELD("Source Code 1");
                        LinkTable = "Webshop Item Selection";
                        XmlName = 'itemVariant';
                        SourceTableView = SORTING("Webshop Channel Code", "Source Type", "Source Code 1", "Source Code 2", "Source Code 3") WHERE("Source Type" = CONST(5401), "First Released Date" = FILTER(<> 0D));
                        textattribute(itemvariantcode_g)
                        {
                            XmlName = 'code';
                        }
                        textelement(sizeruncode_g)
                        {
                            XmlName = 'sizeRun';
                        }
                        textelement(released_g)
                        {
                            XmlName = 'released';
                        }
                        textelement(firstreleaseddate_g)
                        {
                            XmlName = 'firstReleasedDate';
                        }
                        textelement(crossSellingVariants)
                        {
                            MaxOccurs = Once;
                            tableelement("<cross selling variant>"; "BET FN Cross Selling Item")
                            {
                                LinkFields = "Item No." = FIELD("Item No."), "Webshop Channel Code" = FIELD("Webshop Channel Code"), "Variant Code" = FIELD("Variant Code");
                                LinkTable = WebshopItemSelectionVariant;
                                MinOccurs = Zero;
                                XmlName = 'crossSellingVariant';
                                SourceTableView = SORTING("Item No.", "Line No.") WHERE(Type = CONST("Item Variant"), "Cross Item No." = FILTER(<> ''), "Cross Variant Code" = FILTER(<> ''));
                                fieldelement(crossSellingItemNo; "<Cross Selling Variant>"."Cross Item No.")
                                {
                                }
                                fieldelement(crossSellingColourCode; "<Cross Selling Variant>"."Cross Colour Code")
                                {
                                }
                                fieldelement(crossSellingSizeRun; "<Cross Selling Variant>"."Cross Size Run")
                                {
                                }
                                fieldelement(crossSellingSize; "<Cross Selling Variant>"."Cross Size")
                                {
                                }
                                fieldelement(crossSellingVariantCode; "<Cross Selling Variant>"."Cross Variant Code")
                                {
                                }
                            }
                        }
                        tableelement("Sizes Assigned"; "BET FN Sizes Assigned")
                        {
                            LinkFields = "Size Run" = FIELD("Size Run"), Size = FIELD(Size);
                            LinkTable = WebshopItemSelectionVariant;
                            XmlName = 'size';
                            SourceTableView = SORTING("Size Run", Size);
                            fieldattribute(code; "Sizes Assigned".Size)
                            {
                            }
                            fieldattribute(statisticSize; "Sizes Assigned"."Statistic Size")
                            {
                            }
                            fieldelement(sequence; "Sizes Assigned".Sequence)
                            {
                            }
                            textelement(crossSellingSizes)
                            {
                                MaxOccurs = Once;
                                tableelement("<cross selling size>"; "BET FN Cross Selling Item")
                                {
                                    LinkFields = "Item No." = FIELD("Item No."), "Webshop Channel Code" = FIELD("Webshop Channel Code"), "Size Run" = FIELD("Size Run"), Size = FIELD(Size);
                                    LinkTable = WebshopItemSelectionVariant;
                                    MinOccurs = Zero;
                                    XmlName = 'crossSellingSize';
                                    SourceTableView = SORTING("Item No.", "Line No.") WHERE(Type = CONST(Size), "Cross Item No." = FILTER(<> ''), "Cross Size Run" = FILTER(<> ''), "Cross Size" = FILTER(<> ''));
                                    fieldelement(crossSellingItemNo; "<Cross Selling Size>"."Cross Item No.")
                                    {
                                    }
                                    fieldelement(crossSellingSizeRun; "<Cross Selling Size>"."Cross Size Run")
                                    {
                                    }
                                    fieldelement(crossSellingSize; "<Cross Selling Size>"."Cross Size")
                                    {
                                    }
                                }
                            }
                        }
                        tableelement("Colours Assigned"; "BET FN Colours Assigned")
                        {
                            LinkFields = "Item No." = FIELD("Item No."), "Colour Code" = FIELD(Colour);
                            LinkTable = WebshopItemSelectionVariant;
                            XmlName = 'colour';
                            SourceTableView = SORTING("Item No.", "Colour Code");
                            fieldattribute(code; "Colours Assigned"."Colour Code")
                            {
                            }
                            tableelement(colourlanguage; "BET FN WS Properties Assigned")
                            {
                                XmlName = 'language';
                                SourceTableView = SORTING("Source Type", "Source Code 1", "Source Code 2", "Source Code 3", "Destination Type", "Destination Code 1", "Destination Code 2", "Destination Code 3");
                                fieldattribute(language; ColourLanguage."Destination Code 1")
                                {
                                }
                                textelement(webshopcolourdescription_g)
                                {
                                    XmlName = 'description';
                                }

                                trigger OnAfterGetRecord()
                                var
                                    WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
                                begin
                                    WebshopColourDescription_G := WebshopTextMgt_LC.GetWebshopDescription(Database::"BET FN Colours Assigned",
                                                                                                          "Webshop Item Selection"."Source Code 1",
                                                                                                          "Colours Assigned"."Colour Code",
                                                                                                          '',
                                                                                                          ColourLanguage."Destination Code 1",
                                                                                                          "Colours Assigned".FieldNo("Colour Description"));
                                end;

                                trigger OnPreXmlItem()
                                begin
                                    ColourLanguage.SetRange("Source Type", Database::"BET FN WS Channel");
                                    ColourLanguage.SetRange("Source Code 1", "Webshop Item Selection"."Webshop Channel Code");
                                    ColourLanguage.SetRange("Destination Type", Database::Language);
                                    ColourLanguage.SetFilter("Destination Code 1", '<>%1', '');
                                end;
                            }
                            textelement(crossSellingColors)
                            {
                                MaxOccurs = Once;
                                tableelement("<cross selling color>"; "BET FN Cross Selling Item")
                                {
                                    LinkFields = "Item No." = FIELD("Item No."), "Webshop Channel Code" = FIELD("Webshop Channel Code"), "Colour Code" = FIELD(Colour);
                                    LinkTable = WebshopItemSelectionVariant;
                                    MinOccurs = Zero;
                                    XmlName = 'crossSellingColor';
                                    SourceTableView = SORTING("Item No.", "Line No.") WHERE(Type = CONST(Colour), "Cross Item No." = FILTER(<> ''), "Cross Colour Code" = FILTER(<> ''));
                                    fieldelement(crossSellingItemNo; "<Cross Selling Color>"."Cross Item No.")
                                    {
                                    }
                                    fieldelement(crossSellingColourCode; "<Cross Selling Color>"."Cross Colour Code")
                                    {
                                    }
                                }
                            }
                        }
                        tableelement(EAN; "BET FN EAN")
                        {
                            LinkFields = "Item No." = FIELD("Item No."), "Variant Code" = FIELD("Variant Code");
                            LinkTable = WebshopItemSelectionVariant;
                            XmlName = 'ean';
                            SourceTableView = SORTING("Item No.", "Variant Code", "Unit of Measure Code");
                            fieldattribute(code; EAN.Code)
                            {
                            }
                        }
                        textelement(attachmentsVariant)
                        {
                            MaxOccurs = Once;
                            tableelement(attachmentvariant; "BET FN Fashion Document")
                            {
                                LinkFields = "Source Field 1" = FIELD("Item No."), "Source Field 2" = FIELD(Colour);
                                LinkTable = WebshopItemSelectionVariant;
                                MinOccurs = Zero;
                                XmlName = 'attachmentVariant';
                                SourceTableView = SORTING("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4") WHERE("Source Table" = CONST(5079216));
                                fieldattribute(type; AttachmentVariant."Attachment Type")
                                {
                                }
                                fieldelement(path; AttachmentVariant."Storage Pointer")
                                {
                                }
                                fieldelement(file; AttachmentVariant."File Name")
                                {
                                }
                                fieldelement(masterImage; AttachmentVariant."Default Picture")
                                {
                                }

                                trigger OnAfterGetRecord()
                                var
                                    WebshopPropertiesAssigned_LT: Record "BET FN WS Properties Assigned";
                                begin
                                    if not WebshopPropertiesAssigned_LT.Get(Database::"BET FN WS Channel",
                                                                            "Webshop Item Selection"."Webshop Channel Code",
                                                                            '',
                                                                            '',
                                                                            Database::"BET FN Attachment Type",
                                                                            AttachmentVariant."Attachment Type",
                                                                            '',
                                                                            '')
                                    then
                                        currXMLport.Skip();
                                end;
                            }
                        }

                        trigger OnAfterGetRecord()
                        begin
                            ItemVariant_GT.Get(WebshopItemSelectionVariant."Source Code 1", WebshopItemSelectionVariant."Source Code 2");
                            ItemVariantCode_G := ItemVariant_GT.Code;
                            SizeRunCode_G := ItemVariant_GT."BET FN Size Run";
                            Released_G := Format(WebshopItemSelectionVariant.Released);
                            FirstReleasedDate_G := GetXMLDate(WebshopItemSelectionVariant."First Released Date");
                        end;
                    }
                }

                trigger OnAfterGetRecord()
                var
                    WebshopItemSelectionVariant_LT: Record "BET FN WS Item Selection";
                    WebshopItemSelectionItem_LT: Record "BET FN WS Item Selection";
                begin
                    DialogMgt_GC.UpdateDialog(0);
                    Item_GT.Get("Webshop Item Selection"."Source Code 1");
                    ItemNo_G := Item_GT."No.";
                    Brand_G := Item_GT."BET FN Brand";
                    Season_G := Item_GT."BET FN Season";
                    VendorNo_G := Item_GT."Vendor No.";
                    Item_GT.CalcFields("BET FN Vendor Name");
                    VendorName_G := Item_GT."BET FN Vendor Name";
                    ItemDescriptions_G := Item_GT.Description;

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
                        WebshopItemSelectionItem_LT."Sent to Webshop" := true;
                        WebshopItemSelectionItem_LT.Modify();
                    end;
                end;

                trigger OnPreXmlItem()
                var
                    ExportItemsTxt: Label 'Export Items';
                begin
                    WebshopEventJournal_GT.Filter := "Webshop Item Selection".GetFilters();
                    DialogMgt_GC.OpenDialog("Webshop Item Selection".Count(), ExportItemsTxt);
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
        DialogMgt_GC.CloseDialog();
        WebshopMgt_GC.FinishWebshopEventJournalEntry(WebshopEventJournal_GT, false, '');
    end;

    trigger OnPreXmlPort()
    begin
        Clear(WebshopEventJournal_GT);
        WebshopMgt_GC.CreateWebshopEventJournalEntry(WebshopEventJournal_GT, false, 6, Xmlport::"BET FN Item Export", WebshopChannel_G);
        WebshopSetup_GT.Get();
    end;

    var
        WebshopEventJournal_GT: Record "BET FN WS Event Journal";
        WebshopSetup_GT: Record "BET FN WS Setup";
        TempTableTranslationDescriptions_GTT: Record "BET FN Table Translation" temporary;
        Item_GT: Record Item;
        ItemVariant_GT: Record "Item Variant";
        DialogMgt_GC: Codeunit "BET FN Dialog Mgt";
        WebshopMgt_GC: Codeunit "BET FN WS Mgt";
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
            Currency_LT.Get(CurrencyCode_P); // muss existieren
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

