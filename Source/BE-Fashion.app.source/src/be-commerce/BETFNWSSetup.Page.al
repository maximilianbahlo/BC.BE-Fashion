/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407607 "BET FN WS Setup"
{
    // [be-commerce]

    ApplicationArea = All;
    Caption = 'Webshop Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "BET FN WS Setup";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("Default Webshop Channel"; Rec."Default Webshop Channel")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default webshop channel.';
                }
                field("Location Group Webshop"; Rec."Location Group Webshop")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the location group for the webshop.';
                }
                field("Default Webshop Language 1"; Rec."Default Webshop Language 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default webshop language 1.';
                }
                field("Default Webshop Language 2"; Rec."Default Webshop Language 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default webshop language 2.';
                }
                field("Level Item Webshop Release"; Rec."Level Item Webshop Release")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the level at which items are released for the web shop.';
                }
            }
            group("Webshop Documents")
            {
                Caption = 'Webshop Documents';
                field("Order Type Webshop"; Rec."Order Type Webshop")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the order type for sales documents.';
                }
                field("Webshop Document Nos."; Rec."Webshop Document Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the webshop document number-series.';
                }
                field("Extended Webshop Order Check"; Rec."Extended Webshop Order Check")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if an extended webshop order check is executed.';
                }
            }
            group("Webshop Contacts")
            {
                Caption = 'Webshop Contacts';
                field("Webshop Contact Nos."; Rec."Webshop Contact Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the webshop contact number-series.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079200; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079201; Notes)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        if not Rec.Get() then
            Rec.Insert();
    end;
}

