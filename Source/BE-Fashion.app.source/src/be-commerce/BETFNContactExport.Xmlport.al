/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
xmlport 5407551 "BET FN Contact Export"
{
    // Fashion [be-commerce]

    Caption = 'Contact Export';
    Direction = Export;
    Encoding = UTF8;
    FormatEvaluate = Xml;
    UseDefaultNamespace = true;

    schema
    {
        textelement(contacts)
        {
            MaxOccurs = Once;
            tableelement(Contact; Contact)
            {
                MinOccurs = Zero;
                XmlName = 'contact';
                fieldelement(no; Contact."No.")
                {
                }
                fieldelement(name; Contact.Name)
                {
                }
                fieldelement(name2; Contact."Name 2")
                {
                }
                fieldelement(address; Contact.Address)
                {
                }
                fieldelement(address2; Contact."Address 2")
                {
                }
                fieldelement(postCode; Contact."Post Code")
                {
                }
                fieldelement(city; Contact.City)
                {
                }
                fieldelement(county; Contact.County)
                {
                }
                fieldelement(country; Contact."Country/Region Code")
                {
                }
                fieldelement(phoneNo; Contact."Phone No.")
                {
                }
                fieldelement(email; Contact."E-Mail")
                {
                }
                fieldelement(firstName; Contact."First Name")
                {
                }
                fieldelement(surname; Contact.Surname)
                {
                }
                fieldelement(salutationCode; Contact."Salutation Code")
                {
                }
                fieldelement(companyName; Contact."Company Name")
                {
                }
                tableelement("Ship-to Address"; "Ship-to Address")
                {
                    MinOccurs = Zero;
                    XmlName = 'ShiptoAddress';
                    fieldelement(shipToCode; "Ship-to Address".Code)
                    {
                    }
                    fieldelement(shipToName; "Ship-to Address".Name)
                    {
                    }
                    fieldelement(shipToName2; "Ship-to Address"."Name 2")
                    {
                    }
                    fieldelement(shipToAddress; "Ship-to Address".Address)
                    {
                    }
                    fieldelement(shipToAddress2; "Ship-to Address"."Address 2")
                    {
                    }
                    fieldelement(shipToCity; "Ship-to Address".City)
                    {
                    }
                    fieldelement(shipToPhone; "Ship-to Address"."Phone No.")
                    {
                    }
                    fieldelement(shipToTelex; "Ship-to Address"."Telex No.")
                    {
                    }
                    fieldelement(shipToCountryRegion; "Ship-to Address"."Country/Region Code")
                    {
                    }
                    fieldelement(shipToPostCode; "Ship-to Address"."Post Code")
                    {
                    }
                    fieldelement(shipToCounty; "Ship-to Address".County)
                    {
                    }
                    fieldelement(shipToEmail; "Ship-to Address"."E-Mail")
                    {
                    }
                    fieldelement(shipToHomepage; "Ship-to Address"."Home Page")
                    {
                    }

                    trigger OnPreXmlItem()
                    begin
                        if Customer_GT."No." = '' then
                            currXMLport.Break(); //STATT Skip

                        "Ship-to Address".SetRange("Customer No.", Customer_GT."No.");
                    end;
                }

                trigger OnAfterGetRecord()
                var
                    // Contact_LT: Record Contact;
                    ContactBusinessRelation_LT: Record "Contact Business Relation";
                begin
                    DialogMgt_GC.UpdateDialog(0);
                    // todo
                    /*
                    Contact_LT.Get(Contact."No.");
                    Contact_LT."Sent to Webshop" := TRUE;
                    Contact_LT.Modify();
                    */

                    ContactBusinessRelation_LT.Reset();
                    ContactBusinessRelation_LT.SetCurrentKey("Link to Table", "No.");
                    ContactBusinessRelation_LT.SetRange("Link to Table", ContactBusinessRelation_LT."Link to Table"::Customer);
                    ContactBusinessRelation_LT.SetRange("Contact No.", Contact."No.");
                    //Prüfen ob Unternehmen ein Debitor hat!
                    if ContactBusinessRelation_LT.IsEmpty() then begin
                        ContactBusinessRelation_LT.SetRange("Contact No.", Contact."Company No.");
                    end;
                    if ContactBusinessRelation_LT.FindFirst() then begin
                        Customer_GT.Get(ContactBusinessRelation_LT."No.");
                    end;

                end;

                trigger OnPreXmlItem()
                var
                    ExportContactsTxt: Label 'Export Contacts:';
                begin
                    WebshopEventJournal_GT.Filter := Contact.GetFilters();
                    DialogMgt_GC.OpenDialog(Contact.Count(), ExportContactsTxt);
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
        WebshopMgt_GC.CreateWebshopEventJournalEntry(WebshopEventJournal_GT, false, 6, Xmlport::"BET FN Contact Export", WebshopChannel_G);
    end;

    var
        WebshopEventJournal_GT: Record "BET FN WS Event Journal";
        Customer_GT: Record Customer;
        DialogMgt_GC: Codeunit "BET FN Dialog Mgt";
        WebshopMgt_GC: Codeunit "BET FN WS Mgt";
        WebshopChannel_G: Code[10];

    [Scope('OnPrem')]
    procedure SetWebshopChannel(WebshopChannel_P: Code[10])
    begin
        WebshopChannel_G := WebshopChannel_P;
    end;
}

