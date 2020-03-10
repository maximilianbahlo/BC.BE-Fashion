page 5407607 "Webshop Setup"
{
    // BE.Commerce

    Caption = 'Webshop Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "Webshop Setup";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("Default Webshop Channel"; "Default Webshop Channel")
                {
                }
                field("Location Group Webshop"; "Location Group Webshop")
                {
                }
                field("Default Webshop Language 1"; "Default Webshop Language 1")
                {
                }
                field("Default Webshop Language 2"; "Default Webshop Language 2")
                {
                }
                field("Level Item Webshop Release"; "Level Item Webshop Release")
                {
                }
            }
            group("Webshop Documents")
            {
                Caption = 'Webshop Documents';
                field("Order Type Webshop"; "Order Type Webshop")
                {
                }
                field("Webshop Document Nos."; "Webshop Document Nos.")
                {
                }
                field("Extended Webshop Order Check"; "Extended Webshop Order Check")
                {
                }
            }
            group("Webshop Contacts")
            {
                Caption = 'Webshop Contacts';
                field("Webshop Contact Nos."; "Webshop Contact Nos.")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079200; Links)
            {
                Visible = false;
            }
            systempart(Control5079201; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        if not Get() then
            Insert();
    end;
}

