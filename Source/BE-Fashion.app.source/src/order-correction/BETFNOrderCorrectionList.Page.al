/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
page 5079263 "BET FN Order Correction List"
{
    ApplicationArea = All;
    Caption = 'Correction Documents';
    CardPageId = "BET FN Order Correction";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Order Correction Header";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field(Type; Rec.Type)
                {
                    ToolTip = 'Specifies the Type.';
                }
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                    ToolTip = 'Specifies the Order Type (variable).';
                }
                field("Cancel Reason Code"; Rec."Cancel Reason Code")
                {
                    ToolTip = 'Specifies the Cancel Reason Code.';
                }
                field("New Shipment Date"; Rec."New Shipment Date")
                {
                    ToolTip = 'Specifies the New Shipment Date.';
                }
                field("From Order No."; Rec."From Order No.")
                {
                    ToolTip = 'Specifies the From Order No.';
                }
                field("To Order No."; Rec."To Order No.")
                {
                    ToolTip = 'Specifies the To Order No.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Processing Date"; Rec."Processing Date")
                {
                    ToolTip = 'Specifies the Processing Date.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the Posting Date.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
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

