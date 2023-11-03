/// <summary>
/// [gratification]
/// Modules: 
/// </summary>
table 5079243 "BET FN Posted Gratification Ln"
{
    // BEDAV THK 23.04.14 - komplett überarbeitet
    // beterna CLI 31.07.19 Code-Isolierung: TableRelation in Feld 25 "Voucher No." gelöscht (TableRelation auf Tabelle "Voucher" -> POS-Tabelle "Voucher" wurde gelöscht)

    Caption = 'Posted Gratification Line';
    DataCaptionFields = "Document No.";
    DrillDownPageID = "BET FN Gratification Lns Subp";
    LookupPageID = "BET FN Gratification Lns Subp";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN Posted Grat Hdr";
        }
        field(2; "Contact No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Contact No.';
            TableRelation = Contact;
        }
        field(3; "Gratification Amount (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Gratification Amount (LCY)';
        }
        field(4; "Sales (LCY)"; Decimal)
        {

            AutoFormatType = 2;
            CalcFormula = sum("BET FN Gratification Entry"."Sales (LCY)" where("Document No." = field("Document No."),
                                                                         "Contact No." = field("Contact No.")));
            Caption = 'Sales (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5; "Gratification %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Gratification %';
        }
        field(6; "Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date';
        }
        field(10; Name; Text[100])
        {

            CalcFormula = lookup(Contact.Name where("No." = field("Contact No.")));
            Caption = 'Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; City; Text[30])
        {

            CalcFormula = lookup(Contact.City where("No." = FIELD("Contact No.")));
            Caption = 'City';
            Editable = false;
            FieldClass = FlowField;
        }
        field(16; "No. Entries"; Integer)
        {

            CalcFormula = count("BET FN Gratification Entry" where("Document No." = field("Document No."),
                                                             "Contact No." = field("Contact No.")));
            Caption = 'No. Entries';
            Editable = false;
            FieldClass = FlowField;
        }
        field(21; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
        }
        field(22; "Source Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document No.';
        }
        field(25; "Voucher No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Voucher No.';
        }
        field(26; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            OptionCaption = 'Open,Released,Posted';
            OptionMembers = Open,Released,Posted;
        }
        field(27; "Calculated Gratification %"; Decimal)
        {

            CalcFormula = average("BET FN Gratification Entry"."Gratification %" where("Document No." = field("Document No."),
                                                                                 "Contact No." = field("Contact No.")));
            Caption = 'Calculated Gratification %';
            DecimalPlaces = 0 : 2;
            FieldClass = FlowField;
        }
        field(28; "Calculated Grat. Amount (LCY)"; Decimal)
        {

            CalcFormula = sum("BET FN Gratification Entry"."Gratification Amount (Exp.)" WHERE("Document No." = FIELD("Document No."),
                                                                                         "Contact No." = field("Contact No.")));
            Caption = 'Calculated Grat. Amount (LCY)';
            FieldClass = FlowField;
        }
        field(29; "Given Gratification (Expected)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Given Gratification (Expected)';
        }
        field(30; "Given Gratification (Actual)"; Decimal)
        {
            DataClassification = CustomerContent;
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

