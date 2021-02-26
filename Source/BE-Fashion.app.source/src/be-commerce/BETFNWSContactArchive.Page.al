/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407611 "BET FN WS Contact Archive"
{

    Caption = 'Webshop Contact Archive';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "BET FN WS Contact Archive";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Has Error"; Rec."Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if document has an error.';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("Contact Created"; Rec."Contact Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the contact was created.';
                }
                field("Contact Modified"; Rec."Contact Modified")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the contact is modified.';
                }
                field("Contact Processing Date"; Rec."Contact Processing Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Contact Processing Date.';
                }
                field("Import Date"; Rec."Import Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Date.';
                }
                field("File Name"; Rec."File Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Name.';
                }
                field("Contact Processing Time"; Rec."Contact Processing Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Contact Processing Time.';
                }
                field("Import Time"; Rec."Import Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Time.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                }
                field(Warning; Rec.Warning)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Warning.';
                }
                field(Skip; Rec.Skip)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the contact was skipped.';
                }
                field("Error Notification sent"; Rec."Error Notification sent")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Error Notification was sent.';
                }
            }
            group("Original Daten")
            {
                field(contactNo; Rec.contactNo)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the contactNo.';
                }
                field(contactname; Rec.contactname)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the contactname.';
                }
                field(contactName2; Rec.contactName2)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the contactName2.';
                }
                field(contactAddress; Rec.contactAddress)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the contactAddress.';
                }
                field(contactAddress2; Rec.contactAddress2)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the contactAddress2.';
                }
                field(contactCity; Rec.contactCity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the contactCity.';
                }
                field(currencyCode; Rec.currencyCode)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the currencyCode.';
                }
                field(languageCode; Rec.languageCode)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the languageCode.';
                }
                field(phoneNo; Rec.phoneNo)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the phone no.';
                }
                field(iso_contactCountry; Rec.iso_contactCountry)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the iso_contactCountry.';
                }
                field(postCode; Rec.postCode)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the postCode.';
                }
                field(contactCounty; Rec.contactCounty)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the contactCounty.';
                }
                field(contactEmail; Rec.contactEmail)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the contactEmail.';
                }
                field(firstName; Rec.firstName)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the firstName.';
                }
                field(contactSurname; Rec.contactSurname)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the contactSurname.';
                }
                field(contactSalutation; Rec.contactSalutation)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the contactSalutation.';
                }
                field(contactHouseNo; Rec.contactHouseNo)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the contactHouseNo.';
                }
                field(newsletter; Rec.newsletter)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the newsletter.';
                }
                field(companyName; Rec.companyName)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the companyName.';
                }
                field(webshopChannel; Rec.webshopChannel)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the webshopChannel.';
                }
            }
            group("Umgewandelte Daten")
            {
                Editable = false;
                field("Contact No."; Rec."Contact No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Contact No.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                }
                field("Language Code"; Rec."Language Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Language Code.';
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country/Region Code.';
                }
                field("Post Code"; Rec."Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Post Code.';
                }
                field("Saluation Code"; Rec."Saluation Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Saluation Code.';
                }
                field("Webshop Channel Code"; Rec."Webshop Channel Code")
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

