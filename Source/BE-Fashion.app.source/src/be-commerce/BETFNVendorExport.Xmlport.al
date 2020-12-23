/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
xmlport 5407548 "BET FN Vendor Export"
{
    // Fashion [be-commerce]

    Caption = 'Export Vendor';
    Direction = Export;
    Encoding = UTF8;
    FormatEvaluate = Xml;
    UseDefaultNamespace = true;

    schema
    {
        textelement(vendors)
        {
            MaxOccurs = Once;
            tableelement(Vendor; Vendor)
            {
                RequestFilterFields = "No.";
                XmlName = 'vendor';
                SourceTableView = SORTING("No.");
                fieldelement(name; Vendor.Name)
                {
                }
                fieldelement(name2; Vendor."Name 2")
                {
                }
                fieldelement(address; Vendor.Address)
                {
                }
                fieldelement(address2; Vendor."Address 2")
                {
                }
                fieldelement(postCode; Vendor."Post Code")
                {
                }
                fieldelement(city; Vendor.City)
                {
                }
                fieldelement(countryRegionCode; Vendor."Country/Region Code")
                {
                }
                fieldelement(phoneNo; Vendor."Phone No.")
                {
                }
                fieldelement(eMail; Vendor."E-Mail")
                {
                }
                fieldelement(currencyCode; Vendor."Currency Code")
                {
                }
                fieldelement(languageCode; Vendor."Language Code")
                {
                }
                fieldelement(paymentTermsCode; Vendor."Payment Terms Code")
                {
                }
                fieldelement(shipmentMethodCode; Vendor."Shipment Method Code")
                {
                }
                fieldelement(blocked; Vendor.Blocked)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    DialogMgt_GC.UpdateDialog(0);
                end;

                trigger OnPreXmlItem()
                var
                    ExportVendorsTxt: Label 'Export Vendors:';
                begin
                    WebshopEventJournal_GT.Filter := Vendor.GetFilters();
                    DialogMgt_GC.OpenDialog(Vendor.Count(), ExportVendorsTxt);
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
        WebshopMgt_GC.CreateWebshopEventJournalEntry(WebshopEventJournal_GT, false, 6, Xmlport::"BET FN Vendor Export", WebshopChannel_G);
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

