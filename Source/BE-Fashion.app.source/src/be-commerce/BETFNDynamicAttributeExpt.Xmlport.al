/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
xmlport 5407545 "BET FN Dynamic Attribute Expt"
{
    // Fashion [be-commerce]

    Caption = 'Dynamic Attribute Export';
    Direction = Export;
    Encoding = UTF8;
    FormatEvaluate = Xml;
    UseDefaultNamespace = true;

    schema
    {
        textelement(dynamicAttributes)
        {
            MaxOccurs = Once;
            tableelement("Dynamic Attribute"; "BET FN Dynamic Attribute")
            {
                MinOccurs = Zero;
                RequestFilterFields = Code;
                XmlName = 'dynamicAttribute';
                SourceTableView = SORTING(Code);
                fieldattribute(code; "Dynamic Attribute".Code)
                {
                }
                fieldelement(filter; "Dynamic Attribute".Filter)
                {
                }
                fieldelement(show; "Dynamic Attribute".Show)
                {
                }
                textelement(attributeDescriptions)
                {
                    MaxOccurs = Once;
                    tableelement(languageattribute; "BET FN WS Properties Assigned")
                    {
                        XmlName = 'attributeDescription';
                        SourceTableView = SORTING("Source Type", "Source Code 1", "Source Code 2", "Source Code 3", "Destination Type", "Destination Code 1", "Destination Code 2", "Destination Code 3");
                        fieldattribute(language; LanguageAttribute."Destination Code 1")
                        {
                        }
                        textelement(descriptiondynatt_g)
                        {
                            XmlName = 'text';
                        }

                        trigger OnAfterGetRecord()
                        var
                            WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
                        begin
                            Clear(DescriptionDynAtt_G);
                            DescriptionDynAtt_G := WebshopTextMgt_LC.GetWebshopDescription(Database::"BET FN Dynamic Attribute",
                                                                                           "Dynamic Attribute".Code,
                                                                                           '',
                                                                                           '',
                                                                                           LanguageAttribute."Destination Code 1",
                                                                                           "Dynamic Attribute".FieldNo(Description));
                        end;

                        trigger OnPreXmlItem()
                        begin
                            LanguageAttribute.SetRange("Source Type", Database::"BET FN WS Channel");
                            LanguageAttribute.SetRange("Source Code 1", WebshopChannel_G);
                            LanguageAttribute.SetRange("Destination Type", Database::Language);
                            LanguageAttribute.SetFilter("Destination Code 1", '<>%1', '');
                        end;
                    }
                }
                textelement(dynamicAttributeValues)
                {
                    tableelement("Dynamic Attribute Value"; "BET FN Dynamic Attribute Value")
                    {
                        LinkFields = "Dynamic Attribute Code" = FIELD(Code);
                        LinkTable = "Dynamic Attribute";
                        MinOccurs = Zero;
                        XmlName = 'dynamicAttributeValues';
                        SourceTableView = SORTING("Dynamic Attribute Code", Code);
                        fieldattribute(code; "Dynamic Attribute Value".Code)
                        {
                        }
                        textelement(AttributeValueDescriptions)
                        {
                            tableelement(languageattributevalue; "BET FN WS Properties Assigned")
                            {
                                XmlName = 'AttributeValueDescription';
                                SourceTableView = SORTING("Source Type", "Source Code 1", "Source Code 2", "Source Code 3", "Destination Type", "Destination Code 1", "Destination Code 2", "Destination Code 3");
                                fieldattribute(language; LanguageAttributeValue."Destination Code 1")
                                {
                                }
                                textelement(descriptiondynattval_g)
                                {
                                    XmlName = 'text';
                                }

                                trigger OnAfterGetRecord()
                                var
                                    WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
                                begin
                                    Clear(DescriptionDynAttVal_G);
                                    DescriptionDynAttVal_G := WebshopTextMgt_LC.GetWebshopDescription(Database::"BET FN Dynamic Attribute Value",
                                                                                                      "Dynamic Attribute Value"."Dynamic Attribute Code",
                                                                                                      "Dynamic Attribute Value".Code,
                                                                                                      '',
                                                                                                      LanguageAttributeValue."Destination Code 1",
                                                                                                      "Dynamic Attribute Value".FieldNo(Description));
                                end;

                                trigger OnPreXmlItem()
                                begin
                                    LanguageAttributeValue.SetRange("Source Type", Database::"BET FN WS Channel");
                                    LanguageAttributeValue.SetRange("Source Code 1", WebshopChannel_G);
                                    LanguageAttributeValue.SetRange("Destination Type", Database::Language);
                                    LanguageAttributeValue.SetFilter("Destination Code 1", '<>%1', '');
                                end;
                            }
                        }
                    }
                }

                trigger OnAfterGetRecord()
                begin
                    DialogMgt_GC.UpdateDialog(0);
                end;

                trigger OnPreXmlItem()
                var
                    ExportInventoriesTxt: Label 'Export Inventories';
                begin
                    WebshopEventJournal_GT.Filter := "Dynamic Attribute".GetFilters();
                    DialogMgt_GC.OpenDialog("Dynamic Attribute".Count(), ExportInventoriesTxt);
                end;
            }
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Webshop Channel"; WebshopChannel_G)
                {
                    ApplicationArea = All;
                    Caption = 'Webshop Channel';
                    TableRelation = "BET FN WS Channel".Code;
                    ToolTip = 'Specifies the Webshop Channel.';
                }
            }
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
    var
        WebshopChannelNecessaryErr: Label 'Webshop Channel is necessary.';
    begin
        if WebshopChannel_G = '' then
            Error(WebshopChannelNecessaryErr);
        Clear(WebshopEventJournal_GT);
        WebshopMgt_GC.CreateWebshopEventJournalEntry(WebshopEventJournal_GT, false, 6, Xmlport::"BET FN Dynamic Attribute Expt", WebshopChannel_G);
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

