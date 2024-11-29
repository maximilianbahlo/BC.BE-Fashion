/// <summary>
/// [cronus-table-extensions]
/// Modules: [vendory-type]
/// </summary>
tableextension 5232570 "BET FN Purchase Header Ext" extends "Purchase Header"
{
    // 
    // Fashion DISTR,[edi],[intercompany],KBS,[nos],OV,PK,[commission],SM,WHS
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
    // SKe 01.09.2021 - #14891 refactoring vendor type.

    fields
    {
        field(5079229; "BET FN Warehouse Receipt No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Receipt No.';
        }
        field(5079231; "BET FN Direct Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Direct Order';
        }
        field(5079232; "BET FN Attached To Order"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Order';
            Editable = false;
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
        }
        field(5079255; "BET FN Supplier Condition"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Supplier Condition';
            TableRelation = "BET FN Supplier Condition".Code where("Source No." = field("Buy-from Vendor No."),
                                                             Type = const(Vendor));
            ToolTip = 'Specifies the Supplier Condition.';
            trigger OnValidate()
            var
                SupplierCondition_LT: Record "BET FN Supplier Condition";
                PurchaseHeaderFunctions_LC: Codeunit "BET FN Purchase Header Funcs";
            begin
                if "BET FN Supplier Condition" = '' then begin
                    Validate("Payment Terms Code", '');
                    Validate("BET FN Value Date Days", 0);
                    Validate("Due Date", 0D);
                    "BET FN Discount Type" := SupplierCondition_LT."Reducing Type";
                    "BET FN Discount 1 Pctg" := 0;
                    "BET FN Discount 2 Pctg" := 0;
                    "BET FN Discount 3 Pctg" := 0;
                    "BET FN Discount 4 Pctg" := 0;
                    "BET FN Discount 5 Pctg" := 0;
                    "BET FN Total Discount Pctg" := 0;
                    PurchaseHeaderFunctions_LC.CalculateReduce_FN(Rec);
                    // BEDAV TK 02.09.2015 Ticket 433
                    //  Validate("Buy-from Vendor No.");
                end else
                    if SupplierCondition_LT.Get(SupplierCondition_LT.Type::Vendor, "Buy-from Vendor No.", "BET FN Supplier Condition") then begin
                        if SupplierCondition_LT."Payment Terms Code" <> '' then  // USC 17.07.14
                            Validate("Payment Terms Code", SupplierCondition_LT."Payment Terms Code");
                        if SupplierCondition_LT."Valuta Days" <> 0 then  // USC 17.07.14
                            Validate("BET FN Value Date Days", SupplierCondition_LT."Valuta Days");
                        if SupplierCondition_LT."Fixed Due Date" <> 0D then
                            Validate("Due Date", SupplierCondition_LT."Fixed Due Date");
                        if SupplierCondition_LT.Season <> '' then
                            Validate("BET FN Order Season", SupplierCondition_LT.Season);
                        "BET FN Vendor Labeling" := SupplierCondition_LT."Vendor Labelling";
                        "BET FN Discount Type" := SupplierCondition_LT."Reducing Type";
                        "BET FN Discount 1 Pctg" := SupplierCondition_LT."1. Reduce %";
                        "BET FN Discount 2 Pctg" := SupplierCondition_LT."2. Reduce %";
                        "BET FN Discount 3 Pctg" := SupplierCondition_LT."3. Reduce %";
                        "BET FN Discount 4 Pctg" := SupplierCondition_LT."4. Reduce %";
                        "BET FN Discount 5 Pctg" := SupplierCondition_LT."5. Reduce %";
                        "BET FN Total Discount Pctg" := SupplierCondition_LT."Whole Reduce %";
                        PurchaseHeaderFunctions_LC.CalculateReduce_FN(Rec);

                        if SupplierCondition_LT."Currency Code" <> "Currency Code" then  // BEDAV FL 07.09.15
                            Validate("Currency Code", SupplierCondition_LT."Currency Code");

                        if SupplierCondition_LT."Shipment Method Code" <> '' then    // BEDAV FL 07.09.15
                            Validate("Shipment Method Code", SupplierCondition_LT."Shipment Method Code");
                    end;
            end;
        }
        field(5079256; "BET FN Order Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Season Code';
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Order Season.';
            trigger OnValidate()
            begin
                UpdatePurchLines(CopyStr(FieldCaption("BET FN Order Season"), 1, 100), CurrFieldNo <> 0);
            end;
        }
        field(5079257; "BET FN Discount Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Discount Type';
            InitValue = "Chain Discount";
            OptionCaption = 'Addition,Chain Discount';
            OptionMembers = Addition,"Chain Discount";
            ToolTip = 'Specifies the Discount Type.';
            trigger OnValidate()
            var
                PurchaseHeaderFunctions_LC: Codeunit "BET FN Purchase Header Funcs";
            begin
                PurchaseHeaderFunctions_LC.CalculateReduce_FN(Rec);
            end;
        }
        field(5079258; "BET FN Discount 1 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '1. Discount %';
            DecimalPlaces = 1 : 2;
            ToolTip = 'Specifies the 1. Discount %.';
            trigger OnValidate()
            var
                PurchaseHeaderFunctions_LC: Codeunit "BET FN Purchase Header Funcs";
            begin
                PurchaseHeaderFunctions_LC.CalculateReduce_FN(Rec);
            end;
        }
        field(5079259; "BET FN Discount 2 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '2. Discount %';
            DecimalPlaces = 1 : 2;
            ToolTip = 'Specifies the 2. Discount %.';
            trigger OnValidate()
            var
                PurchaseHeaderFunctions_LC: Codeunit "BET FN Purchase Header Funcs";
            begin
                PurchaseHeaderFunctions_LC.CalculateReduce_FN(Rec);
            end;
        }
        field(5079260; "BET FN Discount 3 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '3. Discount %';
            DecimalPlaces = 1 : 2;
            ToolTip = 'Specifies the 3. Discount %.';
            trigger OnValidate()
            var
                PurchaseHeaderFunctions_LC: Codeunit "BET FN Purchase Header Funcs";
            begin
                PurchaseHeaderFunctions_LC.CalculateReduce_FN(Rec);
            end;
        }
        field(5079261; "BET FN Discount 4 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '4. Discount %';
            DecimalPlaces = 1 : 2;
            ToolTip = 'Specifies the 4. Discount %.';
            trigger OnValidate()
            var
                PurchaseHeaderFunctions_LC: Codeunit "BET FN Purchase Header Funcs";
            begin
                PurchaseHeaderFunctions_LC.CalculateReduce_FN(Rec);
            end;
        }
        field(5079262; "BET FN Discount 5 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '5. Discount %';
            DecimalPlaces = 1 : 2;
            ToolTip = 'Specifies the 5. Discount %.';
            trigger OnValidate()
            var
                PurchaseHeaderFunctions_LC: Codeunit "BET FN Purchase Header Funcs";
            begin
                PurchaseHeaderFunctions_LC.CalculateReduce_FN(Rec);
            end;
        }
        field(5079263; "BET FN Total Discount Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Discount %';
            DecimalPlaces = 1 : 5;
            Editable = false;
            ToolTip = 'Specifies the Total Discount %.';
        }
        field(5079264; "BET FN Value Date Days"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Value Date Days';
            ToolTip = 'Specifies the Valuta Days.';
            trigger OnValidate()
            var
                TooManyValutaDaysErr: Label 'Too many value date days.';
            begin
                if "BET FN Value Date Days" > 365 then
                    Error(TooManyValutaDaysErr);

                if "Document Type" = "Document Type"::Order then begin
                    if CurrFieldNo = FieldNo("BET FN Value Date Days") then
                        TestField("Expected Receipt Date");

                    if ("Expected Receipt Date" <> 0D) and ("BET FN Value Date Days" <> 0) then
                        Validate("BET FN Value Date Date", "Expected Receipt Date" + "BET FN Value Date Days")
                    else
                        Validate("BET FN Value Date Date", 0D);
                end else begin
                    if CurrFieldNo = FieldNo("BET FN Value Date Days") then
                        TestField("Document Date");

                    if ("Document Date" <> 0D) and ("BET FN Value Date Days" <> 0) then
                        Validate("BET FN Value Date Date", "Document Date" + "BET FN Value Date Days")
                    else
                        Validate("BET FN Value Date Date", 0D);
                end;
            end;
        }
        field(5079265; "BET FN Value Date Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Value Date';
            ToolTip = 'Specifies the Valuta Date.';
            trigger OnValidate()
            begin
                if "Document Type" = "Document Type"::Order then begin
                    if CurrFieldNo = FieldNo("BET FN Value Date Date") then
                        TestField("Expected Receipt Date");

                    if ("Expected Receipt Date" <> 0D) and ("BET FN Value Date Date" <> 0D) then
                        "BET FN Value Date Days" := "BET FN Value Date Date" - "Expected Receipt Date"
                    else
                        "BET FN Value Date Days" := 0;
                end else begin
                    if CurrFieldNo = FieldNo("BET FN Value Date Date") then
                        TestField("Document Date");

                    if ("Document Date" <> 0D) and ("BET FN Value Date Date" <> 0D) then
                        "BET FN Value Date Days" := "BET FN Value Date Date" - "Document Date"
                    else
                        "BET FN Value Date Days" := 0;
                end;

                Validate("Payment Terms Code");
            end;
        }
        field(5079270; "BET FN Order Type Variable"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            TableRelation = "BET FN Order Type".Code where(Type = const(Purchase));
            ToolTip = 'Specifies the Order Type (variable).';
            trigger OnValidate()
            begin
                UpdatePurchLines(CopyStr(FieldCaption("BET FN Order Type Variable"), 1, 100), CurrFieldNo <> 0);
            end;
        }
        #region [commission]
        field(5079360; "BET FN Created From Commission"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Created from Commission';
        }
        field(5079361; "BET FN Agent No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            TableRelation = "BET FN Agent";
            ToolTip = 'Specifies the Agent No.';
            trigger OnValidate()
            begin
                TestStatusOpen();
                UpdatePurchLines(CopyStr(FieldCaption("BET FN Agent No"), 1, 100), CurrFieldNo <> 0);
            end;
        }
        #endregion [commission]
        field(5079366; "BET FN Order Type Fix"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (fix)';
            OptionCaption = ' ,Preorder,Immediatly Order,Sample,Special';
            OptionMembers = " ",Preorder,"Immediatly Order",Sample,Special;
            ObsoleteState = Pending;
            ObsoleteReason = '#27081 Pending removal - field will be removed in the future.';
            ObsoleteTag = '22.4';
            ToolTip = 'Specifies the Order Type (fix).';
            trigger OnValidate()
            begin
                UpdatePurchLines(CopyStr(FieldCaption("BET FN Order Type Fix"), 1, 100), CurrFieldNo <> 0);
            end;
        }
        #region [nos]
        field(5079367; "BET FN Replenishment No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Replenishment No.';
            Editable = false;
            ToolTip = 'Specifies the Replenishment No.';
        }
        field(5079368; "BET FN No Of Order"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'No. of Order';
            Editable = false;
        }
        field(5079369; "BET FN NOS Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'NOS Order';
            Editable = false;
            ToolTip = 'Specifies if the order is a NOS-Order.';
        }
        #endregion [nos]
        field(5079382; "BET FN Purchase Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Type';
            OptionCaption = 'Default,Consigned Goods';
            OptionMembers = Default,"Consigned Goods";
            ToolTip = 'Specifies the Purchase Type.';
            trigger OnValidate()
            begin
                UpdatePurchLines(CopyStr(FieldCaption("BET FN Purchase Type"), 1, 100), CurrFieldNo <> 0);
            end;
        }
        field(5079400; "BET FN Vendor Labeling"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Labelling';
        }
        #region [edi]
        field(5079445; "BET FN EDI Order No Vendor"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Order No. Vendor';
            ToolTip = 'Specifies the "EDI Order No. Vendor".';
        }
        field(5079446; "BET FN EDI Number Order Vfyn"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Number Order Verification';
            ToolTip = 'Specifies the "EDI Number Order Verification".';
        }
        #endregion [edi]
        field(5079447; "BET FN Total Quantity Items"; Decimal)
        {

            CalcFormula = sum("Purchase Line".Quantity where("Document Type" = field("Document Type"),
                                                              "Document No." = field("No."),
                                                              Type = const(Item)));
            Caption = 'Total Quantity Items';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the total quantity of items in the purchase order.';
        }
        field(5079448; "BET FN Total Outstd Qty Items"; Decimal)
        {

            CalcFormula = sum("Purchase Line"."Outstanding Quantity" where("Document Type" = field("Document Type"),
                                                                            "Document No." = field("No."),
                                                                            Type = const(Item)));
            Caption = 'Total Outst. Quantity Items';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total Outstanding Quantity of Items.';
        }
        field(5079449; "BET FN Shipping Agent Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Code';
            TableRelation = "Shipping Agent";
            ToolTip = 'Specifies the Shipping Agent Code.';
            trigger OnValidate()
            begin
                TestStatusOpen();
                if xRec."BET FN Shipping Agent Code" = "BET FN Shipping Agent Code" then
                    exit;

                Validate("BET FN Shipping Agt Serv Code", '');  // BEDAV MTH 07.08.15
            end;
        }
        field(5079450; "BET FN Shipping Agt Serv Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Service Code';
            TableRelation = "Shipping Agent Services".Code where("Shipping Agent Code" = field("BET FN Shipping Agent Code"));
            ToolTip = 'Specifies the Shipping Agent Service Code.';
            trigger OnValidate()
            var
                ShippingAgentServices_LT: Record "Shipping Agent Services";
            begin
                TestStatusOpen();

                // BEDAV MTH 07.08.15 ...
                if "BET FN Shipping Agt Serv Code" = '' then begin
                    "BET FN Shipping Cntry Rgn Code" := '';
                    "Entry Point" := '';
                    "BET FN Exit Point" := '';
                    Clear("Lead Time Calculation");
                end else begin
                    ShippingAgentServices_LT.Get("BET FN Shipping Agent Code", "BET FN Shipping Agt Serv Code");
                    "BET FN Shipping Cntry Rgn Code" := ShippingAgentServices_LT."BET FN Country Region Code";
                    "Entry Point" := ShippingAgentServices_LT."BET FN Entry Point Code";
                    "BET FN Exit Point" := ShippingAgentServices_LT."BET FN Exit Point Code";
                    "Lead Time Calculation" := ShippingAgentServices_LT."Shipping Time";
                end;
                Validate("Lead Time Calculation");
                // ... BEDAV MTH 07.08.15
            end;
        }
        field(5079451; "BET FN Shipment Date Ex Work"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date Ex Work';
            ToolTip = 'Specifies the "Shipment Date Ex Work".';
            trigger OnValidate()
            var
                PurchaseHeaderFunctions_LC: Codeunit "BET FN Purchase Header Funcs";
            begin
                UpdatePurchLines(CopyStr(FieldCaption("BET FN Shipment Date Ex Work"), 1, 100), CurrFieldNo <> 0);

                if (CurrFieldNo = FieldNo("BET FN Shipment Date Ex Work")) and ("BET FN Shipment Date Ex Work" <> 0D) then
                    PurchaseHeaderFunctions_LC.CalcLeadTime_FN(Rec, FieldNo("BET FN Shipment Date Ex Work"));
            end;
        }
        field(5079452; "BET FN Depository"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Depository';
        }
        field(5079453; "BET FN Deleted Manually"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Deleted manually';
        }
        field(5079455; "BET FN Shipping Cntry Rgn Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(5079456; "BET FN Exit Point"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Exit Point';
            TableRelation = "Entry/Exit Point";
        }
        field(5079460; "BET FN Shipping Date ETD"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Date (ETD)';

            trigger OnValidate()
            begin
                // Fashion PK
                UpdatePurchLines(CopyStr(FieldCaption("BET FN Shipping Date ETD"), 1, 100), CurrFieldNo <> 0);
            end;
        }
        field(5079490; "BET FN Payment Terms Desc"; Text[100])
        {

            CalcFormula = lookup("Payment Terms".Description where(Code = field("Payment Terms Code")));
            Caption = 'Payment Terms Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Payment Terms Description.';
        }
        field(5079491; "BET FN Shipment Method Desc"; Text[100])
        {

            CalcFormula = lookup("Shipment Method".Description where(Code = field("Shipment Method Code")));
            Caption = 'Shipment Method Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Shipment Method Description.';
        }
        field(5079492; "BET FN Payment Method Desc"; Text[100])
        {

            CalcFormula = lookup("Payment Method".Description where(Code = field("Payment Method Code")));
            Caption = 'Payment Method Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Payment Method Description.';
        }
        field(5079493; "BET FN Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Editable = false;
            ToolTip = 'Specifies the value of the Source Type field.';
        }
        field(5079494; "BET FN Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Editable = false;
            ToolTip = 'Specifies the value of the Source Subtype field.';
        }
        field(5079495; "BET FN Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Editable = false;
            ToolTip = 'Specifies the Source No.';
        }
        #region [intercompany]
        field(5232600; "BET FN Intercompany Dest Co"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination Company';
            Editable = false;
            TableRelation = Company;
        }
        field(5232601; "BET FN Intercompany Dest Subt"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination Subtype';
            Editable = false;
        }
        field(5232602; "BET FN Intercompany Dest No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination No.';
            Editable = false;
        }
        field(5232603; "BET FN Crtd Frm ICInbx Transac"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Created from IC Inbox Trans.';
            Editable = false;
        }
        field(5232604; "BET FN Intercompany Transac No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Transaction No.';
            Editable = false;
        }
        #endregion [intercompany]
        field(5232605; "BET FN Transfer Order No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Order No.';
            TableRelation = "Transfer Header";
        }
        #region [ic-drop-shipping]
        field(5232606; "BET FN IC Drop Shipping"; Boolean)
        {
            Caption = 'IC Drop Shipping';
            DataClassification = CustomerContent;
        }
        field(5232607; "BET FN Reopen Sales Document"; Boolean)
        {
            Caption = 'Reopen Sales Document';
            DataClassification = CustomerContent;
            // Only for temporary use
        }
        #endregion [ic-drop-shipping]
        field(5232711; "BET FN Order Proposal No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Proposal No.';
            Editable = false;
            TableRelation = "BET FN Order Proposal Header"."No.";
        }
        #region [edi]
        field(5407701; "BET FN EDI Currency Factor"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Currency Factor';
            MinValue = 0;
        }
        field(5407702; "BET FN Check Total Document"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Check Total (Document)';
            ToolTip = 'Specifies the total amount of the invoice including VAT.';
            trigger OnValidate()
            begin
                TestStatusOpen();
            end;
        }
        field(5407703; "BET FN Invoice Amount Diff"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Invoice Amount Difference';
            ToolTip = 'Specifies the difference of the invoice amount.';
        }
        field(5407704; "BET FN Released User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Released User';
            ToolTip = 'Specifies the user that has released the document.';
        }
        field(5407705; "BET FN Released Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Released Date';
            ToolTip = 'Specifies the Release Date.';
        }
        field(5407706; "BET FN Released Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Released Time';
            ToolTip = 'Specifies the Release Time.';
        }
        field(5407707; "BET FN Freight Charge"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Freight Charge (Document Currency)';
            DecimalPlaces = 2 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the Freight Charge.';
            trigger OnValidate()
            begin
                // Fashion BEDAV CZ 24.02.16
                TestStatusOpen();

                if "BET FN Freight Charge" <> 0 then
                    TestField("Document Type", "Document Type"::Invoice);
            end;
        }
        field(5407708; "BET FN Freight Charge Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Freight Charge Code';
            TableRelation = "Item Charge";
            ToolTip = 'Specifies the Freight Charge Code.';
        }
        field(5407709; "BET FN OUT SLSRPT No Consgt"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'OUT SLSRPT No. Consignment';
        }
        #endregion [edi]
        field(5407710; "BET FN Agency No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency No.';
            TableRelation = "BET FN Agencies Assigned"."Agency No." where("Vendor No." = field("Buy-from Vendor No."));
            ToolTip = 'Specifies the Agency No.';
            trigger OnValidate()
            var
                BETFNVendorTypeMgt: Codeunit "BET FN Vendor Type Mgt";
            begin
                // [vendory-type] Fill agency fields from assigned agency vendor.
                BETFNVendorTypeMgt.GetAgencyFieldsFromVendor(Rec, xRec);
            end;
        }
        field(5407719; "BET FN Factory No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Factory No.';
            TableRelation = "BET FN Factories Assigned"."Factory No." where("Vendor No." = field("Buy-from Vendor No."));
            ToolTip = 'Specifies the Factory No.';
            trigger OnValidate()
            var
                BETFNVendorTypeMgt: Codeunit "BET FN Vendor Type Mgt";
            begin
                // [vendory-type] Fill factory fields from assigned agency vendor.
                BETFNVendorTypeMgt.GetFactoryFieldsFromVendor(Rec, xRec);
            end;
        }
        #region FN KBS
        field(5407830; "BET FN Component Providing D"; Date)
        {

            Caption = 'Component Providing Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the Component Providing Date.';
            trigger OnValidate()
            begin
                UpdatePurchLines(CopyStr(FieldCaption("BET FN Component Providing D"), 1, 100), false);    // beterna MTH 25.07.18
            end;
        }
        field(5407832; "BET FN Component Prov Doc No"; Code[20])
        {

            Caption = 'Purch. Comp. Document No.';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Component Providing Hdr"."No.";
        }
        #endregion FN KBS
        #region [edi]
        field(5407833; "BET FN Send As EDI"; Boolean)
        {

            Caption = 'Send as EDI';
            DataClassification = CustomerContent;
            InitValue = true;
            ToolTip = 'Specifies if the document is exported as an EDI-document.';
        }
        #endregion [edi]
        field(5407711; "BET FN Agency Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency Name';
            ToolTip = 'Specifies the Agency Name.';
        }
        field(5407712; "BET FN Agency Name 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency Name 2';
            ToolTip = 'Specifies the Agency Name 2.';
        }
        field(5407713; "BET FN Agency Address"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency Address';
            ToolTip = 'Specifies the Agency Address.';
        }
        field(5407714; "BET FN Agency Address 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency Address 2';
            ToolTip = 'Specifies the Agency Address 2.';
        }
        field(5407715; "BET FN Agency City"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency City';
            TableRelation = if ("BET FN Agency Country Rgn Code" = const('')) "Post Code".City
            else
            if ("BET FN Agency Country Rgn Code" = filter(<> '')) "Post Code".City where("Country/Region Code" = field("BET FN Agency Country Rgn Code"));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Agency City.';
            trigger OnValidate()
            var
                BETFNVendorTypeMgt: Codeunit "BET FN Vendor Type Mgt";
            begin
                // [vendory-type] Validate agency city.
                BETFNVendorTypeMgt.OnAfterValidateAgencyCity(Rec, CurrFieldNo);
            end;
        }
        field(5407716; "BET FN Agency Posting Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency Post Code';
            TableRelation = if ("BET FN Agency Country Rgn Code" = const('')) "Post Code"
            else
            if ("BET FN Agency Country Rgn Code" = filter(<> '')) "Post Code" where("Country/Region Code" = field("BET FN Agency Country Rgn Code"));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Agency Post Code.';
            trigger OnValidate()
            var
                BETFNVendorTypeMgt: Codeunit "BET FN Vendor Type Mgt";
            begin
                // [vendory-type] Validate agency post code.
                BETFNVendorTypeMgt.OnAfterValidateAgencyPostCode(Rec, CurrFieldNo);
            end;
        }
        field(5407717; "BET FN Agency County"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency County';
            ToolTip = 'Specifies the Agency County.';
        }
        field(5407718; "BET FN Agency Country Rgn Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency Country Region Code';
            ToolTip = 'Specifies the Agency Country/Region Code.';
        }
        field(5407720; "BET FN Factory Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Factory Name';
            ToolTip = 'Specifies the Factory Name.';
        }
    }

    keys
    {

        // Fashion Keys:     Document Type,Expected Receipt Date
        //                   Attached to Order
        //                   Replenishment No.,Buy-from Vendor No.,Location Code,Document Type  => FN NOS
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
        key("BET FN Key1"; "BET FN Attached To Order")
        {
        }
        key("BET FN Key2"; "BET FN Replenishment No")
        {
        }
        key("BET FN Key3"; "BET FN Order Proposal No")
        {
        }
        key("BET FN Key4"; "BET FN Source No", "BET FN Source Type", "BET FN Source Subtype")
        {
            MaintainSiftIndex = false;
        }
    }
}
