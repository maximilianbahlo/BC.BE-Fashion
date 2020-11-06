/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079435 "Sales Header Ext" extends "Sales Header"
{
    // Fashion Keys:
    // key(Key10; Status, "Shipment Date", "Responsibility Center")
    // {
    // }
    // key(Key11; "Document Date")
    // {
    // }
    // key(Key12; "Shipment Date", Status, "Location Code", "Responsibility Center")
    // {
    // }

    // Fashion Keys:  Document Type,Shipment Date
    //                Attached to Block Order No.
    // 
    // Fashion BC, EDI, FK, IC, KBS, PROV, WHS
    // 
    // BEDAV SF 17.04.15 PostMarkedDocuments (Für Rechnung und Gutschriften im Stapel)
    // BEDAV SF 22.04.15 new fkt. ErrorIfSalesLinesExist + Anp. Validate "Order Type (variable)"
    // BEDAV LT 27.04.15 Field 5079493
    // BEDAV USC 29.04.15 DIM vom Lagerort
    // BEDAV SF 04.05.15 new fkt. IsReorder
    // BEDAV USC 24.07.15 neue Fkt. SetIsCalledFromSalesPrice_FN (Fehler ID 446)
    // BEDAV LT 25.08.15 Caption Field 5407541
    // BEDAV USC 26.10.15 Anpssung an neues Farbdatenmodell
    // BEDAV FL 23.02.16 Fkt. CheckSalesInvoiceOrCRMemoItemWithoutShipment_FN, Verw. in C80
    // BEDAV SF 26.02.16 new fields 5407699..5407700 Frachtkosten
    // BEDAV TK 08.03.16 neuer Index "Status,Shipment Date,Responsibility Center"
    // BEDAV SF 15.03.16 5407680 Vorauszahlung   , Feld Compress Prepayment --> initValue von true auf False
    // BEDAV FL 04.04.16 Shipping Agent /-service vom Lagerort bei Reklamationen / Gutschriften für Label Druck
    // BEDAV CZ 24.05.16 EDI Felder 5079440..5079446 entfernt
    // BEDAV BL 26.05.2016 Feld 5079442 "PRICAT Catalog" wieder eingefügt
    // BEDAV DAN 17.10.16 #679 Beachten Serviceartikel für Anpassung BEDAV FL 23.02.16
    // BEDAV FD 26.01.17 Field 5407705 Customer Block Reason Code und Vererbung aus Sell-To und Bill-To Customer
    //                   Field 5407706 Customer Block Reason Description
    // Fashion BEDAV TJ 13.02.17 new field 5232604 / Anp. Fkt. CheckSalesInvoiceOrCRMemoItemWithoutShipment_FN
    // beterna YB 04.09.17 "Ship-to Country/Region Code" wird befüllt vom Customer
    // beterna DAN 28.09.17 #1011 Anpassung Identnummern in GetLastScanInformation_FN
    // beterna MTH 08.03.18 - Anp. RecreateSalesLines -> Provisionszeilen
    //                      - Zurücksetzen Abrechnungbeleg als Event
    // beterna SFI 06.07.18 Lieferadressen immer Aktualisieren, nicht an Bedingungen knüpfen
    // beterna MTH 25.07.18 KBS Feld 5407832"Comp. Prov. Document No."
    // beterna TK 13.06.19 #970 Caption von Lieferantenkondition auf Kundenkondition geändert
    //                          Diescount % Felder auf 1:2 und Gesamtrabatt % auf 1:5 geändert
    // beterna KWE 26.07.2019 - Fkt. "CalculateReduce_FN", "SetNoStyle_FN", "SetShipDateStyle_FN",
    //                          "GetLastScanInformation_FN", "InsertSalesLineFromItemNo2_FN",
    //                          "PostMarkedDocuments_FN", "IsReorder_FN", "CheckSalesInvoiceOrCRMemoItemWithoutShipment_FN",
    //                          "UpdatePmtDiscDate_FN", "ErrorIfSalesLinesExist_FN" in COD5079400 ausgelagert
    // beterna CLI 12.08.2019 - Merge BC140RTM auf BC140CU2
    // beterna KWE 20.08.2019 - OnDelete() in COD5407803 ausgelagert
    //                        - Promised Delivery Date - OnValidate(), Ship-to Country/Region Code - OnValidate(),
    //                          Document Date - OnValidate(), Shipment Method Code - OnValidate(), Order Date - OnValidate(),
    //                          Ship-to Code - OnValidate(), Due Date - OnValidate(), Shipment Date - OnValidate(),
    //                          Payment Terms Code - OnValidate() in COD5407803 ausgelagert
    //                        - Events "OnValidatePaymentTermsCodeOnBeforeValidateDueDate_FN"
    //                                 "OnValidatePaymentTermsCodeOnBeforeValidateDueDateWhenEmpty_FN" angelegt
    // beterna KWE 07.01.2020 - Events aus bc15cu2 übernommen

    fields
    {
        field(5079200; "Allocation Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Allocation Document';
        }
        field(5079241; "Block Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Block Order';

            trigger OnValidate()
            var
                SalesLine_LT: Record "Sales Line";
            begin
                SalesLine_LT.Reset();
                SalesLine_LT.SetRange("Document Type", "Document Type");
                SalesLine_LT.SetRange("Document No.", "No.");
                SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                if SalesLine_LT.Find('-') then
                    repeat
                        if "Block Order" then
                            SalesLine_LT."Block Order Quantity" := SalesLine_LT.Quantity
                        else
                            SalesLine_LT."Block Order Quantity" := 0;
                        SalesLine_LT.Modify();
                    until SalesLine_LT.Next() = 0;

                SalesLine_LT.Reset();
                SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
                SalesLine_LT.SetRange("Document Type", "Document Type");
                SalesLine_LT.SetRange("Document No.", "No.");
                if not SalesLine_LT.IsEmpty() then
                    SalesLine_LT.ModifyAll("Block Order", "Block Order");
            end;
        }
        field(5079242; "Attached to Block Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Block Order No.';
            TableRelation = "Sales Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(5079243; "Only One Shipment allowed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Only One Shipment allowed';
        }
        field(5079244; "Invoice Copies"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Invoice Copies';
        }
        field(5079245; "Transfer Customer"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Customer';

            trigger OnValidate()
            var
                SalesLine_LT: Record "Sales Line";
                InnercompanyPostingMgt_LC: Codeunit "Innercompany Posting Mgt.";
            begin
                if CurrFieldNo = FieldNo("Transfer Customer") then
                    if not "Transfer Customer" then
                        Validate("Transfer Cust. Location Code", '');

                InnercompanyPostingMgt_LC.SetIsInnerCompanyPostingOnSalesLine(Rec, SalesLine_LT, 0); //Fashion BEDAV TJ 15.02.17
            end;
        }
        field(5079246; "Transfer Cust. Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Cust. Location Code';
            TableRelation = Location WHERE("Use As In-Transit" = CONST(false));

            trigger OnValidate()
            var
                SalesLine_LT: Record "Sales Line";
                InnercompanyPostingMgt_LC: Codeunit "Innercompany Posting Mgt.";
            begin
                if CurrFieldNo = FieldNo("Transfer Cust. Location Code") then
                    Validate("Transfer Customer", "Transfer Cust. Location Code" <> '');

                InnercompanyPostingMgt_LC.SetIsInnerCompanyPostingOnSalesLine(Rec, SalesLine_LT, 0); //Fashion BEDAV TJ 15.02.17
            end;
        }
        field(5079255; "Supplier Condition"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Condition';
            TableRelation = "Supplier Condition".Code WHERE(Type = CONST(Customer),
                                                             "Source No." = FIELD("Sell-to Customer No."));

            trigger OnValidate()
            var
                SupplierCondition_LT: Record "Supplier Condition";
                SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
            begin
                if "Supplier Condition" = '' then begin
                    Validate("Payment Terms Code", '');
                    Validate("Valuta Days", 0);
                    Validate("Due Date", 0D);
                    "Discount Type" := SupplierCondition_LT."Reducing Type";
                    "1. Discount %" := 0;
                    "2. Discount %" := 0;
                    "3. Discount %" := 0;
                    "4. Discount %" := 0;
                    "5. Discount %" := 0;
                    "Whole Discount %" := 0;
                    SalesHeaderFunctions_LC.CalculateReduce_FN(Rec);
                    Validate("Sell-to Customer No.");
                end else
                    if SupplierCondition_LT.Get(SupplierCondition_LT.Type::Customer, "Sell-to Customer No.", "Supplier Condition") then begin
                        if SupplierCondition_LT."Payment Terms Code" <> '' then   // BEDAV USC 17.07.14
                            Validate("Payment Terms Code", SupplierCondition_LT."Payment Terms Code");
                        if SupplierCondition_LT."Valuta Days" <> 0 then   // BEDAV USC 17.07.14
                            Validate("Valuta Days", SupplierCondition_LT."Valuta Days");
                        if SupplierCondition_LT."Fixed Due Date" <> 0D then
                            Validate("Due Date", SupplierCondition_LT."Fixed Due Date");
                        if SupplierCondition_LT.Season <> '' then
                            Validate("Order Season", SupplierCondition_LT.Season);
                        if SupplierCondition_LT."Def. Order Type (fix)" <> 0 then
                            Validate("Order Type (fix)", SupplierCondition_LT."Def. Order Type (fix)");
                        "Discount Type" := SupplierCondition_LT."Reducing Type";
                        "1. Discount %" := SupplierCondition_LT."1. Reduce %";
                        "2. Discount %" := SupplierCondition_LT."2. Reduce %";
                        "3. Discount %" := SupplierCondition_LT."3. Reduce %";
                        "4. Discount %" := SupplierCondition_LT."4. Reduce %";
                        "5. Discount %" := SupplierCondition_LT."5. Reduce %";
                        "Whole Discount %" := SupplierCondition_LT."Whole Reduce %";
                        SalesHeaderFunctions_LC.CalculateReduce_FN(Rec);
                    end;
            end;
        }
        field(5079256; "Order Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Season Code';
            TableRelation = Season;

            trigger OnValidate()
            begin
                UpdateSalesLines(FieldCaption("Order Season"), false);
            end;
        }
        field(5079257; "Discount Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Discount Type';
            InitValue = "Chain Discount";
            OptionCaption = 'Addition,Chain Discount';
            OptionMembers = Addition,"Chain Discount";

            trigger OnValidate()
            var
                SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
            begin
                SalesHeaderFunctions_LC.CalculateReduce_FN(Rec);
            end;
        }
        field(5079258; "1. Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '1. Discount %';
            DecimalPlaces = 1 : 2;

            trigger OnValidate()
            var
                SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
            begin
                SalesHeaderFunctions_LC.CalculateReduce_FN(Rec);
            end;
        }
        field(5079259; "2. Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '2. Discount %';
            DecimalPlaces = 1 : 2;

            trigger OnValidate()
            var
                SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
            begin
                SalesHeaderFunctions_LC.CalculateReduce_FN(Rec);
            end;
        }
        field(5079260; "3. Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '3. Discount %';
            DecimalPlaces = 1 : 2;

            trigger OnValidate()
            var
                SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
            begin
                SalesHeaderFunctions_LC.CalculateReduce_FN(Rec);
            end;
        }
        field(5079261; "4. Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '4. Discount %';
            DecimalPlaces = 1 : 2;

            trigger OnValidate()
            var
                SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
            begin
                SalesHeaderFunctions_LC.CalculateReduce_FN(Rec);
            end;
        }
        field(5079262; "5. Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '5. Discount %';
            DecimalPlaces = 1 : 2;

            trigger OnValidate()
            var
                SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
            begin
                SalesHeaderFunctions_LC.CalculateReduce_FN(Rec);
            end;
        }
        field(5079263; "Whole Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Whole Discount %';
            DecimalPlaces = 1 : 5;

            trigger OnValidate()
            begin
                UpdateSalesLines(FieldCaption("Whole Discount %"), false);
            end;
        }
        field(5079264; "Valuta Days"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Valuta Days';

            trigger OnValidate()
            var
                MaximumValutaDaysErr: Label 'The maximum for valuta days is 365.';
            begin
                if "Valuta Days" > 365 then
                    Error(MaximumValutaDaysErr);

                if "Document Type" = "Document Type"::Order then begin
                    if CurrFieldNo = FieldNo("Valuta Days") then
                        TestField("Shipment Date");

                    if ("Shipment Date" <> 0D) and ("Valuta Days" <> 0) then
                        Validate("Valuta Date", "Shipment Date" + "Valuta Days")
                    else
                        Validate("Valuta Date", 0D);
                end else begin
                    if CurrFieldNo = FieldNo("Valuta Days") then
                        TestField("Document Date");

                    if ("Document Date" <> 0D) and ("Valuta Days" <> 0) then
                        Validate("Valuta Date", "Document Date" + "Valuta Days")
                    else
                        Validate("Valuta Date", 0D);
                end;
            end;
        }
        field(5079265; "Valuta Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Valuta Date';

            trigger OnValidate()
            begin
                if "Document Type" = "Document Type"::Order then begin
                    if CurrFieldNo = FieldNo("Valuta Date") then
                        TestField("Shipment Date");

                    if ("Shipment Date" <> 0D) and ("Valuta Date" <> 0D) then
                        "Valuta Days" := "Valuta Date" - "Shipment Date"
                    else
                        "Valuta Days" := 0;
                end else begin
                    if CurrFieldNo = FieldNo("Valuta Date") then
                        TestField("Document Date");

                    if ("Document Date" <> 0D) and ("Valuta Date" <> 0D) then
                        "Valuta Days" := "Valuta Date" - "Document Date"
                    else
                        "Valuta Days" := 0;
                end;

                Validate("Payment Terms Code");
            end;
        }
        field(5079270; "Order Type (variable)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            TableRelation = "Order Type".Code WHERE(Type = CONST(Sale));

            trigger OnValidate()
            var
                OrderType_LT: Record "Order Type";
                SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
                OrderTypeRequiresInventoryCheckErr: Label 'The change was prevented because the order type %1 requires an inventory check.\\Changes in an order type without inventory check are allowed.', Comment = '%1';
            begin
                // BEDAV SF 22.04.15...
                if xRec."Order Type (variable)" <> "Order Type (variable)" then
                    if "Order Type (variable)" <> '' then begin
                        OrderType_LT.Get(OrderType_LT.Type::Sale, "Order Type (variable)");
                        if OrderType_LT."Check Availability" then
                            SalesHeaderFunctions_LC.ErrorIfSalesLinesExist_FN(Rec, FieldCaption("Order Type (variable)"), StrSubstNo(OrderTypeRequiresInventoryCheckErr, "Order Type (variable)"));
                    end else
                        SalesHeaderFunctions_LC.ErrorIfSalesLinesExist_FN(Rec, FieldCaption("Order Type (variable)"), StrSubstNo(OrderTypeRequiresInventoryCheckErr, "Order Type (variable)"));
                // ...BEDAV SF 22.04.15

                UpdateSalesLines(FieldCaption("Order Type (variable)"), false);
            end;
        }
        field(5079360; "Created from Commission"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Created from Commission';
        }
        field(5079361; "Agent No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            TableRelation = Agent;

            trigger OnValidate()
            begin
                TestStatusOpen();
                UpdateSalesLines(FieldCaption("Agent No."), false);
            end;
        }
        field(5079362; "Option Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Option Order';

            trigger OnValidate()
            begin
                UpdateSalesLines(FieldCaption("Option Order"), false);
            end;
        }
        field(5079363; "Option Order End Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Option Order End Date';

            trigger OnValidate()
            begin
                UpdateSalesLines(FieldCaption("Option Order End Date"), false);
            end;
        }
        field(5079364; "Customer Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Type';
            OptionCaption = 'Whole Sale Customer,Retail Customer,Agent,Sub Agent,Licence Partner,Franchise Partner';
            OptionMembers = "Whole Sale Customer","Retail Customer",Agent,"Sub Agent","Licence Partner","Franchise Partner";

            trigger OnValidate()
            begin
                UpdateSalesLines(FieldCaption("Customer Type"), false);
            end;
        }
        field(5079365; "Business Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Business Type';
            Editable = false;
            OptionCaption = 'Whole Sale,Retail';
            OptionMembers = "Whole Sale",Retail;

            trigger OnValidate()
            begin
                UpdateSalesLines(FieldCaption("Business Type"), false);
            end;
        }
        field(5079366; "Order Type (fix)"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (fix)';
            OptionCaption = ' ,Preorder,Immediatly Order,Sample,Special';
            OptionMembers = " ",Preorder,"Immediatly Order",Sample,Special;

            trigger OnValidate()
            begin
                UpdateSalesLines(FieldCaption("Order Type (fix)"), false);
            end;
        }
        field(5079376; Priority; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Priority';

            trigger OnValidate()
            var
                SalesLine_LT: Record "Sales Line";
            begin
                SalesLine_LT.Reset();
                SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
                SalesLine_LT.SetRange("Document Type", "Document Type");
                SalesLine_LT.SetRange("Document No.", "No.");
                if not SalesLine_LT.IsEmpty() then
                    SalesLine_LT.ModifyAll(Priority, Priority);
            end;
        }
        field(5079381; "Order Quantity"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Sales Line".Quantity WHERE("Document Type" = FIELD("Document Type"),
                                                           "Document No." = FIELD("No.")));
            Caption = 'Order Quantity';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079382; "Outstanding Order Quantity"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Sales Line"."Outstanding Quantity" WHERE("Document Type" = FIELD("Document Type"),
                                                                         "Document No." = FIELD("No.")));
            Caption = 'Outstanding Order Quantity';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079383; "Order Amount"; Decimal)
        {

            CalcFormula = Sum ("Sales Line".Amount WHERE("Document Type" = FIELD("Document Type"),
                                                         "Document No." = FIELD("No.")));
            Caption = 'Order Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079384; "Net Outstanding Order Amount"; Decimal)
        {

            CalcFormula = Sum ("Sales Line"."Net Outstanding Amount" WHERE("Document Type" = FIELD("Document Type"),
                                                                           "Document No." = FIELD("No.")));
            Caption = 'Net Outstanding Order Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079385; "Outstanding Qty. (Base)"; Decimal)
        {

            CalcFormula = Sum ("Sales Line"."Outstanding Qty. (Base)" WHERE("Document Type" = FIELD("Document Type"),
                                                                            "Document No." = FIELD("No."),
                                                                            "Location Code" = FIELD("Location Filter")));
            Caption = 'Outstanding Qty. (Base)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079386; "Outstanding Amt.incl. VAT(LCY)"; Decimal)
        {

            AutoFormatType = 1;
            CalcFormula = Sum ("Sales Line"."Outstanding Amount (LCY)" WHERE("Document Type" = FIELD("Document Type"),
                                                                             "Document No." = FIELD("No.")));
            Caption = 'Outstanding Amt.incl. VAT(LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079387; "Amount to invoice incl VAT"; Decimal)
        {

            CalcFormula = Sum ("Sales Line".Amount WHERE("Document Type" = FIELD("Document Type"),
                                                         "Document No." = FIELD("No."),
                                                         "Location Code" = FIELD("Location Filter")));
            Caption = 'Amount to invoice incl VAT';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079388; "Amount to invoice inc VAT(LCY)"; Decimal)
        {

            CalcFormula = Sum ("Sales Line".Amount WHERE("Document Type" = FIELD("Document Type"),
                                                         "Document No." = FIELD("No."),
                                                         "Location Code" = FIELD("Location Filter")));
            Caption = 'Amount to invoice inc VAT(LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079389; "Collective Delivery"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Collective Delivery';
            Description = 'FN WHS';
        }
        field(5079442; "PRICAT Catalog"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'PRICAT Catalog';
            Description = 'FN EDI';
        }
        field(5079447; "Substitute Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Substitute Order';
        }
        field(5079448; "From Return Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'From Return Order';
            TableRelation = "Sales Header"."No." WHERE("Document Type" = CONST("Return Order"),
                                                        "No." = FIELD("From Return Order No."));
        }
        field(5079449; "Last Modification User ID"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification User ID';
            Editable = false;
        }
        field(5079450; "Last Modification Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification Date';
            Editable = false;
        }
        field(5079451; "Last Modification Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification Time';
            Editable = false;
        }
        field(5079452; "Deleted manually"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Deleted manually';
        }
        field(5079453; "Cust. Comment"; Boolean)
        {

            CalcFormula = Exist ("Comment Line" WHERE("Table Name" = CONST(Customer),
                                                      "No." = FIELD("Sell-to Customer No.")));
            Caption = 'Comment';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079490; "Payment Terms Description"; Text[100])
        {

            CalcFormula = Lookup ("Payment Terms".Description WHERE(Code = FIELD("Payment Terms Code")));
            Caption = 'Payment Terms Description';
            Description = 'FN USC 30.07.14';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079491; "Shipment Method Description"; Text[100])
        {

            CalcFormula = Lookup ("Shipment Method".Description WHERE(Code = FIELD("Shipment Method Code")));
            Caption = 'Shipment Method Description';
            Description = 'FN USC 30.07.14';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079492; "Payment Method Description"; Text[100])
        {

            CalcFormula = Lookup ("Payment Method".Description WHERE(Code = FIELD("Payment Method Code")));
            Caption = 'Payment Method Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079493; "Per Order one Whs.Shipment"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Per Order one Whs.Shipment';
            Description = 'FN LT 27.04.15';
        }
        field(5232600; "IC Source Company"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source Company';
            Description = 'FN IC';
            Editable = false;
            TableRelation = Company;
        }
        field(5232601; "IC Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source Subtype';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232602; "IC Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source No.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232603; "IC Transaction No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Transaction No.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232604; "Transfer Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Order No.';
            Description = 'FN BEDAV TJ 13.02.17';
            TableRelation = "Transfer Header";
        }
        field(5232650; DontPostFashWhsePostingInC80; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'DontPostFashWhsePostingInC80';
            Description = 'FN WHS, NUR INTERN temp. füllen, analog Ship, Invoice Felder';
        }
        field(5232720; "Last Tracking ID"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Tracking ID';
            Description = 'FN SAL';
        }
        field(5407541; "Webshop Channel Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Channel Code';
            Description = 'FN BE.Commerce';
            NotBlank = true;
            TableRelation = "Webshop Channel".Code;
        }
        field(5407680; "Prepayment for Whse.Shipm."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Prepayment for Whse. Shipm.';
            Description = 'FN SF 15.03.16';
            Editable = false;
        }
        field(5407699; "Need Freight Cost Check"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Need Freight Cost Check';
            Description = 'FN FK SF 26.02.16';
            Editable = false;
        }
        field(5407700; "Freight Cost Checked"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Freight Cost Checked';
            Description = 'FN FK SF 26.02.16';

            trigger OnValidate()
            var
                WasSetToMsg: Label '%1 and %2 was set to Date %3.', Comment = '%1, %2, %3';
            begin
                if "Freight Cost Checked" then
                    TestField("Need Freight Cost Check");

                if "Freight Cost Checked" then begin
                    Validate("Posting Date", WorkDate());
                    Validate("Document Date", WorkDate());
                    Message(WasSetToMsg, FieldCaption("Posting Date"), FieldCaption("Document Date"), Format(WorkDate()));
                end;
            end;
        }
        field(5407701; "Freight Cost From Shop"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Freight Cost From Shop';
            Description = 'FN FK SF 01.03.16';
        }
        field(5407702; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Description = 'FN CZ 12.04.16';
        }
        field(5407703; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Description = 'FN CZ 12.04.16';
        }
        field(5407704; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Description = 'FN CZ 12.04.16';
        }
        field(5407705; "Customer Block Reason Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Block Reason Code';
            Description = 'FN FD 26.01.17';
            TableRelation = "Customer Block Reason";
        }
        field(5407706; "Customer Block Reason Descript"; Text[50])
        {

            CalcFormula = Lookup ("Customer Block Reason".Description WHERE(Code = FIELD("Customer Block Reason Code")));
            Caption = 'Customer Block Reason Description';
            Description = 'FN FD 26.01.17';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407832; "Comp. Prov. Document No."; Code[20])
        {

            Caption = 'Comp. Document No.';
            DataClassification = CustomerContent;
            Description = 'FN KBS beterna MTH 25.07.18';
            TableRelation = "Component Providing Header"."No.";
        }
    }
}
