table 5079243 "Posted Gratification Line"
{
    // BEDAV THK 23.04.14 - komplett überarbeitet
    // beterna CLI 31.07.19 Code-Isolierung: TableRelation in Feld 25 "Voucher No." gelöscht (TableRelation auf Tabelle "Voucher" -> POS-Tabelle "Voucher" wurde gelöscht)

    Caption = 'Posted Gratification Line';
    DataCaptionFields = "Document No.";
    DrillDownPageID = "Gratification Lines Subform";
    LookupPageID = "Gratification Lines Subform";

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Posted Gratification Header";
        }
        field(2; "Contact No."; Code[20])
        {
            Caption = 'Contact No.';
            TableRelation = Contact;
        }
        field(3; "Gratification Amount (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Gratification Amount (LCY)';
        }
        field(4; "Sales (LCY)"; Decimal)
        {
            AutoFormatType = 2;
            CalcFormula = Sum ("Gratification Entry"."Sales (LCY)" WHERE("Document No." = FIELD("Document No."),
                                                                         "Contact No." = FIELD("Contact No.")));
            Caption = 'Sales (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5; "Gratification %"; Decimal)
        {
            Caption = 'Gratification %';
        }
        field(6; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
        }
        field(10; Name; Text[100])
        {
            CalcFormula = Lookup (Contact.Name WHERE("No." = FIELD("Contact No.")));
            Caption = 'Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; City; Text[30])
        {
            CalcFormula = Lookup (Contact.City WHERE("No." = FIELD("Contact No.")));
            Caption = 'City';
            Editable = false;
            FieldClass = FlowField;
        }
        field(16; "No. Entries"; Integer)
        {
            CalcFormula = Count ("Gratification Entry" WHERE("Document No." = FIELD("Document No."),
                                                             "Contact No." = FIELD("Contact No.")));
            Caption = 'No. Entries';
            Editable = false;
            FieldClass = FlowField;
        }
        field(21; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(22; "Source Document No."; Code[10])
        {
            Caption = 'Source Document No.';
        }
        field(25; "Voucher No."; Code[20])
        {
            Caption = 'Voucher No.';
        }
        field(26; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Open,Released,Posted';
            OptionMembers = Open,Released,Posted;
        }
        field(27; "Calculated Gratification %"; Decimal)
        {
            CalcFormula = Average ("Gratification Entry"."Gratification %" WHERE("Document No." = FIELD("Document No."),
                                                                                 "Contact No." = FIELD("Contact No.")));
            Caption = 'Calculated Gratification %';
            DecimalPlaces = 0 : 2;
            FieldClass = FlowField;
        }
        field(28; "Calculated Grat. Amount (LCY)"; Decimal)
        {
            CalcFormula = Sum ("Gratification Entry"."Gratification Amount (Exp.)" WHERE("Document No." = FIELD("Document No."),
                                                                                         "Contact No." = FIELD("Contact No.")));
            Caption = 'Calculated Grat. Amount (LCY)';
            FieldClass = FlowField;
        }
        field(29; "Given Gratification (Expected)"; Decimal)
        {
            Caption = 'Given Gratification (Expected)';
        }
        field(30; "Given Gratification (Actual)"; Decimal)
        {
            Caption = 'Given Gratification (Actual)';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Contact No.")
        {
            Clustered = true;
            SumIndexFields = "Gratification Amount (LCY)";
        }
        key(Key2; "Contact No.", "Creation Date")
        {
            MaintainSIFTIndex = false;
        }
        key(Key3; "Document No.", "Gratification Amount (LCY)")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }
}

