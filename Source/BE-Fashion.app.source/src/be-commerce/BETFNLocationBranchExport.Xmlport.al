/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
xmlport 5407553 "BET FN Location Branch Export"
{
    // Fashion [be-commerce]

    Caption = 'Location Branch Export';
    UseDefaultNamespace = true;

    schema
    {
        textelement(locations)
        {
            MaxOccurs = Once;
            tableelement(Location; Location)
            {
                MinOccurs = Zero;
                XmlName = 'location';
                fieldattribute(code; Location.Code)
                {
                }
                fieldelement(name; Location.Name)
                {
                }
                fieldelement(name2; Location."Name 2")
                {
                }
                fieldelement(address; Location.Address)
                {
                }
                fieldelement(address2; Location."Address 2")
                {
                }
                fieldelement(postCode; Location."Post Code")
                {
                }
                fieldelement(city; Location.City)
                {
                }
                fieldelement(county; Location.County)
                {
                }
                fieldelement(countryRegion; Location."Country/Region Code")
                {
                }
                fieldelement(phoneNo; Location."Phone No.")
                {
                }
                fieldelement(phoneNo2; Location."Phone No. 2")
                {
                }
                fieldelement(telexNo; Location."Telex No.")
                {
                }
                fieldelement(faxNo; Location."Fax No.")
                {
                }
                fieldelement(eMail; Location."E-Mail")
                {
                }
                fieldelement(homePage; Location."Home Page")
                {
                }
                fieldelement(mainWarehouse; Location."BET FN Main Warehouse")
                {
                }
                fieldelement(shop; Location."BET FN Shop")
                {
                }
                fieldelement(active; Location."BET FN Active")
                {
                }

                trigger OnPreXmlItem()
                begin
                    WebshopEventJournal_GT.Filter := Location.GetFilters();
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
        WebshopMgt_GC.CreateWebshopEventJournalEntry(WebshopEventJournal_GT, false, 6, Xmlport::"BET FN Location Branch Export", WebshopChannel_G);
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

