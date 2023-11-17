/// <summary>
/// [notification]
/// Modules: 
/// </summary>
page 5407546 "BET FN Notification Tmplt Crd"
{
    // BEDAV SF 16.02.16 PArt not Text Link auf Notification gesetzt

    Caption = 'Notification Template View';
    PageType = Card;
    SourceTable = "BET FN Notification Tmplt Hdr";
    UsageCategory = None;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("No. of Receipents"; Rec."No. of Receipents")
                {
                    ToolTip = 'Specifies the number of Receipents.';
                    Importance = Additional;
                }
            }
            group("Informations assigned")
            {
                Caption = 'Informations assigned';
                part(Receiver; "BET FN Notif Temp Rcpt Assgd")
                {
                    Caption = 'Receiver';
                    SubPageLink = "Notification Template Code" = field(Code);
                    SubPageView = sorting("Notification Template Code", "Line No.");
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Documents)
            {
                Caption = 'Documents';
                Image = Documents;
            }
        }
    }
}

