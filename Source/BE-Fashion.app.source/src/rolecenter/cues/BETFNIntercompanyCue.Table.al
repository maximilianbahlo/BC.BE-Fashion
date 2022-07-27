/// <summary>
/// [cues]
/// Modules: 
/// </summary>
table 5232607 "BET FN Intercompany Cue"
{
    Caption = 'IC Cue';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Primary Key';
        }
        field(20; "Date Filter"; Date)
        {

            Caption = 'Date Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(100; "No. of IC Sales Orders"; Integer)
        {

            CalcFormula = Count("Sales Header" WHERE("BET FN Intercompany Source Co" = FILTER(<> ''),
                                                      "Posting Date" = FIELD("Date Filter")));
            Caption = 'No. of IC Sales Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; "No. of IC Purch Orders"; Integer)
        {

            CalcFormula = Count("Purchase Header" WHERE("BET FN Intercompany Dest Co" = FILTER(<> ''),
                                                         "Posting Date" = FIELD("Date Filter")));
            Caption = 'No. of IC Purch Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; "No. of IC Inbound Transactions"; Integer)
        {

            CalcFormula = Count("IC Inbox Transaction" WHERE("Posting Date" = FIELD("Date Filter")));
            Caption = 'No. of IC Inbound Transactions';
            Editable = false;
            FieldClass = FlowField;
        }
        field(103; "No. of IC Outbound Transaction"; Integer)
        {

            CalcFormula = Count("IC Outbox Transaction" WHERE("Posting Date" = FIELD("Date Filter")));
            Caption = 'No. of IC Outbound Transaction';
            Editable = false;
            FieldClass = FlowField;
        }
        field(104; "No. of hand. IC Inb. Transac."; Integer)
        {

            CalcFormula = Count("Handled IC Inbox Trans." WHERE("Posting Date" = FIELD("Date Filter")));
            Caption = 'No. of hand. IC Inb. Transac.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(105; "No. of hand. IC Outb. Transac."; Integer)
        {

            CalcFormula = Count("Handled IC Outbox Trans." WHERE("Posting Date" = FIELD("Date Filter")));
            Caption = 'No. of hand. IC Outb. Transac.';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

