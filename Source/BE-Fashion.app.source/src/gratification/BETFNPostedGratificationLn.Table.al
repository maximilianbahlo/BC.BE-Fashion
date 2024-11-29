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
    DrillDownPageId = "BET FN Gratification Lns Subp";
    LookupPageId = "BET FN Gratification Lns Subp";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Posted Grat Hdr";
            ToolTip = 'Specifies the Document No.';
        }
        field(2; "Contact No."; Code[20])
        {
            Caption = 'Contact No.';
            TableRelation = Contact;
            ToolTip = 'Specifies the Contact No.';
        }
        field(3; "Gratification Amount (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Gratification Amount (LCY)';
            ToolTip = 'Specifies the Gratification Amount (LCY).';
        }
        field(4; "Sales (LCY)"; Decimal)
        {

            AutoFormatType = 2;
            CalcFormula = sum("BET FN Gratification Entry"."Sales (LCY)" where("Document No." = field("Document No."),
                                                                         "Contact No." = field("Contact No.")));
            Caption = 'Sales (LCY)';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Sales (LCY).';
        }
        field(5; "Gratification %"; Decimal)
        {
            Caption = 'Gratification %';
            ToolTip = 'Specifies the Gratification %.';
        }
        field(6; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
        }
        field(10; Name; Text[100])
        {

            CalcFormula = lookup(Contact.Name where("No." = field("Contact No.")));
            Caption = 'Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Name.';
        }
        field(11; City; Text[30])
        {

            CalcFormula = lookup(Contact.City where("No." = field("Contact No.")));
            Caption = 'City';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the City.';
        }
        field(16; "No. Entries"; Integer)
        {

            CalcFormula = count("BET FN Gratification Entry" where("Document No." = field("Document No."),
                                                             "Contact No." = field("Contact No.")));
            Caption = 'No. Entries';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the No. Entries.';
        }
        field(21; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(22; "Source Document No."; Code[20])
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

            CalcFormula = average("BET FN Gratification Entry"."Gratification %" where("Document No." = field("Document No."),
                "Contact No." = field("Contact No.")));
            Caption = 'Calculated Gratification %';
            DecimalPlaces = 0 : 2;
            Editable = false;
            ToolTip = 'Specifies the Calculated Gratification %.';
            FieldClass = FlowField;
        }
        field(28; "Calculated Grat. Amount (LCY)"; Decimal)
        {

            CalcFormula = sum("BET FN Gratification Entry"."Gratification Amount (Exp.)" where("Document No." = field("Document No."),
                "Contact No." = field("Contact No.")));
            Caption = 'Calculated Grat. Amount (LCY)';
            FieldClass = FlowField;
            ToolTip = 'Specifies the Calculated Grat. Amount (LCY).';
            Editable = false;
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
            MaintainSiftIndex = false;
        }
        key(Key3; "Document No.", "Gratification Amount (LCY)")
        {
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
    }
}

