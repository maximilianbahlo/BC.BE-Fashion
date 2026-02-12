table 5581073 "BET FN Supplier Portal Cue"
{
    DataClassification = CustomerContent;
    Caption = 'Supplier Portal Cue';
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Primary Key"; Integer)
        {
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
            ToolTip = 'Opens a list of all your not finished package acquisitions.';
        }

        field(4; "Open Whse. Rcpt. Freight Lists"; Integer)
        {
            Caption = 'Open Whse. Rcpt. Freight Lists';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("BET FN Whse. Rcpt. Freight H." where("Vendor No." = field("Vendor No. Filter"), Status = const(Open)));
            ToolTip = 'Opens a list of all your warehouse receipt freight lists in open status.';
        }

        field(5; "Released Whse. Rcpt. Fr. Lists"; Integer)
        {
            Caption = 'Released Whse. Rcpt. Freight Lists';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("BET FN Whse. Rcpt. Freight H." where("Vendor No." = field("Vendor No. Filter"), Status = const(Released)));
            ToolTip = 'Opens a list of all your warehouse receipt freight lists in released status.';
        }

        field(6; "Open Whse. Receipt Packages"; Integer)
        {
            Caption = 'Open Whse. Receipt Packages';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("BET FN Whse. Receipt P. Header" where("Vendor No." = field("Vendor No. Filter"), "Whse. Receipt Freight No." = const('')));
            ToolTip = 'Opens a list of all your warehouse receipt packages that are not related to a freight list.';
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