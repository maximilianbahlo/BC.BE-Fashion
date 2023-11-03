/// <summary>
/// [commission]
/// Modules: 
/// </summary>
table 5079338 "BET FN Posted Document Comm Ln"
{
    // BEDAV SF 20.03.15 new field 20

    Caption = 'Posted Document Commission Line';
    DrillDownPageID = "BET FN Posted Doc Comm Lns";
    LookupPageID = "BET FN Posted Doc Comm Lns";
    DataClassification = CustomerContent;

    fields
    {
        field(1; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Art';
            OptionCaption = 'Purchase,Sale';
            OptionMembers = Purchase,Sale;
        }
        field(2; "Source Document Type"; Enum "BET FN Doc Com Line Doc Typ")
        {
            DataClassification = CustomerContent;
            Caption = 'Document Type';
            NotBlank = true;
        }
        field(3; "Source Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            NotBlank = true;
        }
        field(4; "Source Document Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document Line No.';
            NotBlank = true;
        }
        field(5; "Agent No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            NotBlank = true;
            TableRelation = "BET FN Agent";
        }
        field(7; "Agent Name"; Text[50])
        {

            CalcFormula = lookup("BET FN Agent".Description where(Code = field("Agent No.")));
            Caption = 'Vertretername';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Main Agent"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Main Agent';
            Editable = false;
        }
        field(11; "Posted Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Document No.';
        }
        field(12; "Posted Document Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Document Line No.';
        }
        field(14; "Commission Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Commission Code';
            TableRelation = "BET FN Commission";
        }
        field(15; "Commission %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Commission %';
        }
        field(16; "Manual Commission"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Manual Commission';
        }
        field(17; "Original Commission %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Original Commission %';
        }
        field(18; "Original Commission Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Original Commission Code';
            TableRelation = "BET FN Commission";
        }
        field(20; "Commission From Posted Invoice"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Commission From Posted Invoice';
            Description = 'BEDAV SF 20.03.15';
        }
        field(100; "Changed by"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Changed by';
            TableRelation = User."User Name";
        }
        field(101; "Changing Date"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Changing Date';
            Editable = false;
        }
    }

    keys
    {
        key(Key1; Type, "Posted Document No.", "Posted Document Line No.", "Agent No.")
        {
            Clustered = true;
        }
        key(Key2; "Posted Document No.", "Posted Document Line No.", "Agent No.", Type)
        {
        }
    }

    fieldgroups
    {
    }
}

