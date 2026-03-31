/// <summary>
/// [intercompany]
/// Modules: 
/// </summary>
page 5232645 "BET FN Intercompany Setup FN"
{

    ApplicationArea = All;
    Caption = 'BE-terna Fashion Intercompany Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "BET FN Intercompany Setup";
    UsageCategory = Administration;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                field("Use Fashion IC"; Rec."Use Fashion IC")
                {
                }
                field("Use IC Transfer Order"; Rec."Use IC Transfer Order")
                {
                }
                field("Post Sales Invoice"; Rec."Post Sales invoice")
                {
                }
                field("Post Whse. Receipts"; Rec."Post Whse. Receipts")
                {
                }
                field("Post Whse-Rcpt in Return Shipm."; Rec."Post Whse-Rcpt Return-Shipment")
                {
                }
                field("Post Purchase Invoice"; Rec."Post Purchase Invoice")
                {
                }
                field("Post Purchase Credit Memo"; Rec."Post Purchase Credit Memo")
                {
                }
                field("Allow SalesInv no prev. Shipm."; Rec."Allow SalesInv no prev. Shipm.")
                {
                }
                field("Allow SalesCM no prev. RetRec"; Rec."Allow SalesCM no prev. RetRec")
                {
                }
                field("Do not override Dim1"; Rec."Do not override Dim1")
                {
                }
            }

            group("IC Drop Shipment")
            {
                field("IC Drop Shipping"; Rec."IC Drop Shipping")
                {
                }
                field("Vendor No"; Rec."Vendor No")
                {
                }

                field("Order Type Variable"; Rec."Order Type Variable")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#48425 Pending removal - Length parameter needs to be adjusted (29.5)';
                    ObsoleteTag = '27.5';
                    Visible = false;
                }
                field("Purchase Order Type Var"; Rec."Purchase Order Type Var")
                {
                }
                field("Ignore Invoicing Sequence"; Rec."Ignore Invoicing Sequence")
                {
                }
                field("Price Calc. Options"; Rec."Price Calc. Options")
                {
                    trigger OnValidate()
                    begin
                        if (Rec."Price Calc. Options" <> xRec."Price Calc. Options") and (Rec."Price Calc. Options" <> Rec."Price Calc. Options"::Reduction) then
                            Rec.Reduction := 0;
                    end;
                }
                field(Reduction; Rec.Reduction)
                {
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
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();

        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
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

