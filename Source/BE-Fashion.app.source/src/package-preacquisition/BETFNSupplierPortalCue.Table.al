table 5581073 "BET FN Supplier Portal Cue"
{
    DataClassification = CustomerContent;
    Caption = 'Supplier Portal Cue';

    fields
    {
        field(1; "Primary Key"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Primary Key';
        }

        field(2; "Vendor No. Filter"; Code[20])
        {
            Caption = 'Vendor No. Filter';
            FieldClass = FlowFilter;
            TableRelation = Vendor;
        }

        field(3; "Open Package Preacquisitions"; Integer)
        {
            Caption = 'Open Package Preacquisitions';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("BET FN Package Preacqu. Header" where("Vendor No." = field("Vendor No. Filter"), Status = filter(<> Finished)));
        }

        field(4; "Open Whse. Rcpt. Freight Lists"; Integer)
        {
            Caption = 'Open Whse. Rcpt. Freight Lists';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("BET FN Whse. Rcpt. Freight H." where("Vendor No." = field("Vendor No. Filter"), Status = const(Open)));
        }

        field(5; "Released Whse. Rcpt. Fr. Lists"; Integer)
        {
            Caption = 'Released Whse. Rcpt. Freight Lists';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("BET FN Whse. Rcpt. Freight H." where("Vendor No." = field("Vendor No. Filter"), Status = const(Released)));
        }

        field(6; "Open Whse. Receipt Packages"; Integer)
        {
            Caption = 'Open Whse. Receipt Packages';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("BET FN Whse. Receipt P. Header" where("Vendor No." = field("Vendor No. Filter"), "Whse. Receipt Freight No." = const('')));
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }
}