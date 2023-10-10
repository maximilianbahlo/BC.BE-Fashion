/// <summary>
/// [replenishment]
/// Modules: 
/// </summary>
page 5079290 "BET FN Replenishment List"
{
    // Fashion NOS

    ApplicationArea = All;
    Caption = 'Replenishments';
    CardPageID = "BET FN Replenishment";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Replenishment Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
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
                field("Turnover Time Calc. Formula"; Rec."Turnover Time Calc. Formula")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Turnover Time Calculation Formula.';
                }
                field("Order Time Calc. Formula"; Rec."Order Time Calc. Formula")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Time Calculation Formula.';
                }
                field("Location Filter"; Rec."Location Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Filter.';
                }
                field("Delete after Processing"; Rec."Delete after Processing")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delete after Processing.';
                }
                field("Order Date"; Rec."Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Date.';
                }
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchaser Code.';
                }
                field("Type of Replenishment"; Rec."Type of Replenishment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type of Replenishment.';
                }
                field("No. Series"; Rec."No. Series")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No. Series.';
                }
                field("Create Date"; Rec."Create Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("Create Time"; Rec."Create Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creation time.';
                }
                field("Create from User ID"; Rec."Create from User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the User ID that has created the document.';
                }
                field("Expected Receipt Date Order"; Rec."Expected Receipt Date Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Receipt Date Order.';
                }
                field("Purch. Order to Location"; Rec."Purch. Order to Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Order to Location.';
                }
                field("Create Type of Purchase Order"; Rec."Create Type of Purchase Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the order type of the purchase order.';
                }
                field("Sales Datefilter Text"; Rec."Sales Datefilter Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Datefilter Text.';
                }
                field("Purch. Order Datefilter Text"; Rec."Purch. Order Datefilter Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Order Datefilter Text.';
                }
                field("Documents Created"; Rec."Documents Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Documents Created.';
                }
                field("Documents Created From User"; Rec."Documents Created From User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Documents Created From User.';
                }
                field("Documents Created Date"; Rec."Documents Created Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Documents Created Date.';
                }
                field("Documents Created Time"; Rec."Documents Created Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Documents Created Time.';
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

