/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
xmlport 5407552 "BET FN Order History Export"
{
    // Fashion [be-commerce]

    Caption = 'Order History Export';
    Direction = Export;
    Encoding = UTF8;
    FormatEvaluate = Xml;
    UseDefaultNamespace = true;

    schema
    {
        textelement(orderHistories)
        {
            MaxOccurs = Once;
            tableelement("Webshop Order History Header"; "BET FN WS Order History Header")
            {
                MinOccurs = Zero;
                RequestFilterFields = "Webshop Order No.", "Sales Order No.";
                XmlName = 'orderHistory';
                SourceTableView = SORTING("Entry No.");
                fieldattribute(webshopOrderNo; "Webshop Order History Header"."Webshop Order No.")
                {
                }
                fieldelement(channel; "Webshop Order History Header"."Webshop Channel Code")
                {
                }
                fieldelement(salesOrderNo; "Webshop Order History Header"."Sales Order No.")
                {
                }
                fieldelement(dateTime; "Webshop Order History Header"."Created at")
                {
                    MaxOccurs = Once;
                }
                textelement(type_g)
                {
                    XmlName = 'type';
                }
                fieldelement(postingDocumentNo; "Webshop Order History Header"."Posted Document No.")
                {
                }
                fieldelement(trackingNo; "Webshop Order History Header"."Tracking No.")
                {
                }
                fieldelement(packageNo; "Webshop Order History Header"."Package No.")
                {
                }
                tableelement("Webshop Order History Line"; "BET FN WS Order History Line")
                {
                    LinkFields = "Entry No." = FIELD("Entry No.");
                    LinkTable = "Webshop Order History Header";
                    MinOccurs = Zero;
                    XmlName = 'orderHistoryLines';
                    SourceTableView = SORTING("Entry No.", "Line No.");
                    fieldattribute(orderNo; "Webshop Order History Line"."Sales Order No.")
                    {
                    }
                    fieldelement(orderLineNo; "Webshop Order History Line"."Sales Order Line No.")
                    {
                    }
                    fieldelement(belongsTo; "Webshop Order History Line"."Return Receipt No.")
                    {
                    }
                    fieldelement(belongsToLineNo; "Webshop Order History Line"."Return Receipt Line No.")
                    {
                    }
                    fieldelement(itemNo; "Webshop Order History Line"."Item No.")
                    {
                    }
                    fieldelement(variantCode; "Webshop Order History Line"."Item Variant")
                    {
                    }
                    fieldelement(sizeRun; "Webshop Order History Line"."Size Run")
                    {
                    }
                    fieldelement(size; "Webshop Order History Line".Size)
                    {
                    }
                    fieldelement(colour; "Webshop Order History Line".Colour)
                    {
                    }
                    fieldelement(quantity; "Webshop Order History Line".Quantity)
                    {
                    }
                    fieldelement(lineAmount; "Webshop Order History Line"."Line Amount")
                    {
                    }
                    fieldelement(postedDocumentNo; "Webshop Order History Line"."Posted Document No.")
                    {
                    }
                    fieldelement(postedDocumentLineNo; "Webshop Order History Line"."Posted Document Line No.")
                    {
                    }
                    fieldelement(cancelReason; "Webshop Order History Line"."Cancel Reason")
                    {
                    }
                }

                trigger OnAfterGetRecord()
                begin
                    DialogMgt_GC.UpdateDialog(0);
                    Type_G := Format("Webshop Order History Header".Type);
                end;

                trigger OnPreXmlItem()
                var
                    ExportInventoriesTxt: Label 'Export Inventories';
                begin
                    WebshopEventJournal_GT.Filter := "Webshop Order History Header".GetFilters();
                    DialogMgt_GC.OpenDialog("Webshop Order History Header".Count(), ExportInventoriesTxt);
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
        WebshopMgt_GC.CreateWebshopEventJournalEntry(WebshopEventJournal_GT, false, 6, Xmlport::"BET FN Order History Export", WebshopChannel_G);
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
}

