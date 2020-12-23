/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
xmlport 5407542 "BET FN Item List Export"
{
    // [be-commerce]
    // 
    // TODO und Sorting auf dieser Tabelle einstellen (SourceTableView)

    Caption = 'Item List Export';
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
                SourceTableView = SORTING("Webshop Channel Code", "Source Type", "Source Code 1", "Source Code 2", "Source Code 3") WHERE("Source Type" = CONST(27));
                fieldattribute(no; "Webshop Item Selection"."Item No.")
                {
                }

                trigger OnAfterGetRecord()
                var
                    WebshopItemSelectionVariant_LT: Record "BET FN WS Item Selection";
                begin
                    DialogMgt_GC.UpdateDialog(0);
                    WebshopItemSelectionVariant_LT.Reset();
                    WebshopItemSelectionVariant_LT.SetRange("Webshop Channel Code", "Webshop Item Selection"."Webshop Channel Code");
                    WebshopItemSelectionVariant_LT.SetRange("Source Type", Database::"Item Variant");
                    WebshopItemSelectionVariant_LT.SetRange("Source Code 1", "Webshop Item Selection"."Source Code 1");
                    WebshopItemSelectionVariant_LT.SetFilter("First Released Date", '<>%1', 0D);
                    if WebshopItemSelectionVariant_LT.IsEmpty() then
                        currXMLport.Skip();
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
        WebshopMgt_GC.FinishWebshopEventJournalEntry(WebshopEventJournal_GT, false, '');
        DialogMgt_GC.CloseDialog();
    end;

    trigger OnPreXmlPort()
    begin
        Clear(WebshopEventJournal_GT);
        WebshopMgt_GC.CreateWebshopEventJournalEntry(WebshopEventJournal_GT, false, 6, Xmlport::"BET FN Item List Export", WebshopChannel_G);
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

