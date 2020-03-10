page 5407593 "Webshop Order History"
{
    // BE.Commerce

    Caption = 'Webshop Order History';
    DataCaptionFields = "Entry No.", "Sales Order No.", "Created at";
    Editable = false;
    PageType = Card;
    RefreshOnActivate = true;
    SourceTable = "Webshop Order History Header";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                Editable = false;
                field("Entry No."; "Entry No.")
                {
                }
                field("Webshop Channel Code"; "Webshop Channel Code")
                {
                }
                field("Webshop Order No."; "Webshop Order No.")
                {
                }
                field("Sales Order No."; "Sales Order No.")
                {
                }
                field("Created at"; "Created at")
                {
                }
                field(Type; Type)
                {
                }
                field("Posted Document No."; "Posted Document No.")
                {
                }
                field("Tracking No."; "Tracking No.")
                {
                }
                field("Package No."; "Package No.")
                {
                }
            }
            part(Lines; "Webshop Order History Sub")
            {
                SubPageLink = "Entry No." = FIELD("Entry No.");
            }
        }
    }
}

