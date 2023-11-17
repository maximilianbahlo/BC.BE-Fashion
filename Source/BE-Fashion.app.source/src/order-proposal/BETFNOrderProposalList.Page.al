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
                    ToolTip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                }
                field("No. Series"; Rec."No. Series")
                {
                    ToolTip = 'Specifies the No. Series.';
                }
                field("Type of Calculation"; Rec."Type of Calculation")
                {
                    ToolTip = 'Specifies the Type of Calculation.';
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ToolTip = 'Specifies the Creation Date.';
                }
                field("Creation Time"; Rec."Creation Time")
                {
                    ToolTip = 'Specifies the Creation Time.';
                }
                field("User ID"; Rec."User ID")
                {
                    ToolTip = 'Specifies the User ID.';
                }
                field("Sales Orders until Ship.-Date"; Rec."Sales Orders until Ship.-Date")
                {
                    ToolTip = 'Specifies the Sales Orders until Ship.-Date.';
                }
                field("Purch.-Orders until Rcpt.-Date"; Rec."Purch.-Orders until Rcpt.-Date")
                {
                    ToolTip = 'Specifies the Purch.-Orders until Rcpt.-Date.';
                }
                field("Order Season Filter"; Rec."Order Season Filter")
                {
                    ToolTip = 'Specifies the Order Season Filter.';
                }
                field("Item No. Filter"; Rec."Item No. Filter")
                {
                    ToolTip = 'Specifies the Item No. Filter.';
                }
                field("Item No. 2 Filter"; Rec."Item No. 2 Filter")
                {
                    ToolTip = 'Specifies the Item No. 2 Filter.';
                }
                field("Item Category Filter"; Rec."Item Category Filter")
                {
                    ToolTip = 'Specifies the Item Category Filter.';
                }
                field("Location Filter"; Rec."Location Filter")
                {
                    ToolTip = 'Specifies the Location Filter.';
                }
                field("Location Group Filter"; Rec."Location Group Filter")
                {
                    ToolTip = 'Specifies the Location Group Filter.';
                }
                field("Vendor Filter"; Rec."Vendor Filter")
                {
                    ToolTip = 'Specifies the Vendor Filter.';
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

