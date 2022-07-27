/// <summary>
/// [commission]
/// Modules: 
/// </summary>
table 5079337 "BET FN Document Comm Ln Arch"
{
    Caption = 'Doc. Commission Line Archiv';
    DrillDownPageID = "BET FN Document Comm Lns Arch";
    LookupPageID = "BET FN Document Comm Lns Arch";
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
        field(2; "Document Type"; Enum "BET FN Doc Com Line Doc Typ")
        {
            DataClassification = CustomerContent;
            Caption = 'Document Type';
            NotBlank = true;
        }
        field(3; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            NotBlank = true;
            TableRelation = "Sales Header"."No." WHERE("Document Type" = FIELD("Document Type"));
        }
        field(4; "Document Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Line No.';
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

            CalcFormula = Lookup("BET FN Agent".Description);
            Caption = 'Agent Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(8; "Version No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Version No.';
        }
        field(9; "Doc. No. Occurrence"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Doc. No. Occurrence';
        }
        field(10; "Main Agent"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Main Agent';
            Editable = false;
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
        key(Key1; Type, "Document Type", "Document No.", "Document Line No.", "Version No.", "Doc. No. Occurrence", "Agent No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

