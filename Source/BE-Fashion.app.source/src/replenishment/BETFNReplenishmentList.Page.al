/// <summary>
/// [replenishment]
/// Modules: 
/// </summary>
page 5079290 "BET FN Replenishment List"
{
    // Fashion NOS

    ApplicationArea = All;
    Caption = 'Replenishments';
    CardPageId = "BET FN Replenishment";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Replenishment Header";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Turnover Time Calc. Formula"; Rec."Turnover Time Calc. Formula")
                {
                    ToolTip = 'Specifies the Turnover Time Calculation Formula.';
                }
                field("Order Time Calc. Formula"; Rec."Order Time Calc. Formula")
                {
                    ToolTip = 'Specifies the Order Time Calculation Formula.';
                }
                field("Location Filter"; Rec."Location Filter")
                {
                    ToolTip = 'Specifies the Location Filter.';
                }
                field("Delete after Processing"; Rec."Delete after Processing")
                {
                    ToolTip = 'Specifies the Delete after Processing.';
                }
                field("Order Date"; Rec."Order Date")
                {
                    ToolTip = 'Specifies the Order Date.';
                }
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                    ToolTip = 'Specifies the Purchaser Code.';
                }
                field("Type of Replenishment"; Rec."Type of Replenishment")
                {
                    ToolTip = 'Specifies the Type of Replenishment.';
                }
                field("No. Series"; Rec."No. Series")
                {
                    ToolTip = 'Specifies the No. Series.';
                }
                field("Create Date"; Rec."Create Date")
                {
                    ToolTip = 'Specifies the Creation Date.';
                }
                field("Create Time"; Rec."Create Time")
                {
                    ToolTip = 'Specifies the creation time.';
                }
                field("Create from User ID"; Rec."Create from User ID")
                {
                    ToolTip = 'Specifies the User ID that has created the document.';
                }
                field("Expected Receipt Date Order"; Rec."Expected Receipt Date Order")
                {
                    ToolTip = 'Specifies the Expected Receipt Date Order.';
                }
                field("Purch. Order to Location"; Rec."Purch. Order to Location")
                {
                    ToolTip = 'Specifies the Purch. Order to Location.';
                }
                field("Create Type of Purchase Order"; Rec."Create Type of Purchase Order")
                {
                    ToolTip = 'Specifies the order type of the purchase order.';
                }
                field("Sales Datefilter Text"; Rec."Sales Datefilter Text")
                {
                    ToolTip = 'Specifies the Sales Datefilter Text.';
                }
                field("Purch. Order Datefilter Text"; Rec."Purch. Order Datefilter Text")
                {
                    ToolTip = 'Specifies the Purch. Order Datefilter Text.';
                }
                field("Documents Created"; Rec."Documents Created")
                {
                    ToolTip = 'Specifies the Documents Created.';
                }
                field("Documents Created From User"; Rec."Documents Created From User")
                {
                    ToolTip = 'Specifies the Documents Created From User.';
                }
                field("Documents Created Date"; Rec."Documents Created Date")
                {
                    ToolTip = 'Specifies the Documents Created Date.';
                }
                field("Documents Created Time"; Rec."Documents Created Time")
                {
                    ToolTip = 'Specifies the Documents Created Time.';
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

