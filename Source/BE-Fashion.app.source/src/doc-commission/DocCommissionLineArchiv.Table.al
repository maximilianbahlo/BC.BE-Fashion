table 5079337 "Doc. Commission Line Archiv"
{
    Caption = 'Doc. Commission Line Archiv';
    DrillDownPageID = "Doc. Commission Lines Archive";
    LookupPageID = "Doc. Commission Lines Archive";

    fields
    {
        field(1; Type; Option)
        {
            Caption = 'Art';
            OptionCaption = 'Purchase,Sale';
            OptionMembers = Purchase,Sale;
        }
        field(2; "Document Type"; Option)
        {
            Caption = 'Document Type';
            NotBlank = true;
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order";
        }
        field(3; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            NotBlank = true;
            TableRelation = "Sales Header"."No." WHERE("Document Type" = FIELD("Document Type"));
        }
        field(4; "Document Line No."; Integer)
        {
            Caption = 'Document Line No.';
            NotBlank = true;
        }
        field(5; "Agent No."; Code[20])
        {
            Caption = 'Agent No.';
            NotBlank = true;
            TableRelation = Agent;
        }
        field(7; "Agent Name"; Text[50])
        {
            CalcFormula = Lookup (Agent.Description);
            Caption = 'Agent Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(8; "Version No."; Integer)
        {
            Caption = 'Version No.';
        }
        field(9; "Doc. No. Occurrence"; Integer)
        {
            Caption = 'Doc. No. Occurrence';
        }
        field(10; "Main Agent"; Boolean)
        {
            Caption = 'Main Agent';
            Editable = false;
        }
        field(14; "Commission Code"; Code[10])
        {
            Caption = 'Commission Code';
            TableRelation = Commission;
        }
        field(15; "Commission %"; Decimal)
        {
            Caption = 'Commission %';
        }
        field(16; "Manual Commission"; Boolean)
        {
            Caption = 'Manual Commission';
        }
        field(17; "Original Commission %"; Decimal)
        {
            Caption = 'Original Commission %';
        }
        field(18; "Original Commission Code"; Code[10])
        {
            Caption = 'Original Commission Code';
            TableRelation = Commission;
        }
        field(100; "Changed by"; Code[50])
        {
            Caption = 'Changed by';
            TableRelation = User."User Name";
        }
        field(101; "Changing Date"; DateTime)
        {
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

