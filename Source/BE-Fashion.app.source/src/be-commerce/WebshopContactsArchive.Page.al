page 5407610 "Webshop Contacts Archive"
{
    // BE.Commerce

    Caption = 'Webshop Contacts Archive';
    CardPageID = "Webshop Contact Archive";
    PageType = List;
    SourceTable = "Webshop Contact Archive";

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
    }
}

