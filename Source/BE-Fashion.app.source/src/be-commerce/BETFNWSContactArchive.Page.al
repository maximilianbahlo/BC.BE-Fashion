/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407611 "BET FN WS Contact Archive"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Webshop Contact Archive';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "BET FN WS Contact Archive";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Has Error"; "Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if document has an error.';
                }
                field("Error Text"; "Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("Contact Created"; "Contact Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the contact was created.';
                }
                field("Contact Modified"; "Contact Modified")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the contact is modified.';
                }
                field("Contact Processing Date"; "Contact Processing Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Contact Processing Date.';
                }
                field("Import Date"; "Import Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Date.';
                }
                field("File Name"; "File Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Name.';
                }
                field("Contact Processing Time"; "Contact Processing Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Contact Processing Time.';
                }
                field("Import Time"; "Import Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Time.';
                }
                field("Event No."; "Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                }
                field(Warning; Warning)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Warning.';
                }
                field(Skip; Skip)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the contact was skipped.';
                }
                field("Error Notification sent"; "Error Notification sent")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Error Notification was sent.';
                }
            }
            group("Original Daten")
            {
                field(contactNo; contactNo)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the contactNo.';
                }
                field(contactname; contactname)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the contactname.';
                }
                field(contactName2; contactName2)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the contactName2.';
                }
                field(contactAddress; contactAddress)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the contactAddress.';
                }
                field(contactAddress2; contactAddress2)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the contactAddress2.';
                }
                field(contactCity; contactCity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the contactCity.';
                }
                field(currencyCode; currencyCode)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the currencyCode.';
                }
                field(languageCode; languageCode)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the languageCode.';
                }
                field(phoneNo; phoneNo)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the phone no.';
                }
                field(iso_contactCountry; iso_contactCountry)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the iso_contactCountry.';
                }
                field(postCode; postCode)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the postCode.';
                }
                field(contactCounty; contactCounty)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the contactCounty.';
                }
                field(contactEmail; contactEmail)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the contactEmail.';
                }
                field(firstName; firstName)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the firstName.';
                }
                field(contactSurname; contactSurname)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the contactSurname.';
                }
                field(contactSalutation; contactSalutation)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the contactSalutation.';
                }
                field(contactHouseNo; contactHouseNo)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the contactHouseNo.';
                }
                field(newsletter; newsletter)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the newsletter.';
                }
                field(companyName; companyName)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the companyName.';
                }
                field(webshopChannel; webshopChannel)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the webshopChannel.';
                }
            }
            group("Umgewandelte Daten")
            {
                Editable = false;
                field("Contact No."; "Contact No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Contact No.';
                }
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                }
                field("Language Code"; "Language Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Language Code.';
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country/Region Code.';
                }
                field("Post Code"; "Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Post Code.';
                }
                field("Saluation Code"; "Saluation Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Saluation Code.';
                }
                field("Webshop Channel Code"; "Webshop Channel Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Channel Code.';
                }
            }
            part(Control5079229; "BET FN WS Cont Lns Arch Subp")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = FIELD("No.");
            }
        }
        area(factboxes)
        {
            systempart(Control5079226; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079227; MyNotes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079228; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

