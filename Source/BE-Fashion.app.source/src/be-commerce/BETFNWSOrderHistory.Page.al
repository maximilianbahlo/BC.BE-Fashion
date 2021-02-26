/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407593 "BET FN WS Order History"
{
    // [be-commerce]

    Caption = 'Webshop Order History';
    DataCaptionFields = "Entry No.", "Sales Order No.", "Created at";
    Editable = false;
    PageType = Card;
    RefreshOnActivate = true;
    SourceTable = "BET FN WS Order History Header";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                Editable = false;
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("Webshop Channel Code"; Rec."Webshop Channel Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Channel Code.';
                }
                field("Webshop Order No."; Rec."Webshop Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Order No.';
                }
                field("Sales Order No."; Rec."Sales Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Order No.';
                }
                field("Created at"; Rec."Created at")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creation date.';
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field("Posted Document No."; Rec."Posted Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Document No.';
                }
                field("Tracking No."; Rec."Tracking No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tracking ID.';
                }
                field("Package No."; Rec."Package No.")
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

