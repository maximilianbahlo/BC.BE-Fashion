table 5079338 "Posted Doc. Commission Line"
{
    // BEDAV SF 20.03.15 new field 20

    Caption = 'Posted Document Commission Line';
    DrillDownPageID = "Posted Doc. Commission Lines";
    LookupPageID = "Posted Doc. Commission Lines";

    fields
    {
        field(1; Type; Option)
        {
            Caption = 'Art';
            OptionCaption = 'Purchase,Sale';
            OptionMembers = Purchase,Sale;
        }
        field(2; "Source Document Type"; Option)
        {
            Caption = 'Document Type';
            NotBlank = true;
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order";
        }
        field(3; "Source Document No."; Code[20])
        {
            Caption = 'Document No.';
            NotBlank = true;
        }
        field(4; "Source Document Line No."; Integer)
        {
            Caption = 'Source Document Line No.';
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
            CalcFormula = Lookup (Agent.Description WHERE(Code = FIELD("Agent No.")));
            Caption = 'Vertretername';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Main Agent"; Boolean)
        {
            Caption = 'Main Agent';
            Editable = false;
        }
        field(11; "Posted Document No."; Code[20])
        {
            Caption = 'Posted Document No.';
        }
        field(12; "Posted Document Line No."; Integer)
        {
            Caption = 'Posted Document Line No.';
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
        field(20; "Commission From Posted Invoice"; Boolean)
        {
            Caption = 'Commission From Posted Invoice';
            Description = 'BEDAV SF 20.03.15';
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

