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
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                    Editable = false;
                }
                field("Has Error"; Rec."Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                    Editable = false;
                }
                field("Error Text"; Rec."Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field(Success; Rec.Success)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Success.';
                    Editable = false;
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
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                    Editable = false;
                }
                field("Contact No."; Rec."Contact No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Contact No.';
                    Editable = false;
                }
                field("Address 1"; Rec."Address 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Address 1.';
                    Editable = false;
                }
                field("Ship to Code"; Rec."Ship to Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship to Code.';
                    Editable = false;
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country/Region Code.';
                    Editable = false;
                }
                field("Post Code"; Rec."Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Post Code.';
                    Editable = false;
                }
                field("Saluation Code"; Rec."Saluation Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Saluation Code.';
                    Editable = false;
                }
                field(importtype; Rec.importtype)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the importtype.';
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
                field(shiptoCode; Rec.shiptoCode)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the shiptoCode.';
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
            }
        }
    }

    actions
    {
    }
}

