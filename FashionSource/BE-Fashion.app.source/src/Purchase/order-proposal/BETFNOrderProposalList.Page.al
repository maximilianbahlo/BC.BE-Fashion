/// <summary>
/// [order-proposal]
/// Modules: 
/// </summary>
page 5232710 "BET FN Order Proposal List"
{
    AccessByPermission = tabledata "BET FN Order Proposal Header" = R;
    ApplicationArea = All;
    Caption = 'Order Proposals';
    CardPageId = "BET FN Order Proposal";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Order Proposal Header";
    UsageCategory = Lists;
    Extensible = true;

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
                field("Creation Date"; Rec."SystemCreatedAt")
                {
                    ToolTip = 'Specifies the value of the Creation Date field.';
                }
                field("Creation Time"; Rec."Creation Time")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
                    ObsoleteTag = '27.4';
                    Visible = false;
                }
                field("User ID"; FNHelperFuncs.GetUserNameFromSecurityId(Rec."SystemCreatedBy"))
                {
                    Caption = 'Created by User';
                    ToolTip = 'Specifies the value of the User ID field.';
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

    var
        FNHelperFuncs: Codeunit "BET FN Helpers General";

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

