/// <summary>
/// [replenishment]
/// Modules: 
/// </summary>
page 5079290 "BET FN Replenishment List"
{
    AccessByPermission = tabledata "BET FN Replenishment Header" = r;
    ApplicationArea = All;
    Caption = 'Replenishments';
    CardPageId = "BET FN Replenishment";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Replenishment Header";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Turnover Time Calc. Formula"; Rec."Turnover Time Calc. Formula")
                {
                }
                field("Order Time Calc. Formula"; Rec."Order Time Calc. Formula")
                {
                }
                field("Location Filter"; Rec."Location Filter")
                {
                }
                field("Delete after Processing"; Rec."Delete after Processing")
                {
                    ToolTip = 'Specifies the Delete after Processing.';
                }
                field("Order Date"; Rec."Order Date")
                {
                }
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                }
                field("Type of Replenishment"; Rec."Type of Replenishment")
                {
                }
                field("No. Series"; Rec."No. Series")
                {
                }
                field("Create Date"; Rec."Create Date")
                {
                }
                field("Create Time"; Rec."Create Time")
                {
                }
                field("Create from User ID"; Rec."Create from User ID")
                {
                }
                field("Expected Receipt Date Order"; Rec."Expected Receipt Date Order")
                {
                }
                field("Purch. Order to Location"; Rec."Purch. Order to Location")
                {
                }
                field("Create Type of Purchase Order"; Rec."Create Type of Purchase Order")
                {
                }
                field("Sales Datefilter Text"; Rec."Sales Datefilter Text")
                {
                }
                field("Purch. Order Datefilter Text"; Rec."Purch. Order Datefilter Text")
                {
                }
                field("Documents Created"; Rec."Documents Created")
                {
                }
                field("Documents Created From User"; Rec."Documents Created From User")
                {
                }
                field("Documents Created Date"; Rec."Documents Created Date")
                {
                }
                field("Documents Created Time"; Rec."Documents Created Time")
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

