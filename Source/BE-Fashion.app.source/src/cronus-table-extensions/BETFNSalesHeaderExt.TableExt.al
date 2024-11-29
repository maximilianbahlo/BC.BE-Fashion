/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079435 "BET FN Sales Header Ext" extends "Sales Header"
{

    // EDI, FK, [intercompany], KBS, [commission], WHS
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
        field(5079200; "BET FN Allocation Document No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Allocation Document';
        }
        #region [distribution]
        field(5079241; "BET FN Block Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Block Order';
            ToolTip = 'Specifies if the sales order is a Block Order.';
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
                        if "BET FN Block Order" then
                            SalesLine_LT."BET FN Block Order Quantity" := SalesLine_LT.Quantity
                        else
                            SalesLine_LT."BET FN Block Order Quantity" := 0;
                        SalesLine_LT.Modify();
                    until SalesLine_LT.Next() = 0;

                SalesLine_LT.Reset();
                SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
                SalesLine_LT.SetRange("Document Type", "Document Type");
                SalesLine_LT.SetRange("Document No.", "No.");
                if not SalesLine_LT.IsEmpty() then
                    SalesLine_LT.ModifyAll("BET FN Block Order", "BET FN Block Order");
            end;
        }
        field(5079242; "BET FN Attached To Blk Ord No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Block Order No.';
            TableRelation = "Sales Header"."No." where("Document Type" = const(Order));
            ToolTip = 'Specifies the Doument No. of the Block Order where this Sales Order is attached to.';
        }
        #endregion [distribution]
        field(5079243; "BET FN Only One Shpt Allowd"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Only One Shipment allowed';
            ToolTip = 'Specifies if only a single sales shipment is allowed for this sales order.';
        }
        field(5079244; "BET FN Invoice Copies"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Invoice Copies';
        }
        field(5079245; "BET FN Transfer Customer"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Customer';
            ToolTip = 'Specifies if the customer is a transfer customer.';
            trigger OnValidate()
            var
                SalesLine_LT: Record "Sales Line";
                InnercompanyPostingMgt_LC: Codeunit "BET FN Innercompany Post Mgt";
            begin
                if CurrFieldNo = FieldNo("BET FN Transfer Customer") then
                    if not "BET FN Transfer Customer" then
                        Validate("BET FN Transfer Cust Loc Code", '');

                InnercompanyPostingMgt_LC.SetIsInnerCompanyPostingOnSalesLine(Rec, SalesLine_LT, 0); //Fashion BEDAV TJ 15.02.17
            end;
        }
        field(5079246; "BET FN Transfer Cust Loc Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Cust. Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the Location Code of the Transfer Customer.';
            trigger OnValidate()
            var
                SalesLine_LT: Record "Sales Line";
                InnercompanyPostingMgt_LC: Codeunit "BET FN Innercompany Post Mgt";
            begin
                if CurrFieldNo = FieldNo("BET FN Transfer Cust Loc Code") then
                    Validate("BET FN Transfer Customer", "BET FN Transfer Cust Loc Code" <> '');

                InnercompanyPostingMgt_LC.SetIsInnerCompanyPostingOnSalesLine(Rec, SalesLine_LT, 0); //Fashion BEDAV TJ 15.02.17
            end;
        }
        field(5079255; "BET FN Supplier Condition"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Condition';
            TableRelation = "BET FN Supplier Condition".Code where(Type = const(Customer),
                                                             "Source No." = field("Sell-to Customer No."));
            ToolTip = 'Specifies the Supplier Condition.';
            trigger OnValidate()
            var
                SupplierCondition_LT: Record "BET FN Supplier Condition";
                SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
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
                    "BET FN Whole Discount Pctg" := 0;
                    SalesHeaderFunctions_LC.CalculateReduce_FN(Rec);
                    Validate("Sell-to Customer No.");
                end else
                    if SupplierCondition_LT.Get(SupplierCondition_LT.Type::Customer, "Sell-to Customer No.", "BET FN Supplier Condition") then begin
                        if SupplierCondition_LT."Payment Terms Code" <> '' then   // BEDAV USC 17.07.14
                            Validate("Payment Terms Code", SupplierCondition_LT."Payment Terms Code");
                        if SupplierCondition_LT."Valuta Days" <> 0 then   // BEDAV USC 17.07.14
                            Validate("BET FN Value Date Days", SupplierCondition_LT."Valuta Days");
                        if SupplierCondition_LT."Fixed Due Date" <> 0D then
                            Validate("Due Date", SupplierCondition_LT."Fixed Due Date");
                        if SupplierCondition_LT.Season <> '' then
                            Validate("BET FN Order Season", SupplierCondition_LT.Season);
                        "BET FN Discount Type" := SupplierCondition_LT."Reducing Type";
                        "BET FN Discount 1 Pctg" := SupplierCondition_LT."1. Reduce %";
                        "BET FN Discount 2 Pctg" := SupplierCondition_LT."2. Reduce %";
                        "BET FN Discount 3 Pctg" := SupplierCondition_LT."3. Reduce %";
                        "BET FN Discount 4 Pctg" := SupplierCondition_LT."4. Reduce %";
                        "BET FN Discount 5 Pctg" := SupplierCondition_LT."5. Reduce %";
                        "BET FN Whole Discount Pctg" := SupplierCondition_LT."Whole Reduce %";
                        SalesHeaderFunctions_LC.CalculateReduce_FN(Rec);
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
                UpdateSalesLines(CopyStr(FieldCaption("BET FN Order Season"), 1, 100), false);

#pragma warning disable AL0432
                OnValidateOrderSeason(Rec, xRec);
#pragma warning restore AL0432
                BETFNOnValidateOrderSeason(Rec, xRec);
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
                SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
            begin
                SalesHeaderFunctions_LC.CalculateReduce_FN(Rec);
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
                SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
            begin
                SalesHeaderFunctions_LC.CalculateReduce_FN(Rec);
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
                SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
            begin
                SalesHeaderFunctions_LC.CalculateReduce_FN(Rec);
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
                SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
            begin
                SalesHeaderFunctions_LC.CalculateReduce_FN(Rec);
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
                SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
            begin
                SalesHeaderFunctions_LC.CalculateReduce_FN(Rec);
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
                SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
            begin
                SalesHeaderFunctions_LC.CalculateReduce_FN(Rec);
            end;
        }
        field(5079263; "BET FN Whole Discount Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Whole Discount %';
            DecimalPlaces = 1 : 5;
            ToolTip = 'Specifies the Whole Discount %.';
            trigger OnValidate()
            begin
                UpdateSalesLines(CopyStr(FieldCaption("BET FN Whole Discount Pctg"), 1, 100), false);
            end;
        }
        field(5079264; "BET FN Value Date Days"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Valuta Days';
            ToolTip = 'Specifies the Valuta Days.';
            trigger OnValidate()
            var
                MaximumValutaDaysErr: Label 'The maximum for valuta days is 365.';
            begin
                if "BET FN Value Date Days" > 365 then
                    Error(MaximumValutaDaysErr);

                if "Document Type" = "Document Type"::Order then begin
                    if CurrFieldNo = FieldNo("BET FN Value Date Days") then
                        TestField("Shipment Date");

                    if ("Shipment Date" <> 0D) and ("BET FN Value Date Days" <> 0) then
                        Validate("BET FN Value Date Date", "Shipment Date" + "BET FN Value Date Days")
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
            Caption = 'Valuta Date';
            ToolTip = 'Specifies the Valuta Date.';
            trigger OnValidate()
            begin
                if "Document Type" = "Document Type"::Order then begin
                    if CurrFieldNo = FieldNo("BET FN Value Date Date") then
                        TestField("Shipment Date");

                    if ("Shipment Date" <> 0D) and ("BET FN Value Date Date" <> 0D) then
                        "BET FN Value Date Days" := "BET FN Value Date Date" - "Shipment Date"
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
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));
            ToolTip = 'Specifies the Order Type.';
            trigger OnValidate()
            var
                OrderType_LT: Record "BET FN Order Type";
                SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
                OrderTypeRequiresInventoryCheckErr: Label 'The change was prevented because the order type %1 requires an inventory check.\\Changes in an order type without inventory check are allowed.', Comment = '%1';
            begin
                // BEDAV SF 22.04.15...
                if xRec."BET FN Order Type Variable" <> "BET FN Order Type Variable" then
                    if "BET FN Order Type Variable" <> '' then begin
                        OrderType_LT.Get(OrderType_LT.Type::Sale, "BET FN Order Type Variable");
                        if OrderType_LT."Check Availability" then
                            SalesHeaderFunctions_LC.ErrorIfSalesLinesExist_FN(Rec, FieldCaption("BET FN Order Type Variable"), StrSubstNo(OrderTypeRequiresInventoryCheckErr, "BET FN Order Type Variable"));
                    end else
                        SalesHeaderFunctions_LC.ErrorIfSalesLinesExist_FN(Rec, FieldCaption("BET FN Order Type Variable"), StrSubstNo(OrderTypeRequiresInventoryCheckErr, "BET FN Order Type Variable"));
                // ...BEDAV SF 22.04.15

                UpdateSalesLines(CopyStr(FieldCaption("BET FN Order Type Variable"), 1, 100), false);
            end;
        }
        #region [receiving-address]
        field(5079280; "BET FN Receiving Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Receiving Location Code.';
            trigger OnValidate()
            var
                BETFNSalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
            begin
                TestStatusOpen();
                BETFNSalesHeaderFunctions.FillReceivingAddressFromLocation(Rec);
            end;
        }
        field(5079281; "BET FN Receiving Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Name';
            ToolTip = 'Specifies the Receiving Name.';
        }
        field(5079282; "BET FN Receiving Name 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Name 2';
            ToolTip = 'Specifies the Receiving Name 2.';
        }
        field(5079283; "BET FN Receiving Address"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Address';
            ToolTip = 'Specifies the Receiving Address.';
        }
        field(5079284; "BET FN Receiving Address 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Address 2';
            ToolTip = 'Specifies the Receiving Address 2.';
        }
        field(5079285; "BET FN Receiving City"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving City';
            TableRelation = if ("BET FN Rec. Country/Region" = const('')) "Post Code".City
            else
            if ("BET FN Rec. Country/Region" = filter(<> '')) "Post Code".City where("Country/Region Code" = field("BET FN Rec. Country/Region"));

            ValidateTableRelation = false;
            ToolTip = 'Specifies the Receiving City.';
            trigger OnLookup()
            var
                PostCode: Record "Post Code";
            begin
#pragma warning disable AA0139
                PostCode.LookupPostCode("BET FN Receiving City", "BET FN Receiving Post Code", "BET FN Receiving County", "BET FN Rec. Country/Region");
#pragma warning restore AA0139
            end;

            trigger OnValidate()
            var
                PostCode: Record "Post Code";
            begin
                PostCode.ValidateCity("BET FN Receiving City", "BET FN Receiving Post Code", "BET FN Receiving County", "BET FN Rec. Country/Region", (CurrFieldNo <> 0) and GuiAllowed);
            end;
        }
        field(5079286; "BET FN Receiving Contact"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Contact';
            ToolTip = 'Specifies the Receiving Contact.';
        }
        field(5079287; "BET FN Receiving Post Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Post Code';
            TableRelation = if ("BET FN Rec. Country/Region" = const('')) "Post Code"
            else
            if ("BET FN Rec. Country/Region" = filter(<> '')) "Post Code" where("Country/Region Code" = field("BET FN Rec. Country/Region"));

            ValidateTableRelation = false;
            ToolTip = 'Specifies the Receiving Post Code.';
            trigger OnLookup()
            var
                PostCode: Record "Post Code";
            begin
#pragma warning disable AA0139
                PostCode.LookupPostCode("BET FN Receiving City", "BET FN Receiving Post Code", "BET FN Receiving County", "BET FN Rec. Country/Region");
#pragma warning restore AA0139
            end;

            trigger OnValidate()
            var
                PostCode: Record "Post Code";
            begin
                PostCode.ValidatePostCode("BET FN Receiving City", "BET FN Receiving Post Code", "BET FN Receiving County", "BET FN Rec. Country/Region", (CurrFieldNo <> 0) and GuiAllowed);
            end;
        }
        field(5079288; "BET FN Receiving County"; Text[30])
        {
            DataClassification = CustomerContent;
            CaptionClass = '5,1,' + "BET FN Rec. Country/Region";
            Caption = 'Receiving County';
            ToolTip = 'Specifies the Receiving County.';
        }
        field(5079289; "BET FN Rec. Country/Region"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Country/Region Code';
            TableRelation = "Country/Region";
            ToolTip = 'Specifies the Receiving Country/Region.';
            trigger OnValidate()
            var
                PostCode: Record "Post Code";
            begin
#pragma warning disable AA0139
                PostCode.CheckClearPostCodeCityCounty("BET FN Receiving City", "BET FN Receiving Post Code", "BET FN Receiving County", "BET FN Rec. Country/Region", xRec."BET FN Rec. Country/Region");
#pragma warning restore AA0139
            end;
        }
        #endregion [receiving-address]
        field(5079290; "BET FN Sales Channel Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Channel';
            TableRelation = "BET FN Sales Channel";
            ToolTip = 'Specifies the Sales Channel Code.';
            trigger OnValidate()
            var
                BETFNSalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
            begin
                BETFNSalesHeaderFunctions.CheckLocationForSalesChannel(Rec, true);
                BETFNSalesHeaderFunctions.SetSalesChannelValues(Rec);

                Rec.CreateDimFromDefaultDim(Rec.FieldNo("BET FN Sales Channel Code"));
            end;
        }
        field(5079291; "BET FN Create WS on Release"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Warehouse Shipment on Release';
        }
        field(5079292; "BET FN In-house Collection"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'In-house Collection';
        }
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
            var
                BETFNDocumentCommissionLn: Record "BET FN Document Commission Ln";
                ConfirmManagement: Codeunit "Confirm Management";
                UpdateSalesLines: Boolean;
                RecreateProvLinesMsg: Label 'If you change %1, the existing commission lines will be deleted and new commission lines based on the new information on the header will be created.\\Do you want to continue?', Comment = '%1: FieldCaption';
            begin
                Rec.TestField(Status, Rec.Status::Open);

                if (Rec."BET FN Agent No" <> xRec."BET FN Agent No") and
                  (Rec."BET FN Agent No" <> '')
                then begin
                    BETFNDocumentCommissionLn.Reset();
                    BETFNDocumentCommissionLn.SetRange("Document Type", Rec."Document Type");
                    BETFNDocumentCommissionLn.SetRange("Document No.", Rec."No.");
                    if BETFNDocumentCommissionLn.IsEmpty() then
                        UpdateSalesLines := true
                    else
                        if GetHideValidationDialog() then
                            UpdateSalesLines := true
                        else
                            UpdateSalesLines := ConfirmManagement.GetResponse(StrSubstNo(RecreateProvLinesMsg, Rec.FieldCaption("BET FN Agent No")), false);
                end;

                if UpdateSalesLines then
                    UpdateSalesLines(CopyStr(FieldCaption("BET FN Agent No"), 1, 100), false);
            end;
        }
        field(5079362; "BET FN Option Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Option Order';
            ToolTip = 'Specifies if the document is an Option Order.';
            trigger OnValidate()
            begin
                UpdateSalesLines(CopyStr(FieldCaption("BET FN Option Order"), 1, 100), false);
            end;
        }
        field(5079363; "BET FN Option Order End Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Option Order End Date';
            ToolTip = 'Specifies the ending date of the Option Order.';
            trigger OnValidate()
            begin
                UpdateSalesLines(CopyStr(FieldCaption("BET FN Option Order End Date"), 1, 100), false);
            end;
        }
        field(5079364; "BET FN Customer Type"; Enum "BET FN Customer Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Type';
            ToolTip = 'Specifies the Customer Type.';
            trigger OnValidate()
            begin
                UpdateSalesLines(CopyStr(FieldCaption("BET FN Customer Type"), 1, 100), false);
            end;
        }
        field(5079365; "BET FN Business Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Business Type';
            Editable = false;
            OptionCaption = 'Whole Sale,Retail';
            OptionMembers = "Whole Sale",Retail;
            ToolTip = 'Specifies the Business Type.';
            trigger OnValidate()
            begin
                UpdateSalesLines(CopyStr(FieldCaption("BET FN Business Type"), 1, 100), false);
            end;
        }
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
                UpdateSalesLines(CopyStr(FieldCaption("BET FN Order Type Fix"), 1, 100), false);
            end;
        }
        field(5079376; "BET FN Priority"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Priority';
            ToolTip = 'Specifies the Priority.';
            trigger OnValidate()
            var
                SalesLine_LT: Record "Sales Line";
            begin
                SalesLine_LT.Reset();
                SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
                SalesLine_LT.SetRange("Document Type", "Document Type");
                SalesLine_LT.SetRange("Document No.", "No.");
                if not SalesLine_LT.IsEmpty() then
                    SalesLine_LT.ModifyAll("BET FN Priority", "BET FN Priority");
            end;
        }
        field(5079381; "BET FN Order Quantity"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("Sales Line".Quantity where("Document Type" = field("Document Type"),
                                                           "Document No." = field("No.")));
            Caption = 'Order Quantity';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Order Quantity.';
        }
        field(5079382; "BET FN Outstanding Order Qty"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("Sales Line"."Outstanding Quantity" where("Document Type" = field("Document Type"),
                                                                         "Document No." = field("No.")));
            Caption = 'Outstanding Order Quantity';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Outstanding Order Quantity.';
        }
        field(5079383; "BET FN Order Amount"; Decimal)
        {

            CalcFormula = sum("Sales Line".Amount where("Document Type" = field("Document Type"),
                                                         "Document No." = field("No.")));
            Caption = 'Order Amount';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Order Amount.';
        }
        field(5079384; "BET FN Net Outstanding Ord Amt"; Decimal)
        {

            CalcFormula = sum("Sales Line"."BET FN Net Outstanding Amount" where("Document Type" = field("Document Type"),
                                                                           "Document No." = field("No.")));
            Caption = 'Net Outstanding Order Amount';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Net Outstanding Order Amount.';
        }
        field(5079385; "BET FN Outstanding Qty Base"; Decimal)
        {

            CalcFormula = sum("Sales Line"."Outstanding Qty. (Base)" where("Document Type" = field("Document Type"),
                                                                            "Document No." = field("No."),
                                                                            "Location Code" = field("Location Filter")));
            Caption = 'Outstanding Qty. (Base)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079386; "BET FN Outstd Amt Incl VAT LCY"; Decimal)
        {

            AutoFormatType = 1;
            CalcFormula = sum("Sales Line"."Outstanding Amount (LCY)" where("Document Type" = field("Document Type"),
                                                                             "Document No." = field("No.")));
            Caption = 'Outstanding Amt.incl. VAT(LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079387; "BET FN Amount To Inv Incl VAT"; Decimal)
        {

            CalcFormula = sum("Sales Line".Amount where("Document Type" = field("Document Type"),
                                                         "Document No." = field("No."),
                                                         "Location Code" = field("Location Filter")));
            Caption = 'Amount to invoice incl VAT';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079388; "BET FN Amt To Inv Incl VAT LCY"; Decimal)
        {

            CalcFormula = sum("Sales Line".Amount where("Document Type" = field("Document Type"),
                                                         "Document No." = field("No."),
                                                         "Location Code" = field("Location Filter")));
            Caption = 'Amount to invoice inc VAT(LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079389; "BET FN Collective Delivery"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Collective Delivery';
            ToolTip = 'Specifies if Collective Delivery is used.';
        }
        #region [edi]
        field(5079442; "BET FN PRICAT Catalog"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'PRICAT Catalog';
            ToolTip = 'Specifies if this sales quote is used as an PRICAT Catalog.';
        }
        #endregion [edi]
        field(5079447; "BET FN Substitute Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Substitute Order';
            ToolTip = 'Specifies if the sales order is a Substitute Order.';
        }
        field(5079448; "BET FN From Return Order No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'From Return Order';
            TableRelation = "Sales Header"."No." where("Document Type" = const("Return Order"),
                                                        "No." = field("BET FN From Return Order No"));
        }
        field(5079449; "BET FN Last Modn User ID"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification User ID';
            Editable = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#15009 Pending removal - field will be replaced with System field';
            ObsoleteTag = '22.4';
        }
        field(5079450; "BET FN Last Modification Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification Date';
            Editable = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#15009 Pending removal - field will be replaced with System field';
            ObsoleteTag = '22.4';
        }
        field(5079451; "BET FN Last Modification Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification Time';
            Editable = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#15009 Pending removal - field will be replaced with System field';
            ObsoleteTag = '22.4';
        }
        field(5079452; "BET FN Deleted Manually"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Deleted manually';
        }
        field(5079453; "BET FN Customer Comment"; Boolean)
        {

            CalcFormula = exist("Comment Line" where("Table Name" = const(Customer),
                                                      "No." = field("Sell-to Customer No.")));
            Caption = 'Comment';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Customer Comment.';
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
        field(5079493; "BET FN Per Order One Whse Shpt"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Per Order one Whs.Shipment';
            ToolTip = 'Specifies that a warehouse shipment contains only lines from a single sales order and not from multiple sales orders.';
        }
        #region [intercompany]
        field(5232600; "BET FN Intercompany Source Co"; Text[30])
        {
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = Company;
            Caption = 'IC Source Company';
        }
        field(5232601; "BET FN Intercompany Src Subt"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source Subtype';
            Editable = false;
        }
        field(5232602; "BET FN Intercompany Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source No.';
            Editable = false;
        }
        field(5232603; "BET FN Intercompany Transac No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Transaction No.';
            Editable = false;
        }
        #endregion [intercompany]
        field(5232604; "BET FN Transfer Order No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Order No.';
            TableRelation = "Transfer Header";
        }

        #region [ic-drop-shipping]
        field(5232605; "BET FN Final Customer No."; Code[20])
        {
            Caption = 'Final Customer No.';
            DataClassification = CustomerContent;
            TableRelation = Customer;
        }
        field(5232606; "BET FN ICDS Company Name"; Text[30])
        {
            Caption = 'IC Drop Shipping Company Name';
            DataClassification = CustomerContent;
            TableRelation = Company;
        }
        field(5232607; "BET FN ICDS Sales Doc. No."; Code[20])
        {
            Caption = 'IC Drop Shipping Sales Doc. No.';
            DataClassification = CustomerContent;
        }
        field(5232608; "BET FN IC Drop Shipping"; Boolean)
        {
            Caption = 'IC Drop Shipping';
            DataClassification = CustomerContent;
        }
        #endregion [ic-drop-shipping]

        #region [shipping-agent-label]
        field(5232720; "BET FN Last Tracking ID"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Tracking ID';
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
        #endregion [shipping-agent-label]
        field(5407680; "BET FN Prepmt For Whse Shpt"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Prepayment for Whse. Shipm.';
            Editable = false;
        }
        field(5407699; "BET FN Need Freight Cost Check"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Need Freight Cost Check';
            Editable = false;
            ToolTip = 'Specifies if the freight costs need to be checked.';
        }
        field(5407700; "BET FN Freight Cost Checked"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Freight Cost Checked';
            ToolTip = 'Specifies if the freight costs were checked.';
            trigger OnValidate()
            var
                WasSetToMsg: Label '%1 and %2 was set to Date %3.', Comment = '%1, %2, %3';
            begin
                if "BET FN Freight Cost Checked" then
                    TestField("BET FN Need Freight Cost Check");

                if "BET FN Freight Cost Checked" then begin
                    Validate("Posting Date", WorkDate());
                    Validate("Document Date", WorkDate());
                    Message(WasSetToMsg, FieldCaption("Posting Date"), FieldCaption("Document Date"), Format(WorkDate()));
                end;
            end;
        }
        field(5407701; "BET FN Freight Cost From Shop"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Freight Cost From Shop';
        }
        field(5407702; "BET FN Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
        }
        field(5407703; "BET FN Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
        }
        field(5407704; "BET FN Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
        }
        #region [customer-block]
        field(5407705; "BET FN Customer Block Rsn Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Block Reason Code';
            TableRelation = "BET FN Customer Block Reason";
            ToolTip = 'Specifies the Customer Block Reason Code.';
        }
        field(5407706; "BET FN Customer Block Rsn Desc"; Text[50])
        {

            CalcFormula = lookup("BET FN Customer Block Reason".Description where(Code = field("BET FN Customer Block Rsn Code")));
            Caption = 'Customer Block Reason Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Customer Block Reason Description.';
        }
        #endregion [customer-block]
        field(5407707; "BET FN Source System ID"; Guid)
        {
            DataClassification = CustomerContent;
            Caption = 'Source System ID';
        }
        field(5407708; "BET FN Source Table No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Table No.';
        }
        field(5407709; "BET FN Source Record ID"; RecordId)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Record ID';
            ObsoleteState = Pending;
            ObsoleteReason = 'Pending removal';
            ObsoleteTag = '22.3';
        }
        #region [return-registration]
        field(5407710; "BET FN Return Type"; Option)
        {
            Caption = 'Return Type';
            DataClassification = CustomerContent;
            OptionMembers = Return,Complaint;
            OptionCaption = 'Return,Complaint';
            ToolTip = 'Specifies the type of the return order.';
        }
        field(5407711; "BET FN Return Registered"; Boolean)
        {
            Caption = 'Registered';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies if the return order was registered.';
        }
        field(5407712; "BET FN Return Refused"; Boolean)
        {
            Caption = 'Return refused';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies if the return was refused.';
        }
        field(5407713; "BET FN Retrieval Arranged"; Boolean)
        {
            Caption = 'Retrieval arranged';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies if a retrieval of the return was arranged.';
        }
        #endregion [return-registration]
        #region [component providing]
        field(5407832; "BET FN Component Prov Doc No"; Code[20])
        {

            Caption = 'Comp. Document No.';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Component Providing Hdr"."No.";
        }
        #endregion [component providing]
        #region [shadow-stock]
        field(5594090; "BET FN Shadow Loc Customer"; Boolean)
        {
            Caption = 'Shadow Location Customer';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the Shadow Location Customer.';
        }
        field(5594091; "BET FN Shadow Location Code"; Code[10])
        {
            Caption = 'Shadow Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location where("BET FN Shadow Location" = const(true),
                                           "Use As In-Transit" = const(false));
            ToolTip = 'Specifies the Shadow Location Code.';
        }
        field(5594092; "BET FN Shadow Location Desc"; Text[50])
        {
            CalcFormula = lookup(Location."BET FN Description" where(Code = field("BET FN Shadow Location Code")));
            Caption = 'Shadow Location Description';
            FieldClass = FlowField;
            Editable = false;
        }
        #endregion [shadow-stock]
    }

    keys
    {
        key("BET FN Key10"; Status, "Shipment Date", "Responsibility Center")
        {
        }
        key("BET FN Key11"; "Document Date")
        {
        }
        key("BET FN Key12"; "Shipment Date", Status, "Location Code", "Responsibility Center")
        {
        }
        key(BETFNKey13; "BET FN Attached To Blk Ord No")
        {
        }
    }

    [Obsolete('#25904 Pending removal - replaced by procedure BETFNOnValidateOrderSeason', '22.1')]
    [IntegrationEvent(false, false)]
    local procedure OnValidateOrderSeason(var SalesHeader: Record "Sales Header"; xSalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure BETFNOnValidateOrderSeason(var SalesHeader: Record "Sales Header"; xSalesHeader: Record "Sales Header")
    begin
    end;
}
