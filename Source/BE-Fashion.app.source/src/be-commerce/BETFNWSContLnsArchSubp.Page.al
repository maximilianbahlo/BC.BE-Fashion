/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407612 "BET FN WS Cont Lns Arch Subp"
{
    Caption = 'Webshop Contact Lines Arch.Sub';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN WS Contact Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Line No."; "Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                    Editable = false;
                }
                field("Has Error"; "Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                    Editable = false;
                }
                field("Error Text"; "Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field(Success; Success)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Success.';
                    Editable = false;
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
                field(Type; Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                    Editable = false;
                }
                field("Contact No."; "Contact No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Contact No.';
                    Editable = false;
                }
                field("Address 1"; "Address 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Address 1.';
                    Editable = false;
                }
                field("Ship to Code"; "Ship to Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship to Code.';
                    Editable = false;
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country/Region Code.';
                    Editable = false;
                }
                field("Post Code"; "Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Post Code.';
                    Editable = false;
                }
                field("Saluation Code"; "Saluation Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Saluation Code.';
                    Editable = false;
                }
                field(importtype; importtype)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the importtype.';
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
                field(shiptoCode; shiptoCode)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the shiptoCode.';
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
            }
        }
    }

    actions
    {
    }
}

