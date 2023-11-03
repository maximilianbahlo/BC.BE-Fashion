/// <summary>
/// [commission]
/// Modules: 
/// </summary>
table 5079324 "BET FN Commission Entry"
{
    // [commission]
    // 
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // beterna MTH 07.03.18 Neuer Key 5
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna MTH 02.05.18 Währungsfaktor vom Beleg

    Caption = 'Commission Entry';
    DrillDownPageID = "BET FN Commission Entries";
    LookupPageID = "BET FN Commission Entries";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(2; "Document Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Type';
            OptionCaption = ',Sales Invoice,Sales Credit Memo,Purchase Invoice,Purchase Credit Memo';
            OptionMembers = ,"Sales Invoice","Sales Credit Memo","Purchase Invoice","Purchase Credit Memo";
        }
        field(3; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = if ("Document Type" = const("Sales Invoice")) "Sales Invoice Header"
            else
            if ("Document Type" = const("Sales Credit Memo")) "Sales Cr.Memo Header";
        }
        field(4; "Document Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Line No.';
        }
        field(5; Amount; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount';
        }
        field(6; "Amount Including VAT"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Amount Including VAT';
        }
        field(7; "Amount (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount (LCY)';
        }
        field(8; "Amount Including VAT (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Amount Including VAT (LCY)';
        }
        field(9; "Discount Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Discount Amount';
        }
        field(10; "Discount Amount (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Discount Amount (LCY)';
        }
        field(11; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity';
        }
        field(12; "Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date';
        }
        field(13; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
        }
        field(14; "Commission %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Commission %';
        }
        field(15; "Manual Commission"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Manual Commission';
        }
        field(16; "Commission Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Commission Code';
            TableRelation = "BET FN Commission";
        }
        field(17; "Currency Code (Document)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code (Document)';
            TableRelation = Currency;
        }
        field(18; "Agent No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            TableRelation = "BET FN Agent";
        }
        field(19; "Sell-To Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sell-To Customer No.';
        }
        field(20; "Bill-to Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Bill-to Customer No.';
            TableRelation = Customer;
        }
        field(21; "Currency Factor (Document)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Factor (Document)';
            DecimalPlaces = 0 : 15;
            Description = 'beterna MTH 02.05.18';
        }
        field(23; "Sell-to Customer Name"; Text[100])
        {

            CalcFormula = lookup(Customer.Name where("No." = field("Sell-To Customer No.")));
            Caption = 'Sell-to Customer Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(25; "Source Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document No.';
        }
        field(26; "Source Order Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Order Date';
        }
        field(27; "Original Commission %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Original Commission %';
        }
        field(28; "Original Commission Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Original Commission Code';
            TableRelation = "BET FN Commission";
        }
        field(29; "Sales Person"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Person';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            Editable = false;
            TableRelation = "Salesperson/Purchaser".Code;
        }
        field(30; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(31; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
        }
        field(32; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }
        field(33; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
        }
        field(34; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(35; "Order Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Season';
            TableRelation = "BET FN Season";
        }
        field(100; "Created by"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Created by';
            TableRelation = User."User Name";
        }
        field(101; "Creating Date"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Creating Date';
        }
        field(102; "Commission captured"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Commission captured';
        }
        field(103; "Commission Calculation No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Commission Calculation No.';
            TableRelation = "BET FN Commission Calcu Hdr";
        }
        field(104; "Com. Calculation Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Commission Calculation Line No.';
        }
        field(105; "Commission posted"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Commission posted';
        }
        field(106; "Document Comm. Blocked"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Commission Blocked';
            Description = 'beterna MTH 07.03.18';
        }
        field(111; "Discount Amount Including VAT"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Discount Amount Including VAT';
        }
        field(112; "Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Discount %';
        }
        field(113; "Disc. Amount Incl. VAT (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Disc. Amount Incl. VAT (LCY)';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Commission captured")
        {
        }
        key(Key3; "Agent No.")
        {
        }
        key(Key4; "Document Type", "Document No.", "Document Line No.")
        {
            SumIndexFields = Amount, "Amount (LCY)", "Amount Including VAT", "Amount Including VAT (LCY)", "Discount Amount", "Discount Amount (LCY)";
        }
        key(Key5; "Agent No.", "Commission captured", "Document Type", "Document No.", "Document Line No.")
        {
            SumIndexFields = Amount, "Amount (LCY)", "Amount Including VAT", "Amount Including VAT (LCY)", "Discount Amount", "Discount Amount (LCY)";
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Entry No.", "Document No.", "Sell-To Customer No.")
        {
        }
    }

    trigger OnInsert()
    var
        CommissionEntry_LT: Record "BET FN Commission Entry";
        User: Record User;
    begin
        "Creating Date" := CurrentDateTime();
        User.Get(UserSecurityId());
        "Created by" := User."User Name";

        CommissionEntry_LT.Reset();
        if CommissionEntry_LT.FindLast() then;
        "Entry No." := CommissionEntry_LT."Entry No." + 1;
    end;
}

