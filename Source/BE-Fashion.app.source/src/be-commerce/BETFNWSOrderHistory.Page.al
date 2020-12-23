/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407593 "BET FN WS Order History"
{
    // [be-commerce]

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Webshop Order History';
    DataCaptionFields = "Entry No.", "Sales Order No.", "Created at";
    Editable = false;
    PageType = Card;
    RefreshOnActivate = true;
    SourceTable = "BET FN WS Order History Header";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                Editable = false;
                field("Entry No."; "Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("Webshop Channel Code"; "Webshop Channel Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Channel Code.';
                }
                field("Webshop Order No."; "Webshop Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Order No.';
                }
                field("Sales Order No."; "Sales Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Order No.';
                }
                field("Created at"; "Created at")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creation date.';
                }
                field(Type; Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field("Posted Document No."; "Posted Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Document No.';
                }
                field("Tracking No."; "Tracking No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tracking ID.';
                }
                field("Package No."; "Package No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Package No.';
                }
            }
            part(Lines; "BET FN WS Order History Subp")
            {
                ApplicationArea = All;
                SubPageLink = "Entry No." = FIELD("Entry No.");
            }
        }
    }
}

