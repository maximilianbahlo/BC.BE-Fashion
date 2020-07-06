tableextension 5232570 "Purchase Header Ext" extends "Purchase Header"
{
    // Fashion Keys:
    // key(Key10; "Document Type", "Expected Receipt Date")
    // {
    // }
    // key(Key11; "Attached to Order")
    // {
    // }
    // key(Key12; "Replenishment No.", "Buy-from Vendor No.", "Location Code", "Document Type")
    // {
    // }
    // key(Key13; "Order Proposal No.")
    // {
    // }
    // key(Key14; "Source No.", "Source Type", "Source Subtype")
    // {
    //     MaintainSIFTIndex = false;
    // }

    // Fashion Keys:     Document Type,Expected Receipt Date
    //                   Attached to Order
    //                   Replenishment No.,Buy-from Vendor No.,Location Code,Document Type  => FN NOS
    // 
    // Fashion DISTR,EDI,IC,KBS,NOS,OV,PK,PROV,SM,WHS
    // 
    // BEDAV USC 29.04.15 DIM vom Lagerort
    // BEDAV USC "Total Discount %" Editable => NO
    // BEDAV FG 30.06.15 Aktualisierung Verteiler Fkt. "CreateDistribHeader_FN"
    // BEDAV MTH 13.07.15 Filialverteiler nur bei Freigegebener Bestellung
    // BEDAV MTH 21.07.15 Fkt. CreateDistribHeader_FN verschoben in CU5079320 CreateDistribHeaderFromPurchOrder
    // BEDAV USC 24.07.15 neue Fkt. SetIsCalledFromPurchasePrice_FN (Fehler ID 447)
    // BEDAV MTH 07.08.15  - Anp. OrderSplit
    //                     - Neue Felder
    //                     - 5079455 "Shipping Country/Region Code"
    //                     - 5079456 "Exit Point"
    // BEDAV TK 02.09.2015 Ticket 433
    // BEDAV FL 07.09.15 Supplier Kondition --> Felder nur validieren, wenn auch gefüllt.
    // BEDAV FD 17.12.15 Herkunftsnr., Herkunftsart und Herkunftsunterart + Schlüssel für Errichtung von externen Tabellen (z.B. Sanktionsverwaltung)
    // BEDAV FL 23.02.16 Fkt. CheckPurchaseInvoiceOrCRMemoItemWithoutShipment_FN, Verw. in C90
    // BEDAV CZ 09.03.16 zurücksetzen des Doc Created status auf IN INVOIC Kopf
    // BEDAV DAN 17.10.16 #679 Anpassung BEDAV FL 23.02.16 auf korrekte Felder sowie beachten von Service Artikeln
    // BEDAV USC 29.12.16 Feld "Released User" Code20 => Code50 (#778)
    // Fashion BEDAV TJ 13.02.17 new Field 5232605 / Anp. Fkt. CheckPurchaseInvoiceOrCRMemoItemWithoutShipment_FN
    // FN beterna FD 09.03.17  - #867 Agentur-/Werkverwaltung (Füllung über CU5407718 mit Event-Handling)
    //                         - Neue Felder 5407710..5407720
    // FN beterna FD 23.05.17  - Felder aus Agentur-/Werkverwaltung ausgelagert und hier auf FlowField umgestellt
    // beterna DAN 27.10.17 - Verwendung Standard Reklamationslager, wenn hinterlegt
    // beterna MTH 08.03.18 PRV Zurücksetzen Abrechnungbeleg als Event
    // beterna MTH 25.07.18 KBS "Component Providing Date" , "Comp. Prov. Document No."
    // beterna CLI 17.10.2018 #1225 Fkt. CheckPurchaseInvoiceOrCRMemoItemWithoutShipment_FN in Codeunit 5079402 Purchase Header Functions ausgelagert
    // beterna CLI 08.11.2018 #1237 setzen der Zeilennummer in Fkt. CreateFreightChargeLine_FN
    // beterna CLI 07.12.2018 Code im Zuge Upgrade BC 130 CU1 verschoben
    //                   - aus "Buy-from Vendor No. - OnValidate" in Fkt. "ValidateEmptySellToCustomerAndLocation"
    // beterna TK 13.06.19 #970 Discount % Felder auf 1:2 und Gesamtrabatt % auf 1:5 geändert
    // beterna KWE 06.08.2019 - Fkt. "CalculateReduce_FN", "ResetConsignmentInvoice_FN", "CalcLeadTime_FN",
    //                          "SetExpRecptDateStyle_FN" in COD5079402 ausgelagert
    //                        - unbenutzte Fkt. "CreateFreightChargeLine_FN" entfernt
    // beterna CLI 07.08.2019 - Code-Isolierung: Funktionsaufruf SetIsCalledByICUpdate_FN wegen Nichtverwendung gelöscht
    // beterna CLI 08.08.2019 - Code-Isolierung: - Felder hinzugefügt:
    //                                                     - 5407834Stop Create Variants
    //                                                     - 5407835No Price Actualization
    //                                                     - 5407836 Whse. Allow Overshipp
    // beterna CLI 08.08.2019 - Code-Isolierung: - Felder hinzugefügt:
    //                                                     - 5407837Whse. Allow Change Qty.
    //                                                     - 5407838Called from Whse. Receipt
    //                                                     - 5407839Create No Commission Lines
    //                                                     - 5407840Do not open Item Charge Page
    //                                                     - 5407841Called from Delete
    // beterna CLI 12.08.19 Merge BC140RTM auf BC140CU2
    // beterna KWE 23.08.2019 - "OnBeforeValidateEmptySellToCustomerAndLocation_FN", "OnAfterUpdateInboundWhseHandlingTime_FN",
    //                          "OnValidatePaymentTermsCodeBeforeValidateDueDate_FN", "OnValidatePaymentTermsCodeOnBeforeValidateDueDateWhenEmpty_FN" angelegt
    //                        - Expected Receipt Date - OnValidate(), Lead Time Calculation - OnValidate(),
    //                          Document Date - OnValidate(), "UpdatePurchLinesByFieldNo" FN-Code,
    //                          Due Date - OnValidate(), Vendor Order No. - OnValidate(), "Payment Terms Code - OnValidate() in COD5407811 ausgelagert
    //                        - "RecreateCommissionLines_FN" in COD5079402 ausgelagert
    // beterna KWE 07.01.2020 - Events aus bc15cu2 übernommen

    fields
    {
        field(5079229; "Whse. Receipt No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Receipt No.';
        }
        field(5079231; "Direct Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Direct Order';
        }
        field(5079232; "Attached to Order"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Order';
            Editable = false;
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(5079255; "Supplier Condition"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Supplier Condition';
            TableRelation = "Supplier Condition".Code WHERE("Source No." = FIELD("Buy-from Vendor No."),
                                                             Type = CONST(Vendor));

            trigger OnValidate()
            var
                SupplierCondition_LT: Record "Supplier Condition";
                PurchaseHeaderFunctions_LC: Codeunit "Purchase Header Functions";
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
                    "Total Discount %" := 0;
                    PurchaseHeaderFunctions_LC.CalculateReduce_FN(Rec);
                    // BEDAV TK 02.09.2015 Ticket 433
                    //  VALIDATE("Buy-from Vendor No.");
                end else
                    if SupplierCondition_LT.Get(SupplierCondition_LT.Type::Vendor, "Buy-from Vendor No.", "Supplier Condition") then begin
                        if SupplierCondition_LT."Payment Terms Code" <> '' then  // USC 17.07.14
                            Validate("Payment Terms Code", SupplierCondition_LT."Payment Terms Code");
                        if SupplierCondition_LT."Valuta Days" <> 0 then  // USC 17.07.14
                            Validate("Valuta Days", SupplierCondition_LT."Valuta Days");
                        if SupplierCondition_LT."Fixed Due Date" <> 0D then
                            Validate("Due Date", SupplierCondition_LT."Fixed Due Date");
                        if SupplierCondition_LT.Season <> '' then
                            Validate("Order Season", SupplierCondition_LT.Season);
                        "Vendor Labelling" := SupplierCondition_LT."Vendor Labelling";
                        "Discount Type" := SupplierCondition_LT."Reducing Type";
                        "1. Discount %" := SupplierCondition_LT."1. Reduce %";
                        "2. Discount %" := SupplierCondition_LT."2. Reduce %";
                        "3. Discount %" := SupplierCondition_LT."3. Reduce %";
                        "4. Discount %" := SupplierCondition_LT."4. Reduce %";
                        "5. Discount %" := SupplierCondition_LT."5. Reduce %";
                        "Total Discount %" := SupplierCondition_LT."Whole Reduce %";
                        PurchaseHeaderFunctions_LC.CalculateReduce_FN(Rec);

                        if SupplierCondition_LT."Currency Code" <> "Currency Code" then  // BEDAV FL 07.09.15
                            Validate("Currency Code", SupplierCondition_LT."Currency Code");

                        if SupplierCondition_LT."Shipment Method Code" <> '' then    // BEDAV FL 07.09.15
                            Validate("Shipment Method Code", SupplierCondition_LT."Shipment Method Code");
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
                UpdatePurchLines(FieldCaption("Order Season"), CurrFieldNo <> 0);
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
                PurchaseHeaderFunctions_LC: Codeunit "Purchase Header Functions";
            begin
                PurchaseHeaderFunctions_LC.CalculateReduce_FN(Rec);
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
                PurchaseHeaderFunctions_LC: Codeunit "Purchase Header Functions";
            begin
                PurchaseHeaderFunctions_LC.CalculateReduce_FN(Rec);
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
                PurchaseHeaderFunctions_LC: Codeunit "Purchase Header Functions";
            begin
                PurchaseHeaderFunctions_LC.CalculateReduce_FN(Rec);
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
                PurchaseHeaderFunctions_LC: Codeunit "Purchase Header Functions";
            begin
                PurchaseHeaderFunctions_LC.CalculateReduce_FN(Rec);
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
                PurchaseHeaderFunctions_LC: Codeunit "Purchase Header Functions";
            begin
                PurchaseHeaderFunctions_LC.CalculateReduce_FN(Rec);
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
                PurchaseHeaderFunctions_LC: Codeunit "Purchase Header Functions";
            begin
                PurchaseHeaderFunctions_LC.CalculateReduce_FN(Rec);
            end;
        }
        field(5079263; "Total Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Discount %';
            DecimalPlaces = 1 : 5;
            Editable = false;
        }
        field(5079264; "Valuta Days"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Valuta Days';

            trigger OnValidate()
            var
                TooManyValutaDaysErr: Label 'To much valuta days.';
            begin
                if "Valuta Days" > 365 then
                    Error(TooManyValutaDaysErr);

                if "Document Type" = "Document Type"::Order then begin
                    if CurrFieldNo = FieldNo("Valuta Days") then
                        TestField("Expected Receipt Date");

                    if ("Expected Receipt Date" <> 0D) and ("Valuta Days" <> 0) then
                        Validate("Valuta Date", "Expected Receipt Date" + "Valuta Days")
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
                        TestField("Expected Receipt Date");

                    if ("Expected Receipt Date" <> 0D) and ("Valuta Date" <> 0D) then
                        "Valuta Days" := "Valuta Date" - "Expected Receipt Date"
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
            TableRelation = "Order Type".Code WHERE(Type = CONST(Purchase));

            trigger OnValidate()
            begin
                UpdatePurchLines(FieldCaption("Order Type (variable)"), CurrFieldNo <> 0);
            end;
        }
        field(5079360; "Created from Commission"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Created from Commission';
            Description = 'FN PROV';
        }
        field(5079361; "Agent No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            Description = 'FN PROV';
            TableRelation = Agent;

            trigger OnValidate()
            begin
                TestStatusOpen();
                UpdatePurchLines(FieldCaption("Agent No."), CurrFieldNo <> 0);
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
                UpdatePurchLines(FieldCaption("Order Type (fix)"), CurrFieldNo <> 0);
            end;
        }
        field(5079367; "Replenishment No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Replenishment No.';
            Description = 'FN NOS';
            Editable = false;
        }
        field(5079368; "No. of Order"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'No. of Order';
            Description = 'FN NOS';
            Editable = false;
        }
        field(5079369; "NOS Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'NOS Order';
            Description = 'FN NOS';
            Editable = false;
        }
        field(5079382; "Purchase Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Type';
            OptionCaption = 'Default,Consigned Goods';
            OptionMembers = Default,"Consigned Goods";

            trigger OnValidate()
            begin
                UpdatePurchLines(FieldCaption("Purchase Type"), CurrFieldNo <> 0);
            end;
        }
        field(5079400; "Vendor Labelling"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Labelling';
        }
        field(5079445; "EDI Order No. Vendor"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Order No. Vendor';
            Description = 'FN EDI';
        }
        field(5079446; "EDI Number Order Verification"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Number Order Verification';
            Description = 'FN EDI';
        }
        field(5079447; "Total Quantity Items"; Decimal)
        {

            CalcFormula = Sum ("Purchase Line".Quantity WHERE("Document Type" = FIELD("Document Type"),
                                                              "Document No." = FIELD("No."),
                                                              Type = CONST(Item)));
            Caption = 'Total Quantity Items';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079448; "Total Outst. Quantity Items"; Decimal)
        {

            CalcFormula = Sum ("Purchase Line"."Outstanding Quantity" WHERE("Document Type" = FIELD("Document Type"),
                                                                            "Document No." = FIELD("No."),
                                                                            Type = CONST(Item)));
            Caption = 'Total Outst. Quantity Items';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079449; "Shipping Agent Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Code';
            TableRelation = "Shipping Agent";

            trigger OnValidate()
            begin
                TestStatusOpen();
                if xRec."Shipping Agent Code" = "Shipping Agent Code" then
                    exit;

                Validate("Shipping Agent Service Code", '');  // BEDAV MTH 07.08.15
            end;
        }
        field(5079450; "Shipping Agent Service Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Service Code';
            TableRelation = "Shipping Agent Services".Code WHERE("Shipping Agent Code" = FIELD("Shipping Agent Code"));

            trigger OnValidate()
            var
                ShippingAgentServices_LT: Record "Shipping Agent Services";
            begin
                TestStatusOpen();

                // BEDAV MTH 07.08.15 ...
                if "Shipping Agent Service Code" = '' then begin
                    "Shipping Country/Region Code" := '';
                    "Entry Point" := '';
                    "Exit Point" := '';
                    Clear("Lead Time Calculation");
                end else begin
                    ShippingAgentServices_LT.Get("Shipping Agent Code", "Shipping Agent Service Code");
                    "Shipping Country/Region Code" := ShippingAgentServices_LT."Country/Region Code";
                    "Entry Point" := ShippingAgentServices_LT."Entry Point Code";
                    "Exit Point" := ShippingAgentServices_LT."Exit Point Code";
                    "Lead Time Calculation" := ShippingAgentServices_LT."Shipping Time";
                end;
                Validate("Lead Time Calculation");
                // ... BEDAV MTH 07.08.15
            end;
        }
        field(5079451; "Shipment Date Ex Work"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date Ex Work';

            trigger OnValidate()
            var
                PurchaseHeaderFunctions_LC: Codeunit "Purchase Header Functions";
            begin
                UpdatePurchLines(FieldCaption("Shipment Date Ex Work"), CurrFieldNo <> 0);

                if (CurrFieldNo = FieldNo("Shipment Date Ex Work")) and ("Shipment Date Ex Work" <> 0D) then
                    PurchaseHeaderFunctions_LC.CalcLeadTime_FN(Rec, FieldNo("Shipment Date Ex Work"));
            end;
        }
        field(5079452; Depository; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Depository';
        }
        field(5079453; "Deleted manually"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Deleted manually';
        }
        field(5079455; "Shipping Country/Region Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(5079456; "Exit Point"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Exit Point';
            TableRelation = "Entry/Exit Point";
        }
        field(5079460; "Shipping Date (ETD)"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Date (ETD)';
            Description = 'FN PK';

            trigger OnValidate()
            begin
                // Fashion PK
                UpdatePurchLines(FieldCaption("Shipping Date (ETD)"), CurrFieldNo <> 0);
            end;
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
        field(5079493; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Description = 'FN SM FD 17.12.15';
            Editable = false;
        }
        field(5079494; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Description = 'FN SM FD 17.12.15';
            Editable = false;
        }
        field(5079495; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Description = 'FN SM FD 17.12.15';
            Editable = false;
        }
        field(5232600; "IC Destination Company"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination Company';
            Description = 'FN IC';
            Editable = false;
            TableRelation = Company;
        }
        field(5232601; "IC Destination Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination Subtype';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232602; "IC Destination No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination No.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232603; "Created from IC Inbox Trans."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Created from IC Inbox Trans.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232604; "IC Transaction No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Transaction No.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232605; "Transfer Order No."; Code[20])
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
        field(5232711; "Order Proposal No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Proposal No.';
            Description = 'FN OV';
            Editable = false;
            TableRelation = "Order Proposal Header"."No.";
        }
        field(5407701; "EDI Currency Factor"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Currency Factor';
            Description = 'FN EDI CZ 12.02.16';
            MinValue = 0;
        }
        field(5407702; "Check Total (Document)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Check Total (Document)';
            Description = 'FN EDI CZ 24.02.16';

            trigger OnValidate()
            begin
                TestStatusOpen();
            end;
        }
        field(5407703; "Invoice Amount Difference"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Invoice Amount Difference';
            Description = 'FN EDI CZ 24.02.16';
        }
        field(5407704; "Released User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Released User';
            Description = 'FN EDI CZ 24.02.16, USC 29.12.16 Code20=>Code50';
        }
        field(5407705; "Released Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Released Date';
            Description = 'FN EDI CZ 24.02.16';
        }
        field(5407706; "Released Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Released Time';
            Description = 'FN EDI CZ 24.02.16';
        }
        field(5407707; "Freight Charge"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Freight Charge (Document Currency)';
            DecimalPlaces = 2 : 2;
            Description = 'FN EDI CZ 24.02.16';
            MinValue = 0;

            trigger OnValidate()
            begin
                // Fashion BEDAV CZ 24.02.16
                TestStatusOpen();

                if "Freight Charge" <> 0 then
                    TestField("Document Type", "Document Type"::Invoice);
            end;
        }
        field(5407708; "Freight Charge Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Freight Charge Code';
            Description = 'FN EDI CZ 24.02.16';
            TableRelation = "Item Charge";
        }
        field(5407709; "OUT SLSRPT No. Consigment"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'OUT SLSRPT No. Consigment';
            Description = 'FN EDI CZ 08.03.16';
        }
        field(5407710; "Agency No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency No.';
            Description = 'FN FD 09.03.17';
            TableRelation = "Agencies Assigned"."Agency No." WHERE("Vendor No." = FIELD("Buy-from Vendor No."));
        }
        field(5407711; "Agency Name"; Text[50])
        {

            CalcFormula = Lookup ("Purchase Header Extended"."Agency Name" WHERE("Document Type" = FIELD("Document Type"),
                                                                                 "No." = FIELD("No.")));
            Caption = 'Agency Name';
            Description = 'FN beterna FD 23.05.17 FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407712; "Agency Name 2"; Text[50])
        {

            CalcFormula = Lookup ("Purchase Header Extended"."Agency Name 2" WHERE("Document Type" = FIELD("Document Type"),
                                                                                   "No." = FIELD("No.")));
            Caption = 'Agency Name 2';
            Description = 'FN beterna FD 23.05.17 FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407713; "Agency Address"; Text[50])
        {

            CalcFormula = Lookup ("Purchase Header Extended"."Agency Address" WHERE("Document Type" = FIELD("Document Type"),
                                                                                    "No." = FIELD("No.")));
            Caption = 'Agency Address';
            Description = 'FN beterna FD 23.05.17 FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407714; "Agency Address 2"; Text[50])
        {

            CalcFormula = Lookup ("Purchase Header Extended"."Agency Address 2" WHERE("Document Type" = FIELD("Document Type"),
                                                                                      "No." = FIELD("No.")));
            Caption = 'Agency Address 2';
            Description = 'FN beterna FD 23.05.17 FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407715; "Agency City"; Text[30])
        {

            CalcFormula = Lookup ("Purchase Header Extended"."Agency City" WHERE("Document Type" = FIELD("Document Type"),
                                                                                 "No." = FIELD("No.")));
            Caption = 'Agency City';
            Description = 'FN beterna FD 23.05.17 FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407716; "Agency Post Code"; Code[20])
        {

            CalcFormula = Lookup ("Purchase Header Extended"."Agency Post Code" WHERE("Document Type" = FIELD("Document Type"),
                                                                                      "No." = FIELD("No.")));
            Caption = 'Agency Post Code';
            Description = 'FN beterna FD 23.05.17 FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407717; "Agency County"; Text[30])
        {

            CalcFormula = Lookup ("Purchase Header Extended"."Agency County" WHERE("Document Type" = FIELD("Document Type"),
                                                                                   "No." = FIELD("No.")));
            Caption = 'Agency County';
            Description = 'FN beterna FD 23.05.17 FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407718; "Agency Country/Region Code"; Code[10])
        {

            CalcFormula = Lookup ("Purchase Header Extended"."Agency Country/Region Code" WHERE("Document Type" = FIELD("Document Type"),
                                                                                                "No." = FIELD("No.")));
            Caption = 'Agentur Länder-/Regionscode';
            Description = 'FN beterna FD 23.05.17 FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407719; "Factory No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Factory No.';
            Description = 'FN FD 09.03.17';
            TableRelation = "Factories Assigned"."Factory No." WHERE("Vendor No." = FIELD("Buy-from Vendor No."));
        }
        field(5407720; "Factory Name"; Text[50])
        {

            CalcFormula = Lookup ("Purchase Header Extended"."Factory Name" WHERE("Document Type" = FIELD("Document Type"),
                                                                                  "No." = FIELD("No.")));
            Caption = 'Factory Name';
            Description = 'FN beterna FD 23.05.17 FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407830; "Component Providing Date"; Date)
        {

            Caption = 'Component Providing Date';
            DataClassification = CustomerContent;
            Description = 'FN KBS beterna MTH 25.07.18';

            trigger OnValidate()
            begin
                UpdatePurchLines(FieldCaption("Component Providing Date"), false);    // beterna MTH 25.07.18
            end;
        }
        field(5407832; "Comp. Prov. Document No."; Code[20])
        {

            Caption = 'Purch. Comp. Document No.';
            DataClassification = CustomerContent;
            Description = 'FN KBS beterna MTH 25.07.18';
            TableRelation = "Component Providing Header"."No.";
        }
        field(5407833; "Send as EDI"; Boolean)
        {

            Caption = 'Send as EDI';
            DataClassification = CustomerContent;
            Description = 'FN EDI beterna SKe 05.07.2019';
            InitValue = true;
        }
        field(5407834; "Stop Create Variants"; Boolean)
        {

            Caption = 'Stop Create Variants';
            DataClassification = CustomerContent;
            Description = 'beterna CLI 08.08.19';
        }
    }
}
