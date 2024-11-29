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
    DrillDownPageId = "BET FN Retail Actions";
    LookupPageId = "BET FN Retail Actions";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            NotBlank = true;
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(2; "Action"; Code[20])
        {
            Caption = 'Action';
            NotBlank = true;
            TableRelation = Campaign;
            ToolTip = 'Specifies the Action.';
        }
        field(3; Description; Text[100])
        {

            CalcFormula = lookup(Campaign.Description where("No." = field(Action)));
            Caption = 'Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Description.';
        }
        field(4; "Page"; Integer)
        {
            Caption = 'Page';
            ToolTip = 'Specifies the Page.';
        }
        field(5; "Item Description"; Text[100])
        {

            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Item Description.';
        }
        field(17; "Current Inventory"; Decimal)
        {

            CalcFormula = sum("Item Ledger Entry".Quantity where("Item No." = field("Item No."),
                                                                  "Posting Date" = field(upperlimit("Date Filter"))));
            Caption = 'Current Inventory';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Current Inventory.';
        }
        field(18; "Date Filter"; Date)
        {

            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(19; "Quantity in Order"; Decimal)
        {

            CalcFormula = sum("Purchase Line"."Outstanding Quantity" where("Document Type" = const(Order),
                                                                            Type = const(Item),
                                                                            "No." = field("Item No.")));
            Caption = 'Quantity in Order';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Quantity in Order.';
        }
        field(20; "Quantity Saled"; Decimal)
        {

            CalcFormula = - sum("Item Ledger Entry".Quantity where("Item No." = field("Item No."),
                                                                   "Entry Type" = const(Sale),
                                                                   "Posting Date" = field(upperlimit("Date Filter"))));
            Caption = 'Quantity Saled';
            DecimalPlaces = 0 : 0;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Quantity Saled.';
        }
        field(21; "Unit Price"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 2;
            Caption = 'Unit Price';
            MinValue = 0;
            ToolTip = 'Specifies the Unit Price.';
        }
        field(22; "Price Includes VAT"; Boolean)
        {
            Caption = 'Price Includes VAT';
            InitValue = true;
            ToolTip = 'Specifies if the price includes VAT.';
        }
        field(23; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
            ToolTip = 'Specifies the Currency Code.';
        }
        field(24; "Default Price"; Decimal)
        {

            CalcFormula = lookup(Item."Unit Price" where("No." = field("Item No.")));
            Caption = 'Default Price';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Default Price.';
        }
        field(25; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour Code.';
        }
        field(26; "Campaign Starting Date"; Date)
        {

            Caption = 'Campaign Starting Date';
            Description = 'beterna FD 05.09.18';
            Editable = false;
        }
        field(27; "Campaign Ending Date"; Date)
        {

            Caption = 'Campaign Ending Date';
            Description = 'beterna FD 05.09.18';
            Editable = false;
        }
        field(28; Status; Option)
        {

            Caption = 'Status';
            Description = 'beterna FD 05.09.18';
            Editable = false;
            OptionCaption = 'Open,Released,Finished';
            OptionMembers = Open,Released,Finished;
        }
        field(29; Canceled; Boolean)
        {

            Caption = 'Canceled';
            Description = 'beterna FD 05.09.18';
        }
        field(30; "Action Profit %"; Decimal)
        {

            Caption = 'Action Profit %';
            Description = 'beterna FD 05.09.18';
            ToolTip = 'Specifies the Action Profit %.';
        }
        field(31; "Gross Sales Profit %"; Decimal)
        {

            Caption = 'Gross Sales Profit %';
            Description = 'beterna FD 05.09.18';
            ToolTip = 'Specifies the Gross Sales Profit %.';
        }
        field(32; "Action Reduction %"; Decimal)
        {

            Caption = 'Action Reduction %';
            Description = 'beterna FD 05.09.18';
            MaxValue = 100;
            MinValue = 0;
            ToolTip = 'Specifies the Action Reduction %.';
        }
        field(33; "Rounded Prices"; Boolean)
        {

            Caption = 'Rounded Prices';
            Description = 'beterna FD 05.09.18';
        }
        field(34; "Vendor Item No."; Code[35])
        {

            Caption = 'Vendor Item No.';
            Description = 'beterna FD 05.09.18';
            ObsoleteState = Pending;
            ObsoleteReason = '#29271 Pending removal - field will be replaced with field Vendor Item No 50';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(35; "Enter Sequence No."; Integer)
        {

            Caption = 'Enter Sequence No.';
            Description = 'beterna FD 05.09.18';
        }
        field(36; "Unit Cost"; Decimal)
        {

            Caption = 'Unit Cost';
            Description = 'beterna FD 05.09.18';
        }
        field(37; "Campaign Unit Price"; Decimal)
        {

            Caption = 'Campaign Unit Price';
            Description = 'beterna FD 05.09.18';
            ToolTip = 'Specifies the Campaign Unit Price.';
        }
        field(38; "Expected Receipt Date"; Date)
        {

            Caption = 'Expected Receipt Date';
            Description = 'beterna FD 05.09.18';
            Editable = false;
            ToolTip = 'Specifies the Expected Receipt Date.';
        }
        field(39; "Order No."; Code[20])
        {

            Caption = 'Purchase Order No.';
            Description = 'beterna FD 05.09.18';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(40; Reduction; Decimal)
        {

            Caption = 'Reduction';
            DecimalPlaces = 1 : 1;
            Description = 'beterna FD 05.09.18';
        }
        field(41; "Vendor Item No. 50"; Code[50])
        {
            Caption = 'Vendor Item No.';
            ToolTip = 'Specifies the Vendor Item No.';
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
        ConfirmManagement: Codeunit "Confirm Management";
        ActivatePricesQst: Label 'Activate Prices?';
    begin
        if not ConfirmManagement.GetResponse(ActivatePricesQst, false) then
            exit;

        Campaign.TestField(Campaign."BET FN Price Relevant");

        CreateSalesPriceLinesV16(Campaign)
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
        if BETFNRetailActionAssigned.FindSet(true) then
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

