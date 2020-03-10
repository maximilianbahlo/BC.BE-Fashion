page 5407611 "Webshop Contact Archive"
{
    Caption = 'Webshop Contact Archive';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "Webshop Contact Archive";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Has Error"; "Has Error")
                {
                }
                field("Error Text"; "Error Text")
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
                field("Import Date"; "Import Date")
                {
                }
                field("File Name"; "File Name")
                {
                }
                field("Contact Processing Time"; "Contact Processing Time")
                {
                }
                field("Import Time"; "Import Time")
                {
                }
                field("Event No."; "Event No.")
                {
                }
                field(Warning; Warning)
                {
                }
                field(Skip; Skip)
                {
                }
                field("Error Notification sent"; "Error Notification sent")
                {
                }
            }
            group("Original Daten")
            {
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
                field(contactSalutation; contactSalutation)
                {
                }
                field(contactHouseNo; contactHouseNo)
                {
                }
                field(newsletter; newsletter)
                {
                }
                field(companyName; companyName)
                {
                }
                field(webshopChannel; webshopChannel)
                {
                }
            }
            group("Umgewandelte Daten")
            {
                Editable = false;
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
                field("Saluation Code"; "Saluation Code")
                {
                }
                field("Webshop Channel Code"; "Webshop Channel Code")
                {
                }
            }
            part(Control5079229; "Webshop Contact Lines Arch.Sub")
            {
                SubPageLink = "Document No." = FIELD("No.");
            }
        }
        area(factboxes)
        {
            systempart(Control5079226; Notes)
            {
            }
            systempart(Control5079227; MyNotes)
            {
            }
            systempart(Control5079228; Links)
            {
            }
        }
    }

    actions
    {
    }
}

