/// <summary>
/// [commission]
/// Modules: 
/// </summary>
table 5079328 "BET FN Commission Calcu Ln"
{
    // BEDAV MTH 06.06.14 - Feld "Attached to Sum Line No."
    // BEDAV USC 19.03.15 - Ergänzung in Fkt. UpdateSumLine
    // BEDAV USC 15.10.15 - Anpassungen an neues Farbdatenmodell
    // beterna BL 29.08.2017 - Feld "Applies to Document No." Code10->Code20
    // beterna MTH 07.03.18 - SetNoUpdateSumLine
    //                      - div. Optimierungen
    // beterna USC 13.03.2018 - #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna MTH 02.05.18 Runden der Beträge
    // beterna MTH 24.10.18 Berechnung Basisbetrag, wenn keine Abweichende Belegwährung

    Caption = 'Commission Cslculation Line';
    DrillDownPageId = "BET FN Commission Calcu Lns";
    LookupPageId = "BET FN Commission Calcu Lns";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Commission Calcu Hdr"."No.";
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
            Caption = 'Amount (LCY)';
            ToolTip = 'Specifies the Amount (LCY).';
        }
        field(6; "Amount Including VAT"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Amount Including VAT';
            ToolTip = 'Specifies the Amount Including VAT.';
        }
        field(7; "Amount Including VAT (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Amount Including VAT (LCY)';
            ToolTip = 'Specifies the Amount Including VAT (LCY).';
        }
        field(8; "Discount Amount"; Decimal)
        {
            Caption = 'Discount Amount';
            ToolTip = 'Specifies the Discount Amount.';
        }
        field(9; "Discount Amount (LCY)"; Decimal)
        {
            Caption = 'Discount Amount (LCY)';
            ToolTip = 'Specifies the Discount Amount (LCY).';
        }
        field(10; "Commission %"; Decimal)
        {
            Caption = 'Commission %';
            ToolTip = 'Specifies the Commission %.';
            trigger OnValidate()
            var
                CommissionHeader_LT: Record "BET FN Commission Calcu Hdr";
                Currency_LT: Record Currency;
                CurrencyExchangeRate_LT: Record "Currency Exchange Rate";
            begin
                TestCommissionHeader("Document No.");
                TestField("Cash Discount Regarded", false);

                // beterna MTH 02.05.18...
                Currency_LT.InitRoundingPrecision();
                "Commission (LCY)" := Round(("Base Amount (LCY)" / 100) * "Commission %", Currency_LT."Amount Rounding Precision");

                if "Currency Code (Document)" <> '' then begin
                    Currency_LT.Get("Currency Code (Document)");
                    Currency_LT.TestField("Amount Rounding Precision");
                end;

                "Commission (Document)" := Round(("Base Amount" / 100) * "Commission %", Currency_LT."Amount Rounding Precision");
                //"Commission (LCY)" := ("Base Amount (LCY)" / 100) * "Commission %";
                //"Commission (Document)" := ("Base Amount" / 100) * "Commission %";
                // ...beterna MTH 02.05.18

                CommissionHeader_LT.Get("Document No.");
                if (CommissionHeader_LT."Currency Code (Agent)" <> '') then begin
                    Currency_LT.Get(CommissionHeader_LT."Currency Code (Agent)");
                    Currency_LT.TestField("Amount Rounding Precision");
                    "Commission (Agent)" := Round(
                          CurrencyExchangeRate_LT.ExchangeAmtLCYToFCY("Source Doc. Posting Date",
                                                                      CommissionHeader_LT."Currency Code (Agent)",
                                                                      "Commission (LCY)",
                                                                      "Currency Factor (Agent)"),
                                                                      Currency_LT."Amount Rounding Precision")
                end else
                    "Commission (Agent)" := "Commission (LCY)";

                UpdateSumLine(FieldNo("Commission %"));
            end;
        }
        field(11; "Commission Code"; Code[20])
        {
            Caption = 'Commission Code';
            TableRelation = "BET FN Commission";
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
            AutoFormatType = 1;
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
        field(16; "Original Commission %"; Decimal)
        {
            BlankZero = true;
            Caption = 'Original Commission %';
            Editable = false;
            ToolTip = 'Specifies the Original Commission %.';
        }
        field(17; "Original Commission Code"; Code[10])
        {
            Caption = 'Original Commission Code';
            Editable = false;
            TableRelation = "BET FN Commission";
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
        field(22; "Source Document Type"; Option)
        {
            Caption = 'Source Document Type';
            OptionCaption = ',Sales Invoice,Sales Credit Memo,Purchase Invoice,Purchase Credit Memo';
            OptionMembers = ,"Sales Invoice","Sales Credit Memo","Purchase Invoice","Purchase Credit Memo";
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
            Caption = 'Currency Factor (Agent)';
            DecimalPlaces = 0 : 15;
            MinValue = 0;
            ToolTip = 'Specifies the Currency Factor (Agent).';
        }
        field(28; "Currency Factor (Document)"; Decimal)
        {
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
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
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
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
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
                Currency_LT: Record Currency;
            begin

                // beterna MTH 24.10.18...
                if "Currency Code (Document)" <> '' then begin
                    Currency_LT.Get("Currency Code (Document)");
                    Currency_LT.TestField("Amount Rounding Precision");

                    "Base Amount (LCY)" := Round("Base Amount" / "Currency Factor (Document)", Currency_LT."Amount Rounding Precision");
                end else begin
                    Currency_LT.InitRoundingPrecision();

                    "Base Amount (LCY)" := Round("Base Amount", Currency_LT."Amount Rounding Precision");
                end;
                "Base Amount" := Round("Base Amount", Currency_LT."Amount Rounding Precision");

                // statt:
                // // beterna MTH 02.05.18...
                // if "Currency Code (Document)" <> '' then begin
                //  Currency_LT.Get("Currency Code (Document)");
                //  Currency_LT.TestField("Amount Rounding Precision");
                //
                // end else
                //  Currency_LT.InitRoundingPrecision();
                //
                // "Base Amount" := Round("Base Amount",Currency_LT."Amount Rounding Precision");
                //
                // Currency_LT.InitRoundingPrecision();
                // "Base Amount (LCY)" := Round("Base Amount" / "Currency Factor (Document)",Currency_LT."Amount Rounding Precision");
                // //"Base Amount (LCY)" := "Base Amount" / "Currency Factor (Document)";
                // // ...beterna MTH 02.05.18
                // ...beterna MTH 24.10.18

                Validate("Commission %");
            end;
        }
        field(45; "Base Amount (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Base Amount (LCY)';
            ToolTip = 'Specifies the Base Amount (LCY).';
            trigger OnValidate()
            var
                Currency_LT: Record Currency;
            begin

                // beterna MTH 02.05.18...
                Currency_LT.InitRoundingPrecision();
                "Base Amount (LCY)" := Round("Base Amount (LCY)", Currency_LT."Amount Rounding Precision");
                if "Currency Code (Document)" <> '' then begin
                    Currency_LT.Get("Currency Code (Document)");
                    Currency_LT.TestField("Amount Rounding Precision");

                    // beterna MTH 24.10.18...
                    "Base Amount" := Round("Base Amount (LCY)" * "Currency Factor (Document)", Currency_LT."Amount Rounding Precision");
                end else
                    "Base Amount" := Round("Base Amount (LCY)", Currency_LT."Amount Rounding Precision");
                // statt:
                // end;
                // "Base Amount" := Round("Base Amount (LCY)" * "Currency Factor (Document)",Currency_LT."Amount Rounding Precision");
                // ...beterna MTH 24.10.18

                //"Base Amount" := "Base Amount (LCY)" * "Currency Factor (Document)";
                // ...beterna MTH 02.05.18

                Validate("Commission %");
            end;
        }
        field(50; "Discount %"; Decimal)
        {
            BlankZero = true;
            Caption = 'Discount %';
            Description = 'NL TBL 28.10.13';
        }
        field(51; "Discount Amount incl. VAT"; Decimal)
        {
            Caption = 'Discount Amount incl. VAT';
            Description = 'NL TBL 28.10.13';
            ToolTip = 'Specifies the Discount Amount incl. VAT.';
        }
        field(52; "Disc. Amount incl. VAT (LCY)"; Decimal)
        {
            Caption = 'Disc. Amount incl. VAT (LCY)';
            Description = 'NL TBL 28.10.13';
            ToolTip = 'Specifies the Disc. Amount incl. VAT (LCY).';
        }
        field(100; "Commission Entry No."; Integer)
        {
            Caption = 'Commission Entry No.';
            Editable = false;
            TableRelation = "BET FN Commission Entry";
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
                CommissionLine_LT: Record "BET FN Commission Calcu Ln";
            begin
                TestCommissionHeader("Document No.");

                if Indentation = 0 then begin
                    CommissionLine_LT.Reset();
                    CommissionLine_LT.SetRange("Document No.", "Document No.");
                    CommissionLine_LT.SetRange("Source Document Type", "Source Document Type");
                    CommissionLine_LT.SetRange("Source Document No.", "Source Document No.");
                    CommissionLine_LT.SetRange("Attached to Sum Line No.", "Line No.");
                    CommissionLine_LT.SetFilter("Line No.", '<>%1', "Line No.");
                    CommissionLine_LT.ModifyAll(Paid, Paid);
                end;
            end;
        }
        field(103; "Agent No."; Code[10])
        {
            Caption = 'Agent No.';
            TableRelation = "BET FN Agent".Code;
            ToolTip = 'Specifies the Agent No.';
        }
        field(104; "No Commission % found"; Boolean)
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
                CommissionLine_LT: Record "BET FN Commission Calcu Ln";
            begin
                //Änderungen auf alle Zeilen zum gleichen Herkunftsbeleg durchführen
                TestCommissionHeader("Document No.");

                //TestField(Indentation);   //nur auf Unterzeilen zu setzen -> sonst unschöne mögliche Effekte bei der Aktualisierung der Beträge der Summenzeile
                if Indentation = 0 then begin
                    CommissionLine_LT.Reset();
                    CommissionLine_LT.SetRange("Document No.", "Document No.");
                    CommissionLine_LT.SetRange("Source Document Type", "Source Document Type");
                    CommissionLine_LT.SetRange("Source Document No.", "Source Document No.");
                    CommissionLine_LT.SetRange("Attached to Sum Line No.", "Line No.");
                    CommissionLine_LT.SetFilter("Line No.", '<>%1', "Line No.");
                    CommissionLine_LT.ModifyAll("Commission Allowed", "Commission Allowed");
                    CommissionLine_LT.CalcSums("Commission (Document)", "Commission (LCY)", "Commission (Agent)", "Base Amount", "Base Amount (LCY)");

                    if "Commission Allowed" then begin
                        "Commission (Document)" := CommissionLine_LT."Commission (Document)";
                        "Commission (LCY)" := CommissionLine_LT."Commission (LCY)";
                        "Commission (Agent)" := CommissionLine_LT."Commission (Agent)";
                        "Base Amount" := CommissionLine_LT."Base Amount";
                        "Base Amount (LCY)" := CommissionLine_LT."Base Amount (LCY)";
                    end else begin
                        "Commission (Document)" := 0;
                        "Commission (LCY)" := 0;
                        "Commission (Agent)" := 0;
                        "Base Amount" := 0;
                        "Base Amount (LCY)" := 0;
                    end;

                    if "Base Amount (LCY)" <> 0 then
                        "Commission %" := 100 * "Commission (LCY)" / "Base Amount (LCY)"
                    else
                        "Commission %" := 0;

                end else
                    UpdateSumLine(FieldNo("Commission Allowed"));
            end;
        }
        field(106; "Applies to Document Type"; Option)
        {
            BlankZero = true;
            Caption = 'Applies to Document Type';
            OptionCaption = ' ,Purchase Invoice,Sales Credit Memo,Purchase Credit Memo,Sales Invoice';
            OptionMembers = " ","Purchase Invoice","Sales Credit Memo","Purchase Credit Memo","Sales Invoice";
            ToolTip = 'Specifies the Applies to Document Type.';
        }
        field(107; "Applies to Document No."; Code[20])
        {
            Caption = 'Attached to Document No.';
            Description = 'beterna BL 29.08.2017 Code10->Code20';
            ToolTip = 'Specifies the Applies to Document No.';
            trigger OnLookup()
            var
                CommissionHeader_LT: Record "BET FN Commission Calcu Hdr";
                PurchInvHeader_LT: Record "Purch. Inv. Header";
                PurchaseHeader_LT: Record "Purchase Header";
                SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
                SalesHeader_LT: Record "Sales Header";
                PostedPurchaseInvoice_LP: Page "Posted Purchase Invoice";
                PostedSalesCreditMemo_LP: Page "Posted Sales Credit Memo";
                FashionPurchaseInvoice_LP: Page "Purchase Invoice";
                SalesCreditMemo_LP: Page "Sales Credit Memo";
            begin
                CommissionHeader_LT.Get("Document No.");
                if "Applies to Document No." <> '' then begin
                    if CommissionHeader_LT.Status = CommissionHeader_LT.Status::"in Invoice/Credit Memo" then
                        case "Applies to Document Type" of
                            "Applies to Document Type"::"Sales Credit Memo":
                                begin
                                    SalesHeader_LT.Get(SalesHeader_LT."Document Type"::"Credit Memo", "Applies to Document No.");
                                    Clear(SalesCreditMemo_LP);
                                    SalesCreditMemo_LP.SetRecord(SalesHeader_LT);
                                    SalesCreditMemo_LP.Run();
                                end;
                            "Applies to Document Type"::"Purchase Invoice":
                                begin
                                    PurchaseHeader_LT.Get(PurchaseHeader_LT."Document Type"::Invoice, "Applies to Document No.");
                                    Clear(FashionPurchaseInvoice_LP);
                                    FashionPurchaseInvoice_LP.SetRecord(PurchaseHeader_LT);
                                    FashionPurchaseInvoice_LP.Run();
                                end;
                        end;
                    if CommissionHeader_LT.Status > CommissionHeader_LT.Status::"in Invoice/Credit Memo" then
                        case "Applies to Document Type" of
                            "Applies to Document Type"::"Sales Credit Memo":
                                begin
                                    SalesCrMemoHeader_LT.Get("Applies to Document No.");
                                    Clear(PostedSalesCreditMemo_LP);
                                    PostedSalesCreditMemo_LP.SetRecord(SalesCrMemoHeader_LT);
                                    PostedSalesCreditMemo_LP.Run();
                                end;
                            "Applies to Document Type"::"Purchase Invoice":
                                begin
                                    PurchInvHeader_LT.Get("Applies to Document No.");
                                    Clear(PostedPurchaseInvoice_LP);
                                    PostedPurchaseInvoice_LP.SetRecord(PurchInvHeader_LT);
                                    PostedPurchaseInvoice_LP.Run();
                                end;
                        end;
                end;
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
            AutoFormatType = 1;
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
                CommissionLine_LT: Record "BET FN Commission Calcu Ln";
            begin
                if Indentation = 0 then begin
                    CommissionLine_LT.Reset();
                    CommissionLine_LT.SetRange("Document No.", "Document No.");
                    CommissionLine_LT.SetRange("Source Document Type", "Source Document Type");
                    CommissionLine_LT.SetRange("Source Document No.", "Source Document No.");
                    CommissionLine_LT.SetRange("Attached to Sum Line No.", "Line No.");
                    CommissionLine_LT.SetFilter("Line No.", '<>%1', "Line No.");
                    CommissionLine_LT.ModifyAll("Cash Discount Regarded", "Cash Discount Regarded");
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
            IncludedFields = "Commission (Agent)";
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        CommissionEntry_LT: Record "BET FN Commission Entry";
    begin
        TestCommissionHeader("Document No.");

        if Indentation <> 0 then begin
            CommissionEntry_LT.Get("Commission Entry No.");
            CommissionEntry_LT."Commission captured" := false;
            CommissionEntry_LT."Commission Calculation No." := '';
            CommissionEntry_LT."Com. Calculation Line No." := 0;
            CommissionEntry_LT.Modify();
        end;
    end;

    trigger OnInsert()
    var
        CommissionLine_LT: Record "BET FN Commission Calcu Ln";
    begin
        CommissionLine_LT.Reset();
        CommissionLine_LT.SetRange("Document No.", "Document No.");
        if CommissionLine_LT.FindLast() then;
        "Line No." := CommissionLine_LT."Line No." + 10000;
    end;

    var
        NoUpdateSumLine_G: Boolean;

    /// <summary>
    /// GetAgentCurrency.
    /// </summary>
    /// <returns>Return value of type Code[10].</returns>
    procedure GetAgentCurrency(): Code[10]
    var
        CommissionHeader_LT: Record "BET FN Commission Calcu Hdr";
    begin
        if CommissionHeader_LT.Get("Document No.") then
            exit(CommissionHeader_LT."Currency Code (Agent)");
        exit('');
    end;

    /// <summary>
    /// TestCommissionHeader.
    /// </summary>
    /// <param name="DocumentNo_P">Code[20].</param>
    procedure TestCommissionHeader(DocumentNo_P: Code[20])
    var
        CommissionHeader_LT: Record "BET FN Commission Calcu Hdr";
    begin
        CommissionHeader_LT.LockTable();
        CommissionHeader_LT.Get(DocumentNo_P);
        CommissionHeader_LT.TestField(Status, CommissionHeader_LT.Status::open);
    end;

    local procedure UpdateSumLine(FieldNo_P: Integer)
    var
        ComLine_LT: Record "BET FN Commission Calcu Ln";
        SumComLine_LT: Record "BET FN Commission Calcu Ln";
    begin

        if NoUpdateSumLine_G then
            exit;

        if Indentation = 0 then
            exit;

        SumComLine_LT.Get("Document No.", "Attached to Sum Line No.");
        case FieldNo_P of
            FieldNo("Commission %"):
                if "Commission Allowed" then begin
                    SumComLine_LT."Commission (Document)" := SumComLine_LT."Commission (Document)" + ("Commission (Document)" - xRec."Commission (Document)");
                    SumComLine_LT."Commission (LCY)" := SumComLine_LT."Commission (LCY)" + ("Commission (LCY)" - xRec."Commission (LCY)");
                    SumComLine_LT."Commission (Agent)" := SumComLine_LT."Commission (Agent)" + ("Commission (Agent)" - xRec."Commission (Agent)");
                    ;
                    SumComLine_LT."Base Amount" := SumComLine_LT."Base Amount" + ("Base Amount" - xRec."Base Amount");
                    SumComLine_LT."Base Amount (LCY)" := SumComLine_LT."Base Amount (LCY)" + ("Base Amount (LCY)" - xRec."Base Amount (LCY)");
                end;
            FieldNo("Commission Allowed"):
                if "Commission Allowed" then begin
                    SumComLine_LT."Commission (Document)" := SumComLine_LT."Commission (Document)" + "Commission (Document)";
                    SumComLine_LT."Commission (LCY)" := SumComLine_LT."Commission (LCY)" + "Commission (LCY)";
                    SumComLine_LT."Commission (Agent)" := SumComLine_LT."Commission (Agent)" + "Commission (Agent)";
                    SumComLine_LT."Base Amount" := SumComLine_LT."Base Amount" + "Base Amount";
                    SumComLine_LT."Base Amount (LCY)" := SumComLine_LT."Base Amount (LCY)" + "Base Amount (LCY)";

                    ComLine_LT.Reset();
                    ComLine_LT.SetRange("Document No.", "Document No.");
                    ComLine_LT.SetRange("Attached to Sum Line No.", "Attached to Sum Line No.");
                    ComLine_LT.SetRange("Commission Allowed", false);
                    ComLine_LT.SetFilter("Line No.", '<>%1', "Line No.");
                    SumComLine_LT."Commission Allowed" := ComLine_LT.IsEmpty();
                end else begin
                    SumComLine_LT."Commission (Document)" := SumComLine_LT."Commission (Document)" - "Commission (Document)";
                    SumComLine_LT."Commission (LCY)" := SumComLine_LT."Commission (LCY)" - "Commission (LCY)";
                    SumComLine_LT."Commission (Agent)" := SumComLine_LT."Commission (Agent)" - "Commission (Agent)";
                    SumComLine_LT."Base Amount" := SumComLine_LT."Base Amount" - "Base Amount";
                    SumComLine_LT."Base Amount (LCY)" := SumComLine_LT."Base Amount (LCY)" - "Base Amount (LCY)";
                    SumComLine_LT."Commission Allowed" := false;
                end;
        end;
        if SumComLine_LT."Base Amount (LCY)" <> 0 then
            SumComLine_LT."Commission %" := 100 * SumComLine_LT."Commission (LCY)" / SumComLine_LT."Base Amount (LCY)"
        else
            SumComLine_LT."Commission %" := 0;
        SumComLine_LT.Modify();
    end;

    /// <summary>
    /// SetNoUpdateSumLine.
    /// </summary>
    /// <param name="NoUpdateSumLine_P">Boolean.</param>
    procedure SetNoUpdateSumLine(NoUpdateSumLine_P: Boolean)
    begin
        // beterna MTH 07.03.18
        NoUpdateSumLine_G := NoUpdateSumLine_P;
    end;
}

