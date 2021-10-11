/// <summary>
/// [retail-action]
/// Modules: 
/// </summary>
table 5079257 "BET FN Retail Action Assigned"
{
    // BEDAV USC 22.07.15 Item Description: Text30 => Text50
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // beterna FD 05.09.18  - Erweiterungen aus JF
    //                      - Erweiterung Primärschlüssel um Colour Code (Feld war bereits vorhanden)

    Caption = 'Retail Action Assigned';
    DrillDownPageID = "BET FN Retail Actions";
    LookupPageID = "BET FN Retail Actions";

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            NotBlank = true;
            TableRelation = Item;
        }
        field(2; "Action"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Action';
            NotBlank = true;
            TableRelation = Campaign;
        }
        field(3; Description; Text[100])
        {

            CalcFormula = Lookup(Campaign.Description WHERE("No." = FIELD(Action)));
            Caption = 'Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(4; "Page"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Page';
        }
        field(5; "Item Description"; Text[100])
        {

            CalcFormula = Lookup(Item.Description WHERE("No." = FIELD("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(17; "Current Inventory"; Decimal)
        {

            CalcFormula = Sum("Item Ledger Entry".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                  "Posting Date" = FIELD(UPPERLIMIT("Date Filter"))));
            Caption = 'Current Inventory';
            Editable = false;
            FieldClass = FlowField;
        }
        field(18; "Date Filter"; Date)
        {

            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(19; "Quantity in Order"; Decimal)
        {

            CalcFormula = Sum("Purchase Line"."Outstanding Quantity" WHERE("Document Type" = CONST(Order),
                                                                            Type = CONST(Item),
                                                                            "No." = FIELD("Item No.")));
            Caption = 'Quantity in Order';
            Editable = false;
            FieldClass = FlowField;
        }
        field(20; "Quantity Saled"; Decimal)
        {

            CalcFormula = - Sum("Item Ledger Entry".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                   "Entry Type" = CONST(Sale),
                                                                   "Posting Date" = FIELD(UPPERLIMIT("Date Filter"))));
            Caption = 'Quantity Saled';
            DecimalPlaces = 0 : 0;
            Editable = false;
            FieldClass = FlowField;
        }
        field(21; "Unit Price"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 2;
            Caption = 'Unit Price';
            MinValue = 0;
        }
        field(22; "Price Includes VAT"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Price Includes VAT';
            InitValue = true;
        }
        field(23; "Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            TableRelation = Currency;
        }
        field(24; "Default Price"; Decimal)
        {

            CalcFormula = Lookup(Item."Unit Price" WHERE("No." = FIELD("Item No.")));
            Caption = 'Default Price';
            Editable = false;
            FieldClass = FlowField;
        }
        field(25; "Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(26; "Campaign Starting Date"; Date)
        {

            Caption = 'Campaign Starting Date';
            DataClassification = CustomerContent;
            Description = 'beterna FD 05.09.18';
            Editable = false;
        }
        field(27; "Campaign Ending Date"; Date)
        {

            Caption = 'Campaign Ending Date';
            DataClassification = CustomerContent;
            Description = 'beterna FD 05.09.18';
            Editable = false;
        }
        field(28; Status; Option)
        {

            Caption = 'Status';
            DataClassification = CustomerContent;
            Description = 'beterna FD 05.09.18';
            Editable = false;
            OptionCaption = 'Open,Released,Finished';
            OptionMembers = Open,Released,Finished;
        }
        field(29; Canceled; Boolean)
        {

            Caption = 'Canceled';
            DataClassification = CustomerContent;
            Description = 'beterna FD 05.09.18';
        }
        field(30; "Action Profit %"; Decimal)
        {

            Caption = 'Action Profit %';
            DataClassification = CustomerContent;
            Description = 'beterna FD 05.09.18';
        }
        field(31; "Gross Sales Profit %"; Decimal)
        {

            Caption = 'Gross Sales Profit %';
            DataClassification = CustomerContent;
            Description = 'beterna FD 05.09.18';
        }
        field(32; "Action Reduction %"; Decimal)
        {

            Caption = 'Action Reduction %';
            DataClassification = CustomerContent;
            Description = 'beterna FD 05.09.18';
            MaxValue = 100;
            MinValue = 0;
        }
        field(33; "Rounded Prices"; Boolean)
        {

            Caption = 'Rounded Prices';
            DataClassification = CustomerContent;
            Description = 'beterna FD 05.09.18';
        }
        field(34; "Vendor Item No."; Code[35])
        {

            Caption = 'Vendor Item No.';
            DataClassification = CustomerContent;
            Description = 'beterna FD 05.09.18';
        }
        field(35; "Enter Sequence No."; Integer)
        {

            Caption = 'Enter Sequence No.';
            DataClassification = CustomerContent;
            Description = 'beterna FD 05.09.18';
        }
        field(36; "Unit Cost"; Decimal)
        {

            Caption = 'Unit Cost';
            DataClassification = CustomerContent;
            Description = 'beterna FD 05.09.18';
        }
        field(37; "Campaign Unit Price"; Decimal)
        {

            Caption = 'Campaign Unit Price';
            DataClassification = CustomerContent;
            Description = 'beterna FD 05.09.18';
        }
        field(38; "Expected Receipt Date"; Date)
        {

            Caption = 'Expected Receipt Date';
            DataClassification = CustomerContent;
            Description = 'beterna FD 05.09.18';
            Editable = false;
        }
        field(39; "Order No."; Code[20])
        {

            Caption = 'Purchase Order No.';
            DataClassification = CustomerContent;
            Description = 'beterna FD 05.09.18';
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(40; Reduction; Decimal)
        {

            Caption = 'Reduction';
            DataClassification = CustomerContent;
            DecimalPlaces = 1 : 1;
            Description = 'beterna FD 05.09.18';
        }
    }

    keys
    {
        key(Key1; "Item No.", "Action", "Colour Code")
        {
            Clustered = true;
        }
        key(Key2; "Action", "Page")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    procedure FashionCreateSalesPriceLines(Campaign: Record Campaign)
    var
        PriceCalculationMgt: Codeunit "Price Calculation Mgt.";
        ActivatePricesQst: Label 'Activate Prices?';
    begin
        if not Confirm(ActivatePricesQst, false) then
            exit;

        Campaign.TestField(Campaign."BET FN Price Relevant");


        if PriceCalculationMgt.IsExtendedPriceCalculationEnabled() then
            CreateSalesPriceLinesV16(Campaign)
        else
            CreateSalesPriceLinesV15(Campaign);
    end;

    procedure TestStatusOpen()
    var
        RetailActionMgt_LC: Codeunit "BET FN Retail Action Mgt";
    begin
        // beterna FD 05.09.18
        RetailActionMgt_LC.TestStatusOpen_RA(Rec);
    end;

    procedure CalcExpectedReceiptDate(var RetailActionAssigned_PT: Record "BET FN Retail Action Assigned")
    var
        RetailActionMgt_LC: Codeunit "BET FN Retail Action Mgt";
    begin
        // beterna FD 05.09.18
        RetailActionMgt_LC.CalcExpectedReceiptDate(RetailActionAssigned_PT);
    end;

    [Obsolete('Replaced by the new implementation (V16) of price calculation.', '19.08.2021 BE-Fashion 18.3')]
    local procedure CreateSalesPriceLinesV15(Campaign_PT: Record Campaign)
    var
        RetailAction_LT: Record "BET FN Retail Action Assigned";
        SalesPrice_LT: Record "Sales Price";
    begin
        RetailAction_LT.Reset();
        RetailAction_LT.SetRange(RetailAction_LT.Action, Campaign_PT."No.");
        if RetailAction_LT.Find('-') then
            repeat
                RetailAction_LT.TestField("Unit Price");
                RetailAction_LT.TestField("Campaign Unit Price");
                SalesPrice_LT.Init();
                SalesPrice_LT.Validate("Item No.", RetailAction_LT."Item No.");
                SalesPrice_LT.Validate("Sales Type", SalesPrice_LT."Sales Type"::Campaign);
                SalesPrice_LT.Validate("Sales Code", RetailAction_LT.Action);
                SalesPrice_LT.Validate("Starting Date", Campaign_PT."Starting Date");
                SalesPrice_LT."Currency Code" := RetailAction_LT."Currency Code";
                //SalesPrice_LT."Unit Price" := RetailAction_LT."Unit Price";
                SalesPrice_LT."Unit Price" := RetailAction_LT."Campaign Unit Price";  // beterna FD 05.09.18
                SalesPrice_LT."Price Includes VAT" := RetailAction_LT."Price Includes VAT";
                SalesPrice_LT."Ending Date" := Campaign_PT."Ending Date";
                SalesPrice_LT.Insert(true);
            until RetailAction_LT.Next() = 0;
    end;

    local procedure CreateSalesPriceLinesV16(Campaign: Record Campaign)
    var
        BETFNRetailActionAssigned: Record "BET FN Retail Action Assigned";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        NextLineNo: Integer;
    begin
        BETFNRetailActionAssigned.Reset();
        BETFNRetailActionAssigned.SetRange(BETFNRetailActionAssigned.Action, Campaign."No.");
        if BETFNRetailActionAssigned.FindSet(true, false) then
            BETFNHelpersPriceCalc.CreateOrUseDefaultPriceListHeader(PriceListHeader,
                                                            '', // Description
                                                            PriceListHeader."Source Group"::Customer, // SourceGroup
                                                            PriceListHeader."Source Type"::Campaign, // SourceType
                                                            Campaign."No.", // SourceNo
                                                            PriceListHeader."Price Type"::Sale, // PriceType
                                                            BETFNRetailActionAssigned."Currency Code", // CurrencyCode
                                                            Campaign."Starting Date", // StartingDate
                                                            0D, // EndingDate
                                                            PriceListHeader.Status::Active, // PriceStatus
                                                            PriceListHeader."Amount Type"::Any, // AmountType
                                                            Enum::"BET FN Price List Source Type"::"Retail Action", // BET FN Source Type
                                                            BETFNRetailActionAssigned.Action, // BET FN Source No
                                                            0, // BET FN Source Line No
                                                            BETFNRetailActionAssigned.SystemId, // BET FN Source ID
                                                            true); // SkipModify
        // #todo 18.1: flag für abweichende Zeilen setzen
        PriceListHeader.Modify();
        NextLineNo := BETFNHelpersPriceCalc.GetNextLineNo(PriceListHeader);
        repeat
            BETFNRetailActionAssigned.TestField("Unit Price");
            BETFNRetailActionAssigned.TestField("Campaign Unit Price");

            BETFNHelpersPriceCalc.CreatePriceListLine(PriceListLine,
                                                    NextLineNo, // LineNo
                                                    PriceListHeader.Code, // PriceListCode
                                                    PriceListHeader."Price Type", // PriceType
                                                    PriceListHeader."Source Type", // SourceType
                                                    '', // ParentSourceNo
                                                    Campaign."No.", // SourceNo
                                                    PriceListHeader."Amount Type", // AmountType
                                                    PriceListLine."Asset Type"::Item, // AssetType
                                                    BETFNRetailActionAssigned."Item No.", // AssetNo
                                                    '', // VariantCode
                                                    BETFNRetailActionAssigned."Campaign Starting Date", // StartingDate
                                                    0D, // EndingDate
                                                    BETFNRetailActionAssigned."Unit Price", // PriceValue
                                                    0, // DiscountValue
                                                    PriceListHeader.Status,
                                                    BETFNRetailActionAssigned."Currency Code", // CurrencyCode
                                                    '', // Unit of Measure Code
                                                    BETFNRetailActionAssigned."Unit Price", // Suggested Retail Price
                                                    true, // Price Including VAT
                                                    Enum::"BET FN Price List Source Type"::"Retail Action", // BET FN Source Type
                                                    BETFNRetailActionAssigned.Action, // BET FN Source No
                                                    0, // BET FN Source Line No
                                                    BETFNRetailActionAssigned.SystemId // BET FN Source ID
                                                    );
        until BETFNRetailActionAssigned.Next() = 0;
    end;
}

