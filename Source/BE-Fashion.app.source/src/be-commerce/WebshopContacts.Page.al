page 5407595 "Webshop Contacts"
{
    // BE.Commerce

    Caption = 'Webshop Contacts';
    CardPageID = "Webshop Contact";
    PageType = List;
    SourceTable = "Webshop Contact";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                }
                field(webshopChannel; webshopChannel)
                {
                }
                field("Import Date"; "Import Date")
                {
                }
                field("Import Time"; "Import Time")
                {
                }
                field("No. Series"; "No. Series")
                {
                    Visible = false;
                }
                field("Has Error"; "Has Error")
                {
                }
                field("Error Text"; "Error Text")
                {
                }
                field(Skip; Skip)
                {
                }
                field("Contact Created"; "Contact Created")
                {
                }
                field("Contact Modified"; "Contact Modified")
                {
                }
                field("Contact Processing Date"; "Contact Processing Date")
                {
                }
                field("Contact Processing Time"; "Contact Processing Time")
                {
                }
                field("File Name"; "File Name")
                {
                    Visible = false;
                }
                field("Event No."; "Event No.")
                {
                }
                field(Warning; Warning)
                {
                    Visible = false;
                }
                field("Contact No."; "Contact No.")
                {
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("Language Code"; "Language Code")
                {
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                }
                field("Post Code"; "Post Code")
                {
                }
                field(contactNo; contactNo)
                {
                }
                field(contactname; contactname)
                {
                }
                field(contactName2; contactName2)
                {
                }
                field(contactAddress; contactAddress)
                {
                }
                field(contactHouseNo; contactHouseNo)
                {
                }
                field(contactAddress2; contactAddress2)
                {
                }
                field(contactCity; contactCity)
                {
                }
                field(currencyCode; currencyCode)
                {
                }
                field(languageCode; languageCode)
                {
                }
                field(phoneNo; phoneNo)
                {
                }
                field(iso_contactCountry; iso_contactCountry)
                {
                }
                field(postCode; postCode)
                {
                }
                field(contactCounty; contactCounty)
                {
                }
                field(contactEmail; contactEmail)
                {
                }
                field(firstName; firstName)
                {
                }
                field(contactSurname; contactSurname)
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("Kontakt öffnen")
            {
                Caption = 'Kontakt öffnen';
                Image = ContactPerson;
                RunObject = Page "Contact Card";
                RunPageLink = "No." = FIELD("Contact No.");
            }
        }
        area(processing)
        {
            action("Create/Update")
            {
                Caption = 'Create/Update';
                Image = CreateDocument;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    WebshopContactImportMgt_LC: Codeunit "Webshop Contact Import Mgt.";
                begin
                    WebshopContactImportMgt_LC.ImportContact(Rec);
                end;
            }
            action("Export XML")
            {
                Caption = 'Export XML';
                Image = XMLFile;

                trigger OnAction()
                var
                    WebshopContactImport_LX: XMLport "Webshop Contact Import";
                begin
                    Clear(WebshopContactImport_LX);
                    WebshopContactImport_LX.SetTableView(Rec);
                    WebshopContactImport_LX.Run();
                end;
            }
            action("Archive Webhop Contact")
            {
                Caption = 'Archive Webhop Contact';
                Image = Archive;

                trigger OnAction()
                var
                    WebshopContactImportMgt_LC: Codeunit "Webshop Contact Import Mgt.";
                begin
                    Clear(WebshopContactImportMgt_LC);
                    WebshopContactImportMgt_LC.ManuallyArchiveWebshopDocument(Rec);
                end;
            }
        }
    }
}

