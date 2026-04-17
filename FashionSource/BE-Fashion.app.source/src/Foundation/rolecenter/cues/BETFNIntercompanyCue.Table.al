/// <summary>
/// [cues]
/// Modules: 
/// </summary>
table 5232607 "BET FN Intercompany Cue"
{
    Caption = 'IC Cue';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            NotBlank = true;
        }
        field(20; "Date Filter"; Date)
        {

            Caption = 'Date Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(100; "No. of IC Sales Orders"; Integer)
        {

            CalcFormula = count("Sales Header" where("BET FN Intercompany Source Co" = filter(<> ''),
                                                      "Posting Date" = field("Date Filter")));
            Caption = 'No. of IC Sales Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; "No. of IC Purch Orders"; Integer)
        {

            CalcFormula = count("Purchase Header" where("BET FN Intercompany Dest Co" = filter(<> ''),
                                                         "Posting Date" = field("Date Filter")));
            Caption = 'No. of IC Purch Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; "No. of IC Inbound Transactions"; Integer)
        {

            CalcFormula = count("IC Inbox Transaction" where("Posting Date" = field("Date Filter")));
            Caption = 'No. of IC Inbound Transactions';
            Editable = false;
            FieldClass = FlowField;
        }
        field(103; "No. of IC Outbound Transaction"; Integer)
        {

            CalcFormula = count("IC Outbox Transaction" where("Posting Date" = field("Date Filter")));
            Caption = 'No. of IC Outbound Transaction';
            Editable = false;
            FieldClass = FlowField;
        }
        field(104; "No. of hand. IC Inb. Transac."; Integer)
        {

            CalcFormula = count("Handled IC Inbox Trans." where("Posting Date" = field("Date Filter")));
            Caption = 'No. of hand. IC Inb. Transac.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(105; "No. of hand. IC Outb. Transac."; Integer)
        {

            CalcFormula = count("Handled IC Outbox Trans." where("Posting Date" = field("Date Filter")));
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

