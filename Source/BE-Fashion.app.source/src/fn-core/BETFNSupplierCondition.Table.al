/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079255 "BET FN Supplier Condition"
{
    // BEDAV THK 10.02.16 - Verwendung prüfen vor dem Löschen
    // BET TK 13.06.19 #970 Reduce % Felder auf 1:2 Decimalstellen gestellt

    Caption = 'Supply Condition';
    DrillDownPageID = "BET FN Supplier Conditions";
    LookupPageID = "BET FN Supplier Conditions";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            NotBlank = true;
            TableRelation = if (Type = const(Vendor)) Vendor
            else
            if (Type = const(Customer)) Customer;
        }
        field(2; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            NotBlank = true;
        }
        field(3; Season; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
        }
        field(4; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            OptionCaption = 'Vendor,Customer';
            OptionMembers = Vendor,Customer;
        }
        field(5; "Def. Order Type (fix)"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Def. Order Type (fix)';
            OptionCaption = ',Preorder,Immediatly Order,Sample,Special';
            OptionMembers = " ",Preorder,"Immediatly Order",Sample,Special;
            ObsoleteState = Pending;
            ObsoleteReason = '#27081 Pending removal - field will be removed in the future.';
            ObsoleteTag = '22.4';
        }
        field(7; "Payment Terms Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Terms Code';
            TableRelation = "Payment Terms";

            trigger OnValidate()
            begin
                TestField("Fixed Due Date", 0D);
            end;
        }
        field(8; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(9; "Reducing Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Reducing Type';
            InitValue = "Chain Discount";
            OptionCaption = 'Addition,Chain Discount';
            OptionMembers = Addition,"Chain Discount";

            trigger OnValidate()
            begin
                CalculateDiscount();
            end;
        }
        field(10; "1. Reduce %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '1. Reduce %';
            DecimalPlaces = 1 : 2;

            trigger OnValidate()
            begin
                CalculateDiscount();
            end;
        }
        field(11; "2. Reduce %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '2. Reduce %';
            DecimalPlaces = 1 : 2;

            trigger OnValidate()
            begin
                CalculateDiscount();
            end;
        }
        field(12; "3. Reduce %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '3. Reduce %';
            DecimalPlaces = 1 : 2;

            trigger OnValidate()
            begin
                CalculateDiscount();
            end;
        }
        field(15; "4. Reduce %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '4. Reduce %';
            DecimalPlaces = 1 : 2;

            trigger OnValidate()
            begin
                CalculateDiscount();
            end;
        }
        field(16; "5. Reduce %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '5. Reduce %';
            DecimalPlaces = 1 : 2;

            trigger OnValidate()
            begin
                CalculateDiscount();
            end;
        }
        field(18; "Valuta Days"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Valuta-Days';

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
            DataClassification = CustomerContent;
            Caption = 'Fixed Due Date';

            trigger OnValidate()
            begin
                TestField("Payment Terms Code", '');
            end;
        }
        field(20; "Whole Reduce %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Whole Reduce %';
            DecimalPlaces = 1 : 5;
            Editable = false;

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
            DataClassification = CustomerContent;
            Caption = 'Vendor Labelling';
        }
        field(31; "Program"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Program';
            TableRelation = "BET FN Programs Assigned".Program where("Vendor No." = field("Source No."));
        }
        field(32; Brand; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Code';
            Description = 'USC 30.11.11 Text => Code';
            TableRelation = "BET FN Brands Assigned"."Brand Code" where("Vendor No." = field("Source No."));
        }
        field(101; "Agent No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            TableRelation = "BET FN Agent";

            trigger OnValidate()
            begin
                GetCurrency();
            end;
        }
        field(102; "Shipment Method Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Method Code';
            TableRelation = "Shipment Method";
        }
        field(103; Conversion; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Conversion';
            InitValue = 1;
        }
        field(104; "Duty free"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Duty free';
        }
        field(105; "Shipment Plan"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Plan';
            DateFormula = true;
        }
        field(106; "Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            TableRelation = Currency;

            trigger OnValidate()
            begin
                GetExchangeRate(Rec);
            end;
        }
        field(107; Factor; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Factor';
            DecimalPlaces = 0 : 15;
        }
        field(108; "Entry/Exit Point"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Entry/Exit Point';
            TableRelation = "Entry/Exit Point";
        }
        field(109; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Date';

            trigger OnValidate()
            begin
                GetCurrency();
                GetExchangeRate(Rec);
            end;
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

    trigger OnDelete()
    var
        FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
        RecRefToCheck_LTR: RecordRef;
    begin
        // BEDAV THK 10.02.16...
        RecRefToCheck_LTR.GetTable(Rec);
        FashionCheckMgt_LC.CheckDelete(RecRefToCheck_LTR);
        // ...BEDAV THK 10.02.16
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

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

    procedure GetExchangeRate(var SupplierConditions_PT: Record "BET FN Supplier Condition")
    var
        CurrencyExchangeRate_LT: Record "Currency Exchange Rate";
    begin
        if (SupplierConditions_PT."Currency Code" <> '') and (SupplierConditions_PT."Start Date" <> 0D) and (Factor = 0) then
            Factor := CurrencyExchangeRate_LT.ExchangeRate(SupplierConditions_PT."Start Date", SupplierConditions_PT."Currency Code");
    end;
}

