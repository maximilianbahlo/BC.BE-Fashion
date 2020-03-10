page 5407612 "Webshop Contact Lines Arch.Sub"
{
    Caption = 'Webshop Contact Lines Arch.Sub';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "Webshop Contact Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document No."; "Document No.")
                {
                }
                field("Line No."; "Line No.")
                {
                    Editable = false;
                }
                field("Has Error"; "Has Error")
                {
                    Editable = false;
                }
                field("Error Text"; "Error Text")
                {
                }
                field(Success; Success)
                {
                    Editable = false;
                }
                field("Import Date"; "Import Date")
                {
                }
                field("Import Time"; "Import Time")
                {
                }
                field(Type; Type)
                {
                    Editable = false;
                }
                field("Contact No."; "Contact No.")
                {
                    Editable = false;
                }
                field("Address 1"; "Address 1")
                {
                    Editable = false;
                }
                field("Ship to Code"; "Ship to Code")
                {
                    Editable = false;
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                    Editable = false;
                }
                field("Post Code"; "Post Code")
                {
                    Editable = false;
                }
                field("Saluation Code"; "Saluation Code")
                {
                    Editable = false;
                }
                field(importtype; importtype)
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
                field(contactAddress2; contactAddress2)
                {
                }
                field(contactCity; contactCity)
                {
                }
                field(shiptoCode; shiptoCode)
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
            }
        }
    }

    actions
    {
    }
}

