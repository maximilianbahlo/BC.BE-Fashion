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
        area(Content)
        {
            group(Allgemein)
            {
                field("Use Fashion IC"; Rec."Use Fashion IC")
                {
                    ToolTip = 'Specifies if BE-terna Fashion IC is used instead of default Business Central IC.';
                }
                field("Use IC Transfer Order"; Rec."Use IC Transfer Order")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Use IC Transfer Order field.';
                }
                field("Post Sales Invoice"; Rec."Post Sales invoice")
                {
                    ToolTip = 'Specifies if Sales Invoices are posted.';
                }
                field("Post Whse. Receipts"; Rec."Post Whse. Receipts")
                {
                    ToolTip = 'Specifies if warehouse receipts are posted.';
                }
                field("Post Purchase Invoice"; Rec."Post Purchase Invoice")
                {
                    ToolTip = 'Specifies if Purchase Invoices are posted.';
                }
                field("Post Purchase Credit Memo"; Rec."Post Purchase Credit Memo")
                {
                    ToolTip = 'Specifies if Purchase Credit Memos will be posted';
                }
                field("Allow SalesInv no prev. Shipm."; Rec."Allow SalesInv no prev. Shipm.")
                {
                    ToolTip = 'Specifies if Sales Invoices without previous Sales Shipment are allowed.';
                }
                field("Allow SalesCM no prev. RetRec"; Rec."Allow SalesCM no prev. RetRec")
                {
                    ToolTip = 'Specifies if Sales Credit Memos without previous Return Receipts are allowed.';
                }
            }

            group("IC Drop Shipment")
            {
                field("IC Drop Shipping"; Rec."IC Drop Shipping")
                {
                    ToolTip = 'Specifies that intercompany and drop shipment is used combined.';
                }
                field("Vendor No"; Rec."Vendor No")
                {
                    ToolTip = 'Specifies the vendor for the intercompany purchase order.';
                }
                field("Order Type Variable"; Rec."Order Type Variable")
                {
                    ToolTip = 'Specifies the order type (var.) for the intercompany purchase order.';
                }
                field("Ignore Invoicing Sequence"; Rec."Ignore Invoicing Sequence")
                {
                    ToolTip = 'Specifies that the sequence of invoicing while using drop shipment can be ignored.';
                }
                field("Price Calc. Options"; Rec."Price Calc. Options")
                {
                    ToolTip = 'Specifies the method to use calculation the purchase price of the ic drop shipment purchase order.';
                    trigger OnValidate()
                    begin
                        if (Rec."Price Calc. Options" <> xRec."Price Calc. Options") and (Rec."Price Calc. Options" <> Rec."Price Calc. Options"::Reduction) then
                            Rec.Reduction := 0;
                    end;
                }
                field(Reduction; Rec.Reduction)
                {
                    ToolTip = 'Specifies the reduction percentage when using the price calculation option Reduction.';
                    trigger OnValidate()
                    begin
                        if Rec.Reduction > 0 then
                            Rec.TestField("Price Calc. Options", Rec."Price Calc. Options"::Reduction);
                    end;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079207; Links)
            {
                Visible = false;
            }
            systempart(Control5079206; Notes)
            {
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

