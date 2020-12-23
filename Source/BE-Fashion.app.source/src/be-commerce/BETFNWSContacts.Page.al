/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407595 "BET FN WS Contacts"
{
    // [be-commerce]

    ApplicationArea = All;
    Caption = 'Webshop Contacts';
    CardPageID = "BET FN WS Contact";
    PageType = List;
    SourceTable = "BET FN WS Contact";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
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
                field(webshopChannel; webshopChannel)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the webshopChannel.';
                }
                field("Import Date"; "Import Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Date.';
                }
                field("Import Time"; "Import Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Time.';
                }
                field("No. Series"; "No. Series")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No. Series.';
                    Visible = false;
                }
                field("Has Error"; "Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                }
                field("Error Text"; "Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field(Skip; Skip)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Skip.';
                }
                field("Contact Created"; "Contact Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Contact Created.';
                }
                field("Contact Modified"; "Contact Modified")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Contact Modified.';
                }
                field("Contact Processing Date"; "Contact Processing Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Contact Processing Date.';
                }
                field("Contact Processing Time"; "Contact Processing Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Contact Processing Time.';
                }
                field("File Name"; "File Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Name.';
                    Visible = false;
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
                    Visible = false;
                }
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
                field(contactHouseNo; contactHouseNo)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the contactHouseNo.';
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
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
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
                ApplicationArea = All;
                Caption = 'Kontakt öffnen';
                Tooltip = 'Kontakt öffnen';
                Image = ContactPerson;
                RunObject = Page "Contact Card";
                RunPageLink = "No." = FIELD("Contact No.");
            }
        }
        area(processing)
        {
            action("Create/Update")
            {
                ApplicationArea = All;
                Caption = 'Create/Update';
                Tooltip = 'Create/Update';
                Image = CreateDocument;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    WebshopContactImportMgt_LC: Codeunit "BET FN WS Contact Import Mgt";
                begin
                    WebshopContactImportMgt_LC.ImportContact(Rec);
                end;
            }
            action("Export XML")
            {
                ApplicationArea = All;
                Caption = 'Export XML';
                Tooltip = 'Export XML';
                Image = XMLFile;

                trigger OnAction()
                var
                    WebshopContactImport_LX: XMLport "BET FN WS Contact Import";
                begin
                    Clear(WebshopContactImport_LX);
                    WebshopContactImport_LX.SetTableView(Rec);
                    WebshopContactImport_LX.Run();
                end;
            }
            action("Archive Webhop Contact")
            {
                ApplicationArea = All;
                Caption = 'Archive Webhop Contact';
                Tooltip = 'Archive Webhop Contact';
                Image = Archive;

                trigger OnAction()
                var
                    WebshopContactImportMgt_LC: Codeunit "BET FN WS Contact Import Mgt";
                begin
                    Clear(WebshopContactImportMgt_LC);
                    WebshopContactImportMgt_LC.ManuallyArchiveWebshopDocument(Rec);
                end;
            }
        }
    }
}

