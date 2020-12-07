/// <summary>
/// [notification]
/// Modules: 
/// </summary>
page 5407546 "BET FN Notification Tmplt Crd"
{
    // BEDAV SF 16.02.16 PArt NOT Text Link auf Notification gesetzt

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Notification Template View';
    PageType = Card;
    SourceTable = "BET FN Notification Tmplt Hdr";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("No. of Receipents"; "No. of Receipents")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Receipents.';
                    Importance = Additional;
                }
            }
            group("Informations assigned")
            {
                Caption = 'Informations assigned';
                part(Receiver; "BET FN Notif Temp Rcpt Assgd")
                {
                    ApplicationArea = All;
                    Caption = 'Receiver';
                    SubPageLink = "Notification Template Code" = FIELD(Code);
                    SubPageView = SORTING("Notification Template Code", "Line No.");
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
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Documents)
            {
                Caption = 'Documents';
                Image = Documents;
            }
        }
    }
}

