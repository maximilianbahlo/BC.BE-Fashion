/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
page 5079263 "BET FN Order Correction List"
{
    AccessByPermission = tabledata "BET FN Order Correction Header" = R;
    ApplicationArea = All;
    Caption = 'Correction Documents';
    CardPageId = "BET FN Order Correction";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Order Correction Header";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                }
                field(Type; Rec.Type)
                {
                }
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                }
                field("Cancel Reason Code"; Rec."Cancel Reason Code")
                {
                }
                field("New Shipment Date"; Rec."New Shipment Date")
                {
                }
                field("From Order No."; Rec."From Order No.")
                {
                }
                field("To Order No."; Rec."To Order No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Processing Date"; Rec."Processing Date")
                {
                }
                field("Posting Date"; Rec."Posting Date")
                {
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
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    [Obsolete('#39910 Pending removal - Remove. Use CheckLicense() in CU "BET FN License Check Mgt"', '27.0')]
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}

