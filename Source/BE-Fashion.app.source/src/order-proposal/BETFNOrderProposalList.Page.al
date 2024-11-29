/// <summary>
/// [order-proposal]
/// Modules: 
/// </summary>
page 5232710 "BET FN Order Proposal List"
{
    // beterna MTH 17.08.18 KBS

    ApplicationArea = All;
    Caption = 'Order Proposals';
    CardPageId = "BET FN Order Proposal";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Order Proposal Header";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("No. Series"; Rec."No. Series")
                {
                }
                field("Type of Calculation"; Rec."Type of Calculation")
                {
                }
                field("Creation Date"; Rec."Creation Date")
                {
                }
                field("Creation Time"; Rec."Creation Time")
                {
                }
                field("User ID"; Rec."User ID")
                {
                }
                field("Sales Orders until Ship.-Date"; Rec."Sales Orders until Ship.-Date")
                {
                }
                field("Purch.-Orders until Rcpt.-Date"; Rec."Purch.-Orders until Rcpt.-Date")
                {
                }
                field("Order Season Filter"; Rec."Order Season Filter")
                {
                }
                field("Item No. Filter"; Rec."Item No. Filter")
                {
                }
                field("Item No. 2 Filter"; Rec."Item No. 2 Filter")
                {
                }
                field("Item Category Filter"; Rec."Item Category Filter")
                {
                }
                field("Location Filter"; Rec."Location Filter")
                {
                }
                field("Location Group Filter"; Rec."Location Group Filter")
                {
                }
                field("Vendor Filter"; Rec."Vendor Filter")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079220; Links)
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
    }

    trigger OnOpenPage()
    begin
        // [licensing]
        CheckLicence();
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}

