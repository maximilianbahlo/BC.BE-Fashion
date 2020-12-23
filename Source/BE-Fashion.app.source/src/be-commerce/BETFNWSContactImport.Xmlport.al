/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
xmlport 5407557 "BET FN WS Contact Import"
{
    // Fashion [be-commerce]

    Caption = 'Webshop Contact Import';
    Encoding = UTF8;
    FormatEvaluate = Xml;
    UseDefaultNamespace = true;

    schema
    {
        textelement(webshopContacts)
        {
            MaxOccurs = Once;
            tableelement("Webshop Contact"; "BET FN WS Contact")
            {
                RequestFilterFields = "No.", "Webshop Channel Code";
                XmlName = 'webshopContact';
                SourceTableView = SORTING("No.");
                fieldelement(webshopChannel; "Webshop Contact".webshopChannel)
                {
                }
                fieldelement(contactNo; "Webshop Contact".contactNo)
                {
                }
                fieldelement(contactName; "Webshop Contact".contactname)
                {
                }
                fieldelement(contactName2; "Webshop Contact".contactName2)
                {
                }
                fieldelement(contactAddress; "Webshop Contact".contactAddress)
                {
                }
                fieldelement(contactHouseNo; "Webshop Contact".contactHouseNo)
                {
                }
                fieldelement(contactAddress2; "Webshop Contact".contactAddress2)
                {
                }
                fieldelement(contactCity; "Webshop Contact".contactCity)
                {
                }
                fieldelement(currencyCode; "Webshop Contact".currencyCode)
                {
                }
                fieldelement(languageCode; "Webshop Contact".languageCode)
                {
                }
                fieldelement(phoneNo; "Webshop Contact".phoneNo)
                {
                }
                fieldelement(contactCountry; "Webshop Contact".iso_contactCountry)
                {
                }
                fieldelement(postCode; "Webshop Contact".postCode)
                {
                }
                fieldelement(contactCounty; "Webshop Contact".contactCounty)
                {
                }
                fieldelement(contactEmail; "Webshop Contact".contactEmail)
                {
                }
                fieldelement(firstName; "Webshop Contact".firstName)
                {
                }
                fieldelement(contactSurname; "Webshop Contact".contactSurname)
                {
                }
                fieldelement(contactSalutation; "Webshop Contact".contactSalutation)
                {
                }
                fieldelement(companyName; "Webshop Contact".companyName)
                {
                }
                textelement(webshopContactShipToAddresses)
                {
                    MaxOccurs = Once;
                    MinOccurs = Zero;
                    tableelement("Webshop Contact Line"; "BET FN WS Contact Line")
                    {
                        LinkFields = "Document No." = FIELD("No.");
                        LinkTable = "Webshop Contact";
                        MinOccurs = Zero;
                        XmlName = 'webshopContactShipToAddress';
                        fieldelement(importType; "Webshop Contact Line".importtype)
                        {
                        }
                        fieldelement(shipToCode; "Webshop Contact Line".shiptoCode)
                        {
                        }
                        fieldelement(shipToName; "Webshop Contact Line".contactname)
                        {
                        }
                        fieldelement(shipToName2; "Webshop Contact Line".contactName2)
                        {
                        }
                        fieldelement(shipToAddress; "Webshop Contact Line".contactAddress)
                        {
                        }
                        fieldelement(shipToHouseNo; "Webshop Contact Line".contactHouseNo)
                        {
                        }
                        fieldelement(shipToAddress2; "Webshop Contact Line".contactAddress2)
                        {
                        }
                        fieldelement(shipToCity; "Webshop Contact Line".contactCity)
                        {
                        }
                        fieldelement(shipToPhoneNo; "Webshop Contact Line".phoneNo)
                        {
                        }
                        fieldelement(shipToCountry; "Webshop Contact Line".iso_contactCountry)
                        {
                        }
                        fieldelement(shipToPostCode; "Webshop Contact Line".postCode)
                        {
                        }
                        fieldelement(shipToCounty; "Webshop Contact Line".contactCounty)
                        {
                        }
                        fieldelement(shipToEmail; "Webshop Contact Line".contactEmail)
                        {
                        }

                        trigger OnBeforeInsertRecord()
                        begin
                            LineNo_G += 10000;
                            "Webshop Contact Line"."Document No." := "Webshop Contact"."No.";
                            "Webshop Contact Line"."Line No." := LineNo_G;
                            "Webshop Contact Line".contactNo := "Webshop Contact".contactNo;
                            "Webshop Contact Line"."Contact No." := "Webshop Contact"."Contact No.";
                        end;
                    }
                }

                trigger OnAfterInsertRecord()
                begin
                    // Import erfolgreich
                    "Webshop Contact"."Has Error" := false;
                    "Webshop Contact"."Import Date" := WorkDate();
                    "Webshop Contact"."Import Time" := Time();
                    "Webshop Contact"."Contact Created" := false;
                    "Webshop Contact"."Contact Modified" := false;
                    "Webshop Contact".Modify();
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
    end;

    trigger OnPreXmlPort()
    begin
        Clear(WebshopEventJournal_GT);
        WebshopMgt_GC.CreateWebshopEventJournalEntry(WebshopEventJournal_GT, true, 6, Xmlport::"BET FN WS Contact Import", WebshopChannel_G);
    end;

    var
        WebshopEventJournal_GT: Record "BET FN WS Event Journal";
        WebshopMgt_GC: Codeunit "BET FN WS Mgt";
        WebshopChannel_G: Code[10];
        LineNo_G: Integer;

    [Scope('OnPrem')]
    procedure SetWebshopChannel(WebshopChannel_P: Code[10])
    begin
        WebshopChannel_G := WebshopChannel_P;
    end;
}

