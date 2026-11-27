namespace BeTerna.Fashion.Commission.Ledger;

using Microsoft.CRM.Team;
using Microsoft.Finance.Currency;
using Microsoft.Foundation.Navigate;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Ledger;
using Microsoft.Purchases.Document;
using Microsoft.Purchases.History;
using Microsoft.Sales.Customer;
using Microsoft.Sales.Document;
using Microsoft.Sales.History;
using BeTerna.Fashion.Commission.Posting;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Settlement;

/// <summary>
/// [commission]
/// Modules: 
/// </summary>
table 5595064 CommissionCalculationLine
{
    Caption = 'Commission Calculation Line';
    DrillDownPageId = CommissionCalculationLines;
    LookupPageId = CommissionCalculationLines;
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    DataPerCompany = true;
    Permissions = tabledata CommissionCalculationHeader = r,
        tabledata CommissionCalculationLine = rm,
        tabledata CommissionEntry = rm,
        tabledata "Currency" = r,
        tabledata "Purch. Inv. Header" = r,
        tabledata "Purchase Header" = r,
        tabledata "Sales Cr.Memo Header" = r,
        tabledata "Sales Header" = r;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = CommissionCalculationHeader."No.";
            ToolTip = 'Specifies the Document No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the Line No.';
        }
        field(3; "Currency Code (Document)"; Code[10])
        {
            Caption = 'Currency Code (Document)';
            TableRelation = Currency;
            ToolTip = 'Specifies the Currency Code (Document).';
        }
        field(4; Amount; Decimal)
        {
            AutoFormatExpression = "Currency Code (Document)";
            AutoFormatType = 1;
            Caption = 'Amount';
            ToolTip = 'Specifies the Amount.';
        }
        field(5; "Amount (LCY)"; Decimal)
        {
            AutoFormatType = 0;
            Caption = 'Amount (LCY)';
            ToolTip = 'Specifies the Amount (LCY).';
        }
        field(6; "Amount Including VAT"; Decimal)
        {
            AutoFormatType = 0;
            Caption = 'Amount Including VAT';
            ToolTip = 'Specifies the Amount Including VAT.';
        }
        field(7; "Amount Including VAT (LCY)"; Decimal)
        {
            AutoFormatType = 0;
            Caption = 'Amount Including VAT (LCY)';
            ToolTip = 'Specifies the Amount Including VAT (LCY).';
        }
        field(8; "Discount Amount"; Decimal)
        {
            Caption = 'Discount Amount';
            ToolTip = 'Specifies the Discount Amount.';
            AutoFormatType = 0;
        }
        field(9; "Discount Amount (LCY)"; Decimal)
        {
            AutoFormatType = 0;
            Caption = 'Discount Amount (LCY)';
            ToolTip = 'Specifies the Discount Amount (LCY).';
        }
        field(10; "Commission Rate"; Decimal)
        {
            AutoFormatType = 0;
            Caption = 'Commission %';
            ToolTip = 'Specifies the Commission %.';
            trigger OnValidate()
            var
                CommissionHeader: Record CommissionCalculationHeader;
                Currency: Record Currency;
                CurrencyExchangeRate: Record "Currency Exchange Rate";
            begin
                TestCommissionHeader("Document No.");
                TestField("Cash Discount Regarded", false);
                Currency.InitRoundingPrecision();
                "Commission (LCY)" := Round(("Base Amount (LCY)" / 100) * "Commission Rate", Currency."Amount Rounding Precision");

                if "Currency Code (Document)" <> '' then begin
                    if not Currency.Get("Currency Code (Document)") then
                        CommissionErrorHelper.ThrowErrorRecordNotFound(Currency.TableCaption(), "Currency Code (Document)");
                    Currency.TestField("Amount Rounding Precision");
                end;

                "Commission (Document)" := Round(("Base Amount" / 100) * "Commission Rate", Currency."Amount Rounding Precision");
                CommissionHeader.SetLoadFields("Currency Code (Agent)");
                if not CommissionHeader.Get("Document No.") then
                    CommissionErrorHelper.ThrowErrorRecordNotFound(CommissionHeader.TableCaption(), "Document No.");
                if (CommissionHeader."Currency Code (Agent)" <> '') then begin
                    if not Currency.Get(CommissionHeader."Currency Code (Agent)") then
                        CommissionErrorHelper.ThrowErrorRecordNotFound(Currency.TableCaption(), CommissionHeader."Currency Code (Agent)");
                    Currency.TestField("Amount Rounding Precision");
                    "Commission (Agent)" := Round(
                          CurrencyExchangeRate.ExchangeAmtLCYToFCY("Source Doc. Posting Date",
                                                                      CommissionHeader."Currency Code (Agent)",
                                                                      "Commission (LCY)",
                                                                      "Currency Factor (Agent)"),
                                                                      Currency."Amount Rounding Precision")
                end else
                    "Commission (Agent)" := "Commission (LCY)";

                UpdateSumLine(FieldNo("Commission Rate"));
            end;
        }
        field(11; "Commission Code"; Code[20])
        {
            Caption = 'Commission Code';
            TableRelation = "Commission";
            ToolTip = 'Specifies the Commission Code.';
        }
        field(12; "Manual Commission"; Boolean)
        {
            Caption = 'Manual Commission';
            ToolTip = 'Specifies the Manual Commission.';
        }
        field(13; "Commission (Document)"; Decimal)
        {
            AutoFormatExpression = "Currency Code (Document)";
            AutoFormatType = 1;
            Caption = 'Commission (Document)';
            ToolTip = 'Specifies the Commission (Document).';
        }
        field(14; "Commission (LCY)"; Decimal)
        {
            AutoFormatType = 0;
            Caption = 'Commission (LCY)';
            ToolTip = 'Specifies the Commission (LCY).';
        }
        field(15; "Commission (Agent)"; Decimal)
        {
            AutoFormatExpression = GetAgentCurrency();
            AutoFormatType = 1;
            Caption = 'Commission (Agent)';
            ToolTip = 'Specifies the Commission (Agent).';
        }
        field(16; "Original Commission Rate"; Decimal)
        {
            AutoFormatType = 0;
            BlankZero = true;
            Caption = 'Original Commission ';
            Editable = false;
            ToolTip = 'Specifies the Original Commission %.';
        }
        field(17; "Original Commission Code"; Code[20])
        {
            Caption = 'Original Commission Code';
            Editable = false;
            TableRelation = "Commission";
            ToolTip = 'Specifies the Original Commission Code.';
        }
        field(19; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(20; "Sell-to Customer No."; Code[20])
        {
            Caption = 'Sell-to Customer No.';
            ToolTip = 'Specifies the Sell-to Customer No.';
        }
        field(21; "Bill-to Customer No."; Code[20])
        {
            Caption = 'Bill-to Customer No.';
            TableRelation = Customer;
            ToolTip = 'Specifies the Bill-to Customer No.';
        }
        field(22; "Source Document Type"; Enum "Item Ledger Document Type")
        {
            Caption = 'Source Document Type';
            ToolTip = 'Specifies the Source Document Type.';
        }
        field(23; "Source Document No."; Code[20])
        {
            Caption = 'Source Document No.';
            TableRelation = if ("Source Document Type" = const("Sales Invoice")) "Sales Invoice Header"
            else
            if ("Source Document Type" = const("Sales Credit Memo")) "Sales Cr.Memo Header";
            ToolTip = 'Specifies the Source Document No.';
        }
        field(24; "Source Document Line No."; Integer)
        {
            BlankZero = true;
            Caption = 'Source Document Line No.';
            ToolTip = 'Specifies the Source Document Line No.';
        }
        field(25; "Sell-to Customer Name"; Text[100])
        {

            CalcFormula = lookup(Customer.Name where("No." = field("Sell-to Customer No.")));
            Caption = 'Sell-to Customer Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Sell-to Customer Name.';
        }
        field(27; "Currency Factor (Agent)"; Decimal)
        {
            AutoFormatType = 0;
            Caption = 'Currency Factor (Agent)';
            DecimalPlaces = 0 : 15;
            MinValue = 0;
            ToolTip = 'Specifies the Currency Factor (Agent).';
        }
        field(28; "Currency Factor (Document)"; Decimal)
        {
            AutoFormatType = 0;
            Caption = 'Currency Factor (Document)';
            DecimalPlaces = 0 : 15;
            MinValue = 0;
            ToolTip = 'Specifies the Currency Factor (Document).';
        }
        field(29; "Source Doc. Posting Date"; Date)
        {
            Caption = 'Source Doc. Posting Date';
            ToolTip = 'Specifies the Source Doc. Posting Date.';
        }
        field(32; "Sales Person"; Code[20])
        {
            Caption = 'Sales Person';
            TableRelation = "Salesperson/Purchaser".Code;
            ToolTip = 'Specifies the Sales Person.';
        }
        field(33; "Order No."; Code[20])
        {
            Caption = 'Order No.';
            ToolTip = 'Specifies the Order No.';
        }
        field(34; "Order Date"; Date)
        {
            Caption = 'Order Date';
            ToolTip = 'Specifies the Order Date.';
        }
        field(35; "Shipment Date"; Date)
        {
            Caption = 'Shipment Date';
            ToolTip = 'Specifies the Shipment Date.';
        }
        field(37; Quantity; Decimal)
        {
            AutoFormatType = 0;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity.';
        }
        field(38; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(39; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Item Variant Code.';
        }
        field(40; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(41; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(42; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(43; "Order Season"; Code[10])
        {
            Caption = 'Order Season';
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Order Season.';
        }
        field(44; "Base Amount"; Decimal)
        {
            AutoFormatExpression = "Currency Code (Document)";
            AutoFormatType = 1;
            Caption = 'Base Amount';
            ToolTip = 'Specifies the Base Amount.';
            trigger OnValidate()
            var
                Currency: Record Currency;
            begin
                if "Currency Code (Document)" <> '' then begin
                    Currency.SetLoadFields("Amount Rounding Precision");
                    if not Currency.Get("Currency Code (Document)") then
                        CommissionErrorHelper.ThrowErrorRecordNotFound(Currency.TableCaption(), "Currency Code (Document)");
                    Currency.TestField("Amount Rounding Precision");

                    "Base Amount (LCY)" := Round("Base Amount" / "Currency Factor (Document)", Currency."Amount Rounding Precision");
                end else begin
                    Currency.InitRoundingPrecision();

                    "Base Amount (LCY)" := Round("Base Amount", Currency."Amount Rounding Precision");
                end;
                "Base Amount" := Round("Base Amount", Currency."Amount Rounding Precision");

                Validate("Commission Rate");
            end;
        }
        field(45; "Base Amount (LCY)"; Decimal)
        {
            AutoFormatType = 0;
            Caption = 'Base Amount (LCY)';
            ToolTip = 'Specifies the Base Amount (LCY).';
            trigger OnValidate()
            var
                Currency: Record Currency;
            begin
                Currency.InitRoundingPrecision();
                "Base Amount (LCY)" := Round("Base Amount (LCY)", Currency."Amount Rounding Precision");
                if "Currency Code (Document)" <> '' then begin
                    if not Currency.Get("Currency Code (Document)") then
                        CommissionErrorHelper.ThrowErrorRecordNotFound(Currency.TableCaption(), "Currency Code (Document)");
                    Currency.TestField("Amount Rounding Precision");
                    "Base Amount" := Round("Base Amount (LCY)" * "Currency Factor (Document)", Currency."Amount Rounding Precision");
                end else
                    "Base Amount" := Round("Base Amount (LCY)", Currency."Amount Rounding Precision");

                Validate("Commission Rate");
            end;
        }
        field(50; "Discount Rate"; Decimal)
        {
            AutoFormatType = 0;
            BlankZero = true;
            Caption = 'Discount %';
        }
        field(51; "Discount Amount incl. VAT"; Decimal)
        {
            AutoFormatType = 0;
            Caption = 'Discount Amount incl. VAT';
            ToolTip = 'Specifies the Discount Amount incl. VAT.';
        }
        field(52; "Disc. Amount incl. VAT (LCY)"; Decimal)
        {
            AutoFormatType = 0;
            Caption = 'Disc. Amount incl. VAT (LCY)';
            ToolTip = 'Specifies the Disc. Amount incl. VAT (LCY).';
        }
        field(53; "Original Commission Code 20"; Code[20])
        {
            Caption = 'Original Commission Code';
            Editable = false;
            TableRelation = "Commission";
            ToolTip = 'Specifies the Original Commission Code.';
        }
        field(100; "Commission Entry No."; Integer)
        {
            Caption = 'Commission Entry No.';
            Editable = false;
            TableRelation = CommissionEntry;
            ToolTip = 'Specifies the Commission Entry No.';
        }
        field(101; "Paid on"; Date)
        {
            Caption = 'Paid on';
            ToolTip = 'Specifies the payment date.';
        }
        field(102; Paid; Boolean)
        {
            Caption = 'Paid';
            ToolTip = 'Specifies if the commission was paid.';
            trigger OnValidate()
            var
                CommissionLine: Record CommissionCalculationLine;
            begin
                TestCommissionHeader("Document No.");

                if Indentation = 0 then begin
                    CommissionLine.Reset();
                    CommissionLine.SetRange("Document No.", "Document No.");
                    CommissionLine.SetRange("Source Document Type", "Source Document Type");
                    CommissionLine.SetRange("Source Document No.", "Source Document No.");
                    CommissionLine.SetRange("Attached to Sum Line No.", "Line No.");
                    CommissionLine.SetFilter("Line No.", '<>%1', "Line No.");
                    CommissionLine.ModifyAll(Paid, Paid, true);
                end;
            end;
        }
        field(103; "Agent No."; Code[20])
        {
            Caption = 'Agent No.';
            TableRelation = "BET FN Agent".Code;
            ToolTip = 'Specifies the Agent No.';
        }
        field(104; "No Commission Rate found"; Boolean)
        {
            Caption = 'No Commission % found';
            ToolTip = 'Specifies the No Commission % found.';
        }
        field(105; "Commission Allowed"; Boolean)
        {
            Caption = 'Commission Allowed';
            ToolTip = 'Specifies the Commission Allowed.';
            trigger OnValidate()
            var
                CommissionLine: Record CommissionCalculationLine;
            begin
                //Änderungen auf alle Zeilen zum gleichen Herkunftsbeleg durchführen
                TestCommissionHeader("Document No.");

                //TestField(Indentation);   //nur auf Unterzeilen zu setzen -> sonst unschöne mögliche Effekte bei der Aktualisierung der Beträge der Summenzeile
                if Indentation = 0 then begin
                    CommissionLine.Reset();
                    CommissionLine.SetRange("Document No.", "Document No.");
                    CommissionLine.SetRange("Source Document Type", "Source Document Type");
                    CommissionLine.SetRange("Source Document No.", "Source Document No.");
                    CommissionLine.SetRange("Attached to Sum Line No.", "Line No.");
                    CommissionLine.SetFilter("Line No.", '<>%1', "Line No.");
                    CommissionLine.ModifyAll("Commission Allowed", "Commission Allowed", true);
                    CommissionLine.CalcSums("Commission (Document)", "Commission (LCY)", "Commission (Agent)", "Base Amount", "Base Amount (LCY)");

                    if "Commission Allowed" then begin
                        "Commission (Document)" := CommissionLine."Commission (Document)";
                        "Commission (LCY)" := CommissionLine."Commission (LCY)";
                        "Commission (Agent)" := CommissionLine."Commission (Agent)";
                        "Base Amount" := CommissionLine."Base Amount";
                        "Base Amount (LCY)" := CommissionLine."Base Amount (LCY)";
                    end else begin
                        "Commission (Document)" := 0;
                        "Commission (LCY)" := 0;
                        "Commission (Agent)" := 0;
                        "Base Amount" := 0;
                        "Base Amount (LCY)" := 0;
                    end;

                    if "Base Amount (LCY)" <> 0 then
                        "Commission Rate" := Round(100 * "Commission (LCY)" / "Base Amount (LCY)", 0.00001)
                    else
                        "Commission Rate" := 0;

                end else
                    UpdateSumLine(FieldNo("Commission Allowed"));
            end;
        }
        field(106; "Applies to Document Type"; Enum "Item Ledger Document Type")
        {
            BlankZero = true;
            Caption = 'Applies to Document Type';
            ToolTip = 'Specifies the Applies to Document Type.';
        }
        field(107; "Applies to Document No."; Code[20])
        {
            Caption = 'Attached to Document No.';
            ToolTip = 'Specifies the Applies to Document No.';
            trigger OnLookup()
            var
                CommissionHeader: Record CommissionCalculationHeader;
            begin
                if not CommissionHeader.Get("Document No.") then
                    CommissionErrorHelper.ThrowErrorRecordNotFound(CommissionHeader.TableCaption(), "Document No.");
                if "Applies to Document No." <> '' then
                    ShowAppliedDocument(CommissionHeader);
            end;
        }
        field(108; "Applies to Document Line No."; Integer)
        {
            BlankZero = true;
            Caption = 'Attached to Document Line No.';
            ToolTip = 'Specifies the "Applies to Document Line No.".';
        }
        field(109; "Original Base Amount"; Decimal)
        {
            AutoFormatExpression = "Currency Code (Document)";
            AutoFormatType = 1;
            Caption = 'Original Base Amount';
            Editable = false;
            ToolTip = 'Specifies the Original Base Amount.';
        }
        field(110; "Original Base Amount (LCY)"; Decimal)
        {
            AutoFormatType = 0;
            Caption = 'Original Base Amount (LCY)';
            Editable = false;
            ToolTip = 'Specifies the Original Base Amount (LCY).';
        }
        field(111; "Cash Discount Regarded"; Boolean)
        {
            Caption = 'Cash Discount Regarded';
            ToolTip = 'Specifies the Cash Discount Regarded.';
            trigger OnValidate()
            var
                CommissionLine: Record CommissionCalculationLine;
            begin
                if Indentation = 0 then begin
                    CommissionLine.Reset();
                    CommissionLine.SetRange("Document No.", "Document No.");
                    CommissionLine.SetRange("Source Document Type", "Source Document Type");
                    CommissionLine.SetRange("Source Document No.", "Source Document No.");
                    CommissionLine.SetRange("Attached to Sum Line No.", "Line No.");
                    CommissionLine.SetFilter("Line No.", '<>%1', "Line No.");
                    CommissionLine.ModifyAll("Cash Discount Regarded", "Cash Discount Regarded", true);
                end;
            end;
        }
        field(200; Indentation; Integer)
        {
            Caption = 'Indentation';
            Editable = false;
        }
        field(201; "Attached to Sum Line No."; Integer)
        {
            Caption = 'Attached to Sum Line No.';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Source Document Type", "Source Document No.", "Source Document Line No.")
        {
        }
        key(Key3; "Document No.", Indentation)
        {
            SumIndexFields = "Commission (Agent)";
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        CommissionEntry: Record CommissionEntry;
    begin
        TestCommissionHeader("Document No.");

        if Indentation <> 0 then begin
            if not CommissionEntry.Get("Commission Entry No.") then
                CommissionErrorHelper.ThrowErrorRecordNotFound(CommissionEntry.TableCaption(), "Commission Entry No.");
            CommissionEntry.Validate("Commission captured", false);
            CommissionEntry.Validate("Commission Calculation No.", '');
            CommissionEntry.Validate("Com. Calculation Line No.", 0);
            CommissionEntry.Modify(false);
        end;
    end;

    trigger OnInsert()
    var
        CommissionLine: Record CommissionCalculationLine;
    begin
        CommissionLine.Reset();
        CommissionLine.SetRange("Document No.", "Document No.");
        CommissionLine.SetLoadFields("Line No.");
        if CommissionLine.FindLast() then
            "Line No." := CommissionLine."Line No." + 10000;
    end;

    var
        CommissionErrorHelper: Codeunit CommissionErrorHelper;
        GlobalNoUpdateSumLine: Boolean;

    local procedure GetAgentCurrency(): Code[10]
    var
        CommissionHeader: Record CommissionCalculationHeader;
    begin
        CommissionHeader.SetLoadFields("Currency Code (Agent)");
        if CommissionHeader.Get("Document No.") then
            exit(CommissionHeader."Currency Code (Agent)");
        exit('');
    end;

    local procedure ShowAppliedDocument(CommissionHeader: Record CommissionCalculationHeader)
    begin
        if CommissionHeader.Status = CommissionHeader.Status::"in Invoice/Credit Memo" then
            case "Applies to Document Type" of
                "Applies to Document Type"::"Sales Credit Memo":
                    ShowOpenSalesCreditMemo();
                "Applies to Document Type"::"Purchase Invoice":
                    ShowOpenPurchaseInvoice();
            end;
        if CommissionHeader.Status = CommissionHeader.Status::posted then
            case "Applies to Document Type" of
                "Applies to Document Type"::"Sales Credit Memo":
                    ShowPostedSalesCreditMemo();
                "Applies to Document Type"::"Purchase Invoice":
                    ShowPostedPurchaseInvoice();
            end;
    end;

    local procedure ShowOpenSalesCreditMemo()
    var
        SalesHeader: Record "Sales Header";
        SalesCreditMemo: Page "Sales Credit Memo";
    begin
        if not SalesHeader.Get(SalesHeader."Document Type"::"Credit Memo", "Applies to Document No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(SalesHeader.TableCaption(), "Applies to Document No.");
        Clear(SalesCreditMemo);
        SalesCreditMemo.SetRecord(SalesHeader);
        SalesCreditMemo.Run();
    end;

    local procedure ShowOpenPurchaseInvoice()
    var
        PurchaseHeader: Record "Purchase Header";
        FashionPurchaseInvoice: Page "Purchase Invoice";
    begin
        if not PurchaseHeader.Get(PurchaseHeader."Document Type"::Invoice, "Applies to Document No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(PurchaseHeader.TableCaption(), "Applies to Document No.");
        Clear(FashionPurchaseInvoice);
        FashionPurchaseInvoice.SetRecord(PurchaseHeader);
        FashionPurchaseInvoice.Run();
    end;

    local procedure ShowPostedSalesCreditMemo()
    var
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        PostedSalesCreditMemo: Page "Posted Sales Credit Memo";
    begin
        if not SalesCrMemoHeader.Get("Applies to Document No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(SalesCrMemoHeader.TableCaption(), "Applies to Document No.");
        Clear(PostedSalesCreditMemo);
        PostedSalesCreditMemo.SetRecord(SalesCrMemoHeader);
        PostedSalesCreditMemo.Run();
    end;

    local procedure ShowPostedPurchaseInvoice()
    var
        PurchInvHeader: Record "Purch. Inv. Header";
        PostedPurchaseInvoice: Page "Posted Purchase Invoice";
    begin
        if not PurchInvHeader.Get("Applies to Document No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(PurchInvHeader.TableCaption(), "Applies to Document No.");
        Clear(PostedPurchaseInvoice);
        PostedPurchaseInvoice.SetRecord(PurchInvHeader);
        PostedPurchaseInvoice.Run();
    end;

    local procedure TestCommissionHeader(DocumentNo_P: Code[20])
    var
        CommissionHeader: Record CommissionCalculationHeader;
    begin
        CommissionHeader.SetLoadFields(Status);
        if not CommissionHeader.Get(DocumentNo_P) then
            CommissionErrorHelper.ThrowErrorRecordNotFound(CommissionHeader.TableCaption(), DocumentNo_P);
        CommissionHeader.TestField(Status, CommissionHeader.Status::open);
    end;

    local procedure UpdateSumLine(FieldNo_P: Integer)
    var
        SumComLine: Record CommissionCalculationLine;
    begin
        if GlobalNoUpdateSumLine then
            exit;

        if Indentation = 0 then
            exit;

        SumComLine.ReadIsolation(SumComLine.ReadIsolation::UpdLock);
        if not SumComLine.Get("Document No.", "Attached to Sum Line No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(SumComLine.TableCaption(), "Document No.", "Attached to Sum Line No.");
        case FieldNo_P of
            FieldNo("Commission Rate"):
                UpdateSumLineForCommissionPercent(SumComLine);
            FieldNo("Commission Allowed"):
                UpdateSumLineForCommissionAllowed(SumComLine);
        end;
        UpdateSumLineCommissionPercent(SumComLine);
        SumComLine.Modify(false);
    end;


    local procedure UpdateSumLineForCommissionPercent(var SumComLine: Record CommissionCalculationLine)
    begin
        if not "Commission Allowed" then
            exit;

        SumComLine.Validate("Commission (Document)", SumComLine."Commission (Document)" + ("Commission (Document)" - xRec."Commission (Document)"));
        SumComLine.Validate("Commission (LCY)", SumComLine."Commission (LCY)" + ("Commission (LCY)" - xRec."Commission (LCY)"));
        SumComLine.Validate("Commission (Agent)", SumComLine."Commission (Agent)" + ("Commission (Agent)" - xRec."Commission (Agent)"));
        SumComLine.Validate("Base Amount", SumComLine."Base Amount" + ("Base Amount" - xRec."Base Amount"));
        SumComLine.Validate("Base Amount (LCY)", SumComLine."Base Amount (LCY)" + ("Base Amount (LCY)" - xRec."Base Amount (LCY)"));
    end;

    local procedure UpdateSumLineForCommissionAllowed(var SumComLine: Record CommissionCalculationLine)
    var
        ComLine: Record CommissionCalculationLine;
    begin
        if "Commission Allowed" then begin
            SumComLine.Validate("Commission (Document)", SumComLine."Commission (Document)" + "Commission (Document)");
            SumComLine.Validate("Commission (LCY)", SumComLine."Commission (LCY)" + "Commission (LCY)");
            SumComLine.Validate("Commission (Agent)", SumComLine."Commission (Agent)" + "Commission (Agent)");
            SumComLine.Validate("Base Amount", SumComLine."Base Amount" + "Base Amount");
            SumComLine.Validate("Base Amount (LCY)", SumComLine."Base Amount (LCY)" + "Base Amount (LCY)");

            ComLine.SetRange("Document No.", "Document No.");
            ComLine.SetRange("Attached to Sum Line No.", "Attached to Sum Line No.");
            ComLine.SetRange("Commission Allowed", false);
            ComLine.SetFilter("Line No.", '<>%1', "Line No.");
            SumComLine.Validate("Commission Allowed", ComLine.IsEmpty());
        end else begin
            SumComLine.Validate("Commission (Document)", SumComLine."Commission (Document)" - "Commission (Document)");
            SumComLine.Validate("Commission (LCY)", SumComLine."Commission (LCY)" - "Commission (LCY)");
            SumComLine.Validate("Commission (Agent)", SumComLine."Commission (Agent)" - "Commission (Agent)");
            SumComLine.Validate("Base Amount", SumComLine."Base Amount" - "Base Amount");
            SumComLine.Validate("Base Amount (LCY)", SumComLine."Base Amount (LCY)" - "Base Amount (LCY)");
            SumComLine.Validate("Commission Allowed", false);
        end;
    end;

    local procedure UpdateSumLineCommissionPercent(var SumComLine: Record CommissionCalculationLine)
    begin
        if SumComLine."Base Amount (LCY)" <> 0 then
            SumComLine.Validate("Commission Rate", Round(100 * SumComLine."Commission (LCY)" / SumComLine."Base Amount (LCY)", 0.00001))
        else
            SumComLine.Validate("Commission Rate", 0);
    end;

    /// <summary>
    /// SetNoUpdateSumLine.
    /// </summary>
    /// <param name="NoUpdateSumLine">Boolean.</param>
    procedure SetNoUpdateSumLine(NoUpdateSumLine: Boolean)
    begin
        GlobalNoUpdateSumLine := NoUpdateSumLine;
    end;
}

