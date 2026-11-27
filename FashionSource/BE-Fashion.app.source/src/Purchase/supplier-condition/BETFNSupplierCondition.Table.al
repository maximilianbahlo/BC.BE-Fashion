/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079255 "BET FN Supplier Condition"
{
    // BET TK 13.06.19 #970 Reduce % Felder auf 1:2 Decimalstellen gestellt

    Caption = 'Supply Condition';
    DrillDownPageId = "BET FN Supplier Conditions";
    LookupPageId = "BET FN Supplier Conditions";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "Vendor" = r;

    fields
    {
        field(1; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            NotBlank = true;
            TableRelation = if (Type = const(Vendor)) Vendor
            else
            if (Type = const(Customer)) Customer;
            ToolTip = 'Specifies the Source No.';
        }
        field(2; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the Code.';
        }
        field(3; Season; Code[10])
        {
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Season.';
        }
        field(4; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = 'Vendor,Customer';
            OptionMembers = Vendor,Customer;
        }
        field(5; "Def. Order Type (fix)"; Option)
        {
            Caption = 'Def. Order Type (fix)';
            OptionCaption = ',Preorder,Immediatly Order,Sample,Special';
            OptionMembers = " ",Preorder,"Immediatly Order",Sample,Special;
            ObsoleteState = Removed;
            ObsoleteReason = '#27081 Removed - field will be removed in the future.';
            ObsoleteTag = '22.4';
            ToolTip = 'Specifies the default Order Type (fix).';
        }
        field(7; "Payment Terms Code"; Code[10])
        {
            Caption = 'Payment Terms Code';
            TableRelation = "Payment Terms";
            ToolTip = 'Specifies the Payment Terms Code.';
        }
        field(8; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(9; "Reducing Type"; Option)
        {
            Caption = 'Reducing Type';
            InitValue = "Chain Discount";
            OptionCaption = 'Addition,Chain Discount';
            OptionMembers = Addition,"Chain Discount";
            ToolTip = 'Specifies the Reducing Type.';
            trigger OnValidate()
            begin
                CalculateDiscount();
            end;
        }
        field(10; "1. Reduce %"; Decimal)
        {
            BlankZero = true;
            Caption = '1. Reduce %';
            DecimalPlaces = 1 : 2;
            ToolTip = 'Specifies the 1st percentage reduction.';
            trigger OnValidate()
            begin
                CalculateDiscount();
            end;
        }
        field(11; "2. Reduce %"; Decimal)
        {
            BlankZero = true;
            Caption = '2. Reduce %';
            DecimalPlaces = 1 : 2;
            ToolTip = 'Specifies the 2nd percentage reduction.';
            trigger OnValidate()
            begin
                CalculateDiscount();
            end;
        }
        field(12; "3. Reduce %"; Decimal)
        {
            BlankZero = true;
            Caption = '3. Reduce %';
            DecimalPlaces = 1 : 2;
            ToolTip = 'Specifies the 3rd percentage reduction.';
            trigger OnValidate()
            begin
                CalculateDiscount();
            end;
        }
        field(15; "4. Reduce %"; Decimal)
        {
            BlankZero = true;
            Caption = '4. Reduce %';
            DecimalPlaces = 1 : 2;
            ToolTip = 'Specifies the 4th percentage reduction.';
            trigger OnValidate()
            begin
                CalculateDiscount();
            end;
        }
        field(16; "5. Reduce %"; Decimal)
        {
            BlankZero = true;
            Caption = '5. Reduce %';
            DecimalPlaces = 1 : 2;
            ToolTip = 'Specifies the 5th percentage reduction.';
            trigger OnValidate()
            begin
                CalculateDiscount();
            end;
        }
        field(18; "Valuta Days"; Integer)
        {
            Caption = 'Valuta-Days';
            ToolTip = 'Specifies the Valuta Days.';
            ObsoleteState = Pending;
            ObsoleteReason = 'AB#29050: Fashion Valuta solution replaced by OPPLUS Valuta calculation.';
            ObsoleteTag = '28.4';
            trigger OnValidate()
            var
                TooManyValutaDaysErr: Label 'Too many Valuta Days.';
            begin
                if "Valuta Days" > 365 then
                    Error(TooManyValutaDaysErr);
            end;
        }
        field(19; "Fixed Due Date"; Date)
        {
            Caption = 'Fixed Due Date';
            ToolTip = 'Specifies the Fixed Due Date.';
            ObsoleteState = Pending;
            ObsoleteReason = 'AB#29050: Fashion Valuta solution replaced by OPPLUS Valuta calculation.';
            ObsoleteTag = '28.4';
            trigger OnValidate()
            begin
                TestField("Payment Terms Code", '');
            end;
        }
        field(20; "Whole Reduce %"; Decimal)
        {
            BlankZero = true;
            Caption = 'Whole Reduce %';
            DecimalPlaces = 1 : 5;
            Editable = false;
            ToolTip = 'Specifies the total percentage reduction.';
            trigger OnValidate()
            begin
                "1. Reduce %" := "Whole Reduce %";
                "2. Reduce %" := 0;
                "3. Reduce %" := 0;
                "4. Reduce %" := 0;
                "5. Reduce %" := 0;
                CalculateDiscount();
            end;
        }
        field(30; "Vendor Labelling"; Boolean)
        {
            Caption = 'Vendor Labelling';
            ToolTip = 'Specifies the Vendor Labelling.';
        }
        field(31; "Program"; Code[20])
        {
            Caption = 'Program';
            TableRelation = "BET FN Programs Assigned".Program where("Vendor No." = field("Source No."));
        }
        field(32; Brand; Code[10])
        {
            Caption = 'Brand Code';
            TableRelation = if ("Use Of Master Data" = const("Extended Master Data")) "BET FN Brands Assigned"."Brand Code" where("Vendor No." = field("Source No."))
            else
            if ("Use Of Master Data" = const("Master Data")) "BET FN Brand".Code;
        }
        field(101; "Agent No."; Code[20])
        {
            Caption = 'Agent No.';
            TableRelation = "BET FN Agent";
            ToolTip = 'Specifies the Agent No.';
            ObsoleteState = Pending;
            ObsoleteReason = '#36047 Pending removal - agent is no longer used on supplier conditions (will be removed in 31.0)';
            ObsoleteTag = '29.0';
            trigger OnValidate()
            begin
                GetCurrency();
            end;
        }
        field(102; "Shipment Method Code"; Code[10])
        {
            Caption = 'Shipment Method Code';
            TableRelation = "Shipment Method";
            ToolTip = 'Specifies the Shipment Method Code.';
        }
        field(103; Conversion; Decimal)
        {
            Caption = 'Conversion';
            InitValue = 1;
        }
        field(104; "Duty free"; Text[50])
        {
            Caption = 'Duty free';
            ToolTip = 'Specifies the Duty free.';
        }
        field(105; "Shipment Plan"; Code[10])
        {
            Caption = 'Shipment Plan';
            DateFormula = true;
            ToolTip = 'Specifies the Shipment Plan.';
        }
        field(106; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
            ToolTip = 'Specifies the Currency Code.';
            trigger OnValidate()
            begin
                GetExchangeRate(Rec);
            end;
        }
        field(107; Factor; Decimal)
        {
            Caption = 'Factor';
            DecimalPlaces = 0 : 15;
        }
        field(108; "Entry/Exit Point"; Code[10])
        {
            Caption = 'Entry/Exit Point';
            TableRelation = "Entry/Exit Point";
            ToolTip = 'Specifies the Entry/Exit Point.';
        }
        field(109; "Start Date"; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the Start Date.';
            trigger OnValidate()
            begin
                GetCurrency();
                GetExchangeRate(Rec);
            end;
        }
        field(110; "Use Of Master Data"; Enum "Use Of Master Data")
        {
            Caption = 'Use of Master Data';
            ToolTip = 'Specifies the master data mode used to determine which brand master data is applied for this supplier condition.';
        }

    }

    keys
    {
        key(Key1; Type, "Source No.", "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        InventorySetup: Record "Inventory Setup";
    begin
        InventorySetup.Get();
        Rec.Validate("Use Of Master Data", InventorySetup."BET FN Use Of Master Data");
    end;

    trigger OnDelete()
    var
        FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
        RecRefToCheck_LTR: RecordRef;
    begin
        RecRefToCheck_LTR.GetTable(Rec);
        FashionCheckMgt_LC.CheckDelete(RecRefToCheck_LTR);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    /// <summary>
    /// CalculateDiscount.
    /// </summary>
    procedure CalculateDiscount()
    begin
        case "Reducing Type" of
            "Reducing Type"::Addition:
                "Whole Reduce %" := "1. Reduce %" +
                                    "2. Reduce %" +
                                    "3. Reduce %" +
                                    "4. Reduce %" +
                                    "5. Reduce %";

            "Reducing Type"::"Chain Discount":
                "Whole Reduce %" := (1 - (1 - "1. Reduce %" / 100) *
                                         (1 - "2. Reduce %" / 100) *
                                         (1 - "3. Reduce %" / 100) *
                                         (1 - "4. Reduce %" / 100) *
                                         (1 - "5. Reduce %" / 100)
                                          ) * 100;
        end;
    end;

    /// <summary>
    /// GetCurrency.
    /// </summary>
    procedure GetCurrency()
    var
        Vendor_LT: Record Vendor;
    begin
        if "Source No." <> '' then
            if "Currency Code" = '' then begin
                Vendor_LT.Get("Source No.");
                "Currency Code" := Vendor_LT."Currency Code";
            end;
    end;

    /// <summary>
    /// GetExchangeRate.
    /// </summary>
    /// <param name="SupplierConditions_PT">VAR Record "BET FN Supplier Condition".</param>
    procedure GetExchangeRate(var SupplierConditions_PT: Record "BET FN Supplier Condition")
    var
        CurrencyExchangeRate_LT: Record "Currency Exchange Rate";
    begin
        if (SupplierConditions_PT."Currency Code" <> '') and (SupplierConditions_PT."Start Date" <> 0D) and (Factor = 0) then
            Factor := CurrencyExchangeRate_LT.ExchangeRate(SupplierConditions_PT."Start Date", SupplierConditions_PT."Currency Code");
    end;
}

