/// <summary>
/// [order-proposal]
/// Modules: 
/// </summary>
page 5232710 "BET FN Order Proposal List"
{
    // beterna MTH 17.08.18 KBS

    ApplicationArea = All;
    Caption = 'Order Proposals';
    CardPageID = "BET FN Order Proposal";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Order Proposal Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field("No. Series"; Rec."No. Series")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No. Series.';
                }
                field("Type of Calculation"; Rec."Type of Calculation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type of Calculation.';
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("Creation Time"; Rec."Creation Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Time.';
                }
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the User ID.';
                }
                field("Sales Orders until Ship.-Date"; Rec."Sales Orders until Ship.-Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Orders until Ship.-Date.';
                }
                field("Purch.-Orders until Rcpt.-Date"; Rec."Purch.-Orders until Rcpt.-Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch.-Orders until Rcpt.-Date.';
                }
                field("Order Season Filter"; Rec."Order Season Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Season Filter.';
                }
                field("Item No. Filter"; Rec."Item No. Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. Filter.';
                }
                field("Item No. 2 Filter"; Rec."Item No. 2 Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2 Filter.';
                }
                field("Item Category Filter"; Rec."Item Category Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Filter.';
                }
                field("Location Filter"; Rec."Location Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Filter.';
                }
                field("Location Group Filter"; Rec."Location Group Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group Filter.';
                }
                field("Vendor Filter"; Rec."Vendor Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Filter.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079220; Links)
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

