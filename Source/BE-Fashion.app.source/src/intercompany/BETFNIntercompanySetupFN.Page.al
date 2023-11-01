/// <summary>
/// [intercompany]
/// Modules: 
/// </summary>
page 5232645 "BET FN Intercompany Setup FN"
{
    // BEDAV THK 28.02.17 - "Post Purchase Credit Memo" hinzugefügt

    ApplicationArea = All;
    Caption = 'BE-terna Fashion Intercompany Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "BET FN Intercompany Setup";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("Use Fashion IC"; Rec."Use Fashion IC")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if BE-terna Fashion IC is used instead of default Business Central IC.';
                }
                field("Post Whse. Receipts"; Rec."Post Whse. Receipts")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if warehouse receipts are posted.';
                }
                field("Post Purchase Invoice"; Rec."Post Purchase Invoice")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Purchase Invoices are posted.';
                }
                field("Post Purchase Credit Memo"; Rec."Post Purchase Credit Memo")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Purchase Credit Memos will be posted';
                }
                field("Allow SalesInv no prev. Shipm."; Rec."Allow SalesInv no prev. Shipm.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Sales Invoices without previous Sales Shipment are allowed.';
                }
                field("Allow SalesCM no prev. RetRec"; Rec."Allow SalesCM no prev. RetRec")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Sales Credit Memos without previous Return Receipts are allowed.';
                }
            }

            group("IC Drop Shipment")
            {
                field("IC Drop Shipping"; Rec."IC Drop Shipping")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies that intercompany and drop shipment is used combined.';
                }
                field("Vendor No"; Rec."Vendor No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the vendor for the intercompany purchase order.';
                }
                field("Order Type Variable"; Rec."Order Type Variable")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the order type (var.) for the intercompany purchase order.';
                }
                field("Ignore Invoicing Sequence"; Rec."Ignore Invoicing Sequence")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies that the sequence of invoicing while using drop shipment can be ignored.';
                }
                field("Price Calc. Options"; Rec."Price Calc. Options")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the method to use calculation the purchase price of the ic drop shipment purchase order.';
                    trigger OnValidate()
                    begin
                        if (Rec."Price Calc. Options" <> xRec."Price Calc. Options") and (Rec."Price Calc. Options" <> Rec."Price Calc. Options"::Reduction) then
                            Rec.Reduction := 0;
                    end;
                }
                field(Reduction; Rec.Reduction)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the reduction percentage whsen using the price calculation option Reduction.';
                    trigger OnValidate()
                    begin
                        if Rec.Reduction > 0 then
                            Rec.TestField("Price Calc. Options", Rec."Price Calc. Options"::Reduction);
                    end;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079206; Notes)
            {
                ApplicationArea = All;
                Visible = false;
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

        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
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

