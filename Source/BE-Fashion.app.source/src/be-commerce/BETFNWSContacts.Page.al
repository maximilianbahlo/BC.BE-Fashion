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
                field(webshopChannel; Rec.webshopChannel)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the webshopChannel.';
                }
                field("Import Date"; Rec."Import Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Date.';
                }
                field("Import Time"; Rec."Import Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Time.';
                }
                field("No. Series"; Rec."No. Series")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No. Series.';
                    Visible = false;
                }
                field("Has Error"; Rec."Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field(Skip; Rec.Skip)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Skip.';
                }
                field("Contact Created"; Rec."Contact Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Contact Created.';
                }
                field("Contact Modified"; Rec."Contact Modified")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Contact Modified.';
                }
                field("Contact Processing Date"; Rec."Contact Processing Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Contact Processing Date.';
                }
                field("Contact Processing Time"; Rec."Contact Processing Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Contact Processing Time.';
                }
                field("File Name"; Rec."File Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Name.';
                    Visible = false;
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
                    Visible = false;
                }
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
                field(contactHouseNo; Rec.contactHouseNo)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the contactHouseNo.';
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

