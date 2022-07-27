/// <summary>
/// [advice]
/// Modules: 
/// </summary>
table 5407690 "BET FN Receipt Difference"
{
    Caption = 'Receipt Differences';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(2; "Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Order No.';
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));

            trigger OnValidate()
            var
                PurchHeader_LT: Record "Purchase Header";
            begin
                if PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, "Order No.") then begin
                    "Buy-From Vendor No." := PurchHeader_LT."Buy-from Vendor No.";
                    "Pay-To Vendor No." := PurchHeader_LT."Pay-to Vendor No.";
                end;
            end;
        }
        field(3; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(4; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(5; "Correction Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Correction Quantity';
        }
        field(6; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
        }
        field(7; "Purch. Credit Memo Created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Credit Memo Created';
        }
        field(8; "Purch. Credit Memo No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Credit Memo No.';
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST("Credit Memo"));
        }
        field(9; Finished; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Finished';
        }
        field(10; "Buy-From Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Buy-from Vendor No.';
            TableRelation = Vendor;
        }
        field(11; "Pay-To Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Pay-to Vendor No.';
            TableRelation = Vendor;
        }
        field(12; "Entry Type"; Enum "Item Ledger Entry Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Entry Type';
            ValuesAllowed = "Positive Adjmt.", "Negative Adjmt.";
        }
        field(13; "Source Item Ledg. Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Item Ledg. Entry No.';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Order No.", "Item No.", "Variant Code", "Entry Type", "Purch. Credit Memo No.")
        {
            SumIndexFields = "Correction Quantity";
        }
        key(Key3; "Order No.", "Buy-From Vendor No.", "Pay-To Vendor No.", "Item No.", "Variant Code", "Entry Type", "Posting Date")
        {
            SumIndexFields = "Correction Quantity";
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        ReceiptDifferences_LT: Record "BET FN Receipt Difference";
    begin
        if "Entry No." = 0 then begin
            ReceiptDifferences_LT.LockTable();
            if ReceiptDifferences_LT.Find('+') then
                "Entry No." := ReceiptDifferences_LT."Entry No." + 1
            else
                "Entry No." := 1;
        end;
    end;

    procedure GetCostAmountActual(): Decimal
    var
        ValueEntry_LT: Record "Value Entry";
    begin
        if "Source Item Ledg. Entry No." = 0 then
            exit(0);

        ValueEntry_LT.Reset();
        ValueEntry_LT.SetCurrentKey("Item Ledger Entry No.");
        ValueEntry_LT.SetRange("Item Ledger Entry No.", "Source Item Ledg. Entry No.");
        ValueEntry_LT.CalcSums("Cost Amount (Actual)");

        exit(ValueEntry_LT."Cost Amount (Actual)");
    end;
}

