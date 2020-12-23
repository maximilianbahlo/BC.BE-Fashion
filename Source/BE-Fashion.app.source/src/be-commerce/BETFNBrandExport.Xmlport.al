/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
xmlport 5407549 "BET FN Brand Export"
{
    // Fashion [be-commerce]

    Caption = 'Brand Export';
    Direction = Export;
    Encoding = UTF8;
    FormatEvaluate = Xml;
    UseDefaultNamespace = true;

    schema
    {
        textelement(brands)
        {
            MaxOccurs = Once;
            tableelement(Brand; "BET FN Brand")
            {
                MinOccurs = Zero;
                XmlName = 'brand';
                fieldattribute(code; Brand.Code)
                {
                }
                fieldelement(name; Brand.Description)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    DialogMgt_GC.UpdateDialog(0);
                end;

                trigger OnPreXmlItem()
                var
                    ExportCategoriesTxt: Label 'Export Kategorien';
                begin
                    WebshopEventJournal_GT.Filter := Brand.GetFilters();
                    DialogMgt_GC.OpenDialog(Brand.Count(), ExportCategoriesTxt);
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
        WebshopMgt_GC.CreateWebshopEventJournalEntry(WebshopEventJournal_GT, false, 6, Xmlport::"BET FN Brand Export", WebshopChannel_G);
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

