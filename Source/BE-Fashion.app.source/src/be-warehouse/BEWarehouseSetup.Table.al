table 5232650 "BE.Warehouse Setup"
{
    // beterna USC 05.02.18 alle Nummernserie-Felder auf Code20 umgestellt (Upgrade NAV2018)

    Caption = 'BE.Warehouse Setup';
    LookupPageID = "BE.Warehouse Setup";

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(10; "Fashion Whse. Entry Posting"; Boolean)
        {
            Caption = 'Fashion Whse. Entry Posting';
        }
        field(11; "Unique Bin Code"; Boolean)
        {
            Caption = 'Unique Bin Code';
        }
        field(12; "Registering Date Type in Bin C"; Option)
        {
            Caption = 'Registering Date Type in Bin Content';
            Description = 'SCL';
            OptionCaption = 'First Entry,Last Entry';
            OptionMembers = "First Entry","Last Entry";
        }
        field(20; "Field Length Bin Level 1"; Integer)
        {
            Caption = 'Field Length Level 1 (District)';

            trigger OnValidate()
            begin
                FieldLengthBinLevel(Rec);
            end;
        }
        field(21; "Field Length Bin Level 2"; Integer)
        {
            Caption = 'Field Length Level 2 (Street)';

            trigger OnValidate()
            begin
                FieldLengthBinLevel(Rec);
            end;
        }
        field(22; "Field Length Bin Level 3"; Integer)
        {
            Caption = 'Field Length Level 3 (House)';

            trigger OnValidate()
            begin
                FieldLengthBinLevel(Rec);
            end;
        }
        field(23; "Field Length Bin Level 4"; Integer)
        {
            Caption = 'Field Length Level 4 (Floor)';

            trigger OnValidate()
            begin
                FieldLengthBinLevel(Rec);
            end;
        }
        field(24; "Field Length Bin Level 5"; Integer)
        {
            Caption = 'Field Length Level 5 (Flat)';

            trigger OnValidate()
            begin
                FieldLengthBinLevel(Rec);
            end;
        }
        field(25; "Field Length Bin Level 6"; Integer)
        {
            Caption = 'Field Length Level 6';

            trigger OnValidate()
            begin
                FieldLengthBinLevel(Rec);
            end;
        }
        field(30; "MDE Whse. J. Template"; Code[10])
        {
            Caption = 'MDE Whse. J. Template';
            TableRelation = "Warehouse Journal Template";
        }
        field(31; "MDE Whse. J. Batch Name"; Code[10])
        {
            Caption = 'MDE Whse. J. Batch Name';
            TableRelation = "Warehouse Journal Batch".Name WHERE("Journal Template Name" = FIELD("MDE Whse. J. Template"));
        }
        field(120; "Show Message or Error in Page"; Boolean)
        {
            Caption = 'Show Message or Error in Page';
        }
        field(121; "Style Expression Empty Text"; Text[30])
        {
            Caption = 'Style Expression Empty Text';
            ValuesAllowed = 'Standard', 'StandardAccent', 'Strong', 'StrongAccent', 'Attention', 'AttentionAccent', 'Favorable', 'Unfavorable', 'Ambiguous', 'Subordinate';
        }
        field(122; "Style Expression Entered Text"; Text[30])
        {
            Caption = 'Style Expression Entered Text';
            ValuesAllowed = 'Standard', 'StandardAccent', 'Strong', 'StrongAccent', 'Attention', 'AttentionAccent', 'Favorable', 'Unfavorable', 'Ambiguous', 'Subordinate';
        }
        field(123; "Phone Client Control Size"; Decimal)
        {
            Caption = 'Phone Client Control Size';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
        }
        field(500; "Date Filter"; Date)
        {
            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(501; "Location Filter"; Code[10])
        {
            Caption = 'Location Filter';
            FieldClass = FlowFilter;
            TableRelation = Location;
        }
        field(502; "MDE Picking max. No. of Whse."; Integer)
        {
            Caption = 'MDE Picking max. No. of Whse.';
            InitValue = 10;
        }
        field(503; "MDE Picking scan diff. Values"; Boolean)
        {
            Caption = 'MDE Picking scan diff. Values';
        }
        field(504; "Whse. Repl. max. Lines per D."; Integer)
        {
            BlankZero = true;
            Caption = 'Whse. Repl. max. Lines per D.';
        }
        field(505; "Whse. Repl. max. Qty. per D."; Decimal)
        {
            BlankZero = true;
            Caption = 'Whse. Repl. max. Qty. per D.';
            DecimalPlaces = 0 : 2;
        }
        field(506; "Whse. Repl. Nos."; Code[20])
        {
            Caption = 'Whse. Repl. Nos.';
            TableRelation = "No. Series";
        }
        field(507; "MDE Whs. Re. max. No. of Whse."; Integer)
        {
            Caption = 'MDE Whse. Activity Replenishment max. No. of Whse.';
            InitValue = 10;
        }
        field(508; "Max.Permitted Weight Deviation"; Decimal)
        {
            Caption = 'Max.Permitted Weight Deviation %';
            InitValue = 100;
            MaxValue = 100;
            MinValue = 0;
        }
        field(509; "Weight Shipment No Weight Che."; Boolean)
        {
            Caption = 'Weight Shipment non Weight Check';
        }
        field(510; "Inventory Posting - MDE Nos."; Code[20])
        {
            Caption = 'Inventory Posting - MDE Nos.';
            TableRelation = "No. Series".Code;
        }
        field(511; "MDE 2 Ste Pick - max. Docs s."; Integer)
        {
            Caption = 'MDE 2 Ste Pick - max. Docs shown';
            InitValue = 10;
        }
        field(800; "Scan Code Weight"; Code[20])
        {
            Caption = 'Scan Code Weight';
            Description = 'SCAN';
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

    [Scope('OnPrem')]
    procedure FieldLengthBinLevel(BEWarehouseSetup_PT: Record "BE.Warehouse Setup")
    var
        Bin_LT: Record Bin;
        MaxFieldLen_L: Integer;
        MaxNumberErr: Label 'Max. numer for bin levels are 20 signs.';
    begin
        MaxFieldLen_L := "Field Length Bin Level 1" + "Field Length Bin Level 2" + "Field Length Bin Level 3" + "Field Length Bin Level 4" + "Field Length Bin Level 5" + "Field Length Bin Level 6";

        if MaxStrLen(Bin_LT.Code) < MaxFieldLen_L then
            Error(MaxNumberErr);
    end;
}

