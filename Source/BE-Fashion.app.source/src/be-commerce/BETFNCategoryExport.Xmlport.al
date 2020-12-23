/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
xmlport 5407544 "BET FN Category Export"
{
    // Fashion [be-commerce]

    Caption = 'Category Export';
    Direction = Export;
    Encoding = UTF8;
    FormatEvaluate = Xml;
    UseDefaultNamespace = true;

    schema
    {
        textelement(categories)
        {
            MaxOccurs = Once;
            tableelement("Webshop Category"; "BET FN WS Category")
            {
                MinOccurs = Zero;
                RequestFilterFields = "Webshop Channel Code", Code;
                XmlName = 'category';
                SourceTableView = SORTING("Webshop Channel Code", Code);
                fieldattribute(channel; "Webshop Category"."Webshop Channel Code")
                {
                }
                fieldattribute(code; "Webshop Category".Code)
                {
                }
                fieldelement(parent; "Webshop Category"."Parent Category Code")
                {
                }
                fieldelement(active; "Webshop Category".Active)
                {
                }
                fieldelement(hidden; "Webshop Category".Hidden)
                {
                }
                fieldelement(metaTitle; "Webshop Category"."Meta Title")
                {
                }
                fieldelement(metaDescription; "Webshop Category"."Meta Description")
                {
                }
                fieldelement(metaTags; "Webshop Category"."Meta Tags")
                {
                }
                textelement(descriptions)
                {
                    MaxOccurs = Once;
                    MinOccurs = Zero;
                    tableelement("Webshop Properties Assigned"; "BET FN WS Properties Assigned")
                    {
                        MinOccurs = Zero;
                        XmlName = 'description';
                        SourceTableView = SORTING("Source Type", "Source Code 1", "Source Code 2", "Source Code 3", "Destination Type", "Destination Code 1", "Destination Code 2", "Destination Code 3");
                        fieldattribute(language; "Webshop Properties Assigned"."Destination Code 1")
                        {
                        }
                        textelement(langtext_g)
                        {
                            MaxOccurs = Once;
                            XmlName = 'text';
                        }

                        trigger OnAfterGetRecord()
                        var
                            WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
                        begin
                            Clear(LangText_G);
                            LangText_G := WebshopTextMgt_LC.GetWebshopDescription(Database::"BET FN WS Category",
                                                                                  "Webshop Category"."Webshop Channel Code",
                                                                                  "Webshop Category".Code,
                                                                                  '',
                                                                                  "Webshop Properties Assigned"."Destination Code 1",
                                                                                  "Webshop Category".FieldNo(Description));
                        end;

                        trigger OnPreXmlItem()
                        begin
                            "Webshop Properties Assigned".SetRange("Source Type", Database::"BET FN WS Channel");
                            "Webshop Properties Assigned".SetRange("Source Code 1", "Webshop Category"."Webshop Channel Code");
                            "Webshop Properties Assigned".SetRange("Destination Type", Database::Language);
                            "Webshop Properties Assigned".SetFilter("Destination Code 1", '<>%1', '');
                        end;
                    }
                }

                trigger OnAfterGetRecord()
                begin
                    DialogMgt_GC.UpdateDialog(0);
                end;

                trigger OnPreXmlItem()
                var
                    ExportCategoriesTxt: Label 'Export Kategorien';
                begin
                    WebshopEventJournal_GT.Filter := "Webshop Category".GetFilters();
                    DialogMgt_GC.OpenDialog("Webshop Category".Count(), ExportCategoriesTxt);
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
        WebshopMgt_GC.FinishWebshopEventJournalEntry(WebshopEventJournal_GT, false, '');
        DialogMgt_GC.CloseDialog();
    end;

    trigger OnPreXmlPort()
    begin
        Clear(WebshopEventJournal_GT);
        WebshopMgt_GC.CreateWebshopEventJournalEntry(WebshopEventJournal_GT, false, 6, Xmlport::"BET FN Category Export", WebshopChannel_G);
    end;

    var
        WebshopEventJournal_GT: Record "BET FN WS Event Journal";
        DialogMgt_GC: Codeunit "BET FN Dialog Mgt";
        WebshopMgt_GC: Codeunit "BET FN WS Mgt";
        WebshopChannel_G: Code[10];

    [Scope('OnPrem')]
    procedure SetWebshopChannel(WebshopChannel_P: Code[10])
    begin
        WebshopChannel_G := WebshopChannel_P;
    end;
}

