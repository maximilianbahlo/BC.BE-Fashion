/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
page 5079263 "BET FN Order Correction List"
{
    ApplicationArea = All;
    Caption = 'Correction Documents';
    CardPageID = "BET FN Order Correction";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Order Correction Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type (variable).';
                }
                field("Cancel Reason Code"; Rec."Cancel Reason Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cancel Reason Code.';
                }
                field("New Shipment Date"; Rec."New Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the New Shipment Date.';
                }
                field("From Order No."; Rec."From Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the From Order No.';
                }
                field("To Order No."; Rec."To Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the To Order No.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Processing Date"; Rec."Processing Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Processing Date.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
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

