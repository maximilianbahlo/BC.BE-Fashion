/// <summary>
/// [be-warehouse]
/// Modules: 
/// </summary>
table 5232650 "BET FN BE Warehouse Setup"
{
    // beterna USC 05.02.18 alle Nummernserie-Felder auf Code20 umgestellt (Upgrade NAV2018)

    Caption = 'BE.Warehouse Setup';
    LookupPageID = "BET FN BE Warehouse Setup";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Primary Key';
        }
        field(10; "Fashion Whse. Entry Posting"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Fashion Whse. Entry Posting';
        }
        field(11; "Unique Bin Code"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Unique Bin Code';
        }
        field(12; "Registering Date Type in Bin C"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Registering Date Type in Bin Content';
            Description = 'SCL';
            OptionCaption = 'First Entry,Last Entry';
            OptionMembers = "First Entry","Last Entry";
        }
        field(20; "Field Length Bin Level 1"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Field Length Level 1 (District)';

            trigger OnValidate()
            begin
                FieldLengthBinLevel(Rec);
            end;
        }
        field(21; "Field Length Bin Level 2"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Field Length Level 2 (Street)';

            trigger OnValidate()
            begin
                FieldLengthBinLevel(Rec);
            end;
        }
        field(22; "Field Length Bin Level 3"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Field Length Level 3 (House)';

            trigger OnValidate()
            begin
                FieldLengthBinLevel(Rec);
            end;
        }
        field(23; "Field Length Bin Level 4"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Field Length Level 4 (Floor)';

            trigger OnValidate()
            begin
                FieldLengthBinLevel(Rec);
            end;
        }
        field(24; "Field Length Bin Level 5"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Field Length Level 5 (Flat)';

            trigger OnValidate()
            begin
                FieldLengthBinLevel(Rec);
            end;
        }
        field(25; "Field Length Bin Level 6"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Field Length Level 6';

            trigger OnValidate()
            begin
                FieldLengthBinLevel(Rec);
            end;
        }
        field(30; "MDE Whse. J. Template"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'MDE Whse. J. Template';
            TableRelation = "Warehouse Journal Template";
        }
        field(31; "MDE Whse. J. Batch Name"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'MDE Whse. J. Batch Name';
            TableRelation = "Warehouse Journal Batch".Name WHERE("Journal Template Name" = FIELD("MDE Whse. J. Template"));
        }
        field(120; "Show Message or Error in Page"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show Message or Error in Page';
        }
        field(121; "Style Expression Empty Text"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Style Expression Empty Text';
            ValuesAllowed = 'Standard', 'StandardAccent', 'Strong', 'StrongAccent', 'Attention', 'AttentionAccent', 'Favorable', 'Unfavorable', 'Ambiguous', 'Subordinate';
        }
        field(122; "Style Expression Entered Text"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Style Expression Entered Text';
            ValuesAllowed = 'Standard', 'StandardAccent', 'Strong', 'StrongAccent', 'Attention', 'AttentionAccent', 'Favorable', 'Unfavorable', 'Ambiguous', 'Subordinate';
        }
        field(123; "Phone Client Control Size"; Decimal)
        {
            DataClassification = CustomerContent;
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
            DataClassification = CustomerContent;
            Caption = 'MDE Picking max. No. of Whse.';
            InitValue = 10;
        }
        field(503; "MDE Picking scan diff. Values"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'MDE Picking scan diff. Values';
        }
        field(504; "Whse. Repl. max. Lines per D."; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Whse. Repl. max. Lines per D.';
        }
        field(505; "Whse. Repl. max. Qty. per D."; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Whse. Repl. max. Qty. per D.';
            DecimalPlaces = 0 : 2;
        }
        field(506; "Whse. Repl. Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Repl. Nos.';
            TableRelation = "No. Series";
        }
        field(507; "MDE Whs. Re. max. No. of Whse."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'MDE Whse. Activity Replenishment max. No. of Whse.';
            InitValue = 10;
        }
        field(508; "Max.Permitted Weight Deviation"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Max.Permitted Weight Deviation %';
            InitValue = 100;
            MaxValue = 100;
            MinValue = 0;
        }
        field(509; "Weight Shipment No Weight Che."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Weight Shipment non Weight Check';
        }
        field(510; "Inventory Posting - MDE Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory Posting - MDE Nos.';
            TableRelation = "No. Series".Code;
        }
        field(511; "MDE 2 Ste Pick - max. Docs s."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'MDE 2 Ste Pick - max. Docs shown';
            InitValue = 10;
        }
        field(512; "MDE Disable Sound Feedback"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'MDE Disable Sound Feedback';
        }
        field(800; "Scan Code Weight"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Scan Code Weight';
            Description = 'SCAN';
        }

        field(801; "Play Conf. Sound"; Boolean)
        {
            Caption = 'Play Conf. Sound';
            DataClassification = SystemMetadata;
        }

        field(802; "Play Error Sound"; Boolean)
        {
            Caption = 'Play Error Sound';
            DataClassification = SystemMetadata;
        }


        #region [pmde]
        field(32; "Phys. Invt. W. T. Name"; Code[10])
        {
            Caption = 'Phys. Invt. Whse. Tmpl. Name';
            DataClassification = CustomerContent;
            Description = 'beterna THK 29.04.20 PMDE';
            TableRelation = "Warehouse Journal Template" WHERE(Type = CONST("Physical Inventory"));
        }
        field(33; "Phys. Invt. W. B. Name"; Code[10])
        {
            Caption = 'Phys. Invt. Whse. Jnl. Batch Name';
            DataClassification = CustomerContent;
            Description = 'beterna THK 29.04.20 PMDE';
            TableRelation = "Warehouse Journal Batch".Name WHERE("Journal Template Name" = FIELD("Phys. Invt. W. T. Name"));
        }
        field(34; "Item Jnl. Template Name"; Code[10])
        {
            Caption = 'Item Jnl. Template Name';
            DataClassification = CustomerContent;
            Description = 'beterna THK 06.05.20 PMDE';
            TableRelation = "Item Journal Template";
        }
        field(35; "Item Jnl. Batch Name"; Code[10])
        {
            Caption = 'Item Jnl. Batch Name';
            DataClassification = CustomerContent;
            Description = 'beterna THK 06.05.20 PMDE';
            TableRelation = "Item Journal Batch".Name WHERE("Journal Template Name" = FIELD("Item Jnl. Template Name"));
        }
        field(36; "Whse. Cor. J. Template"; Code[10])
        {
            Caption = 'Whse. Correction J. Template';
            DataClassification = CustomerContent;
            Description = 'beterna THK 06.05.20 PMDE';
            TableRelation = "Warehouse Journal Template";
        }
        field(37; "Whse. Cor. J. Batch Name"; Code[10])
        {
            Caption = 'MDE Whse. J. Batch Name';
            DataClassification = CustomerContent;
            Description = 'beterna THK 06.05.20 PMDE';
            TableRelation = "Warehouse Journal Batch".Name WHERE("Journal Template Name" = FIELD("Whse. Cor. J. Template"));
        }
        field(600; "Mulit Order Max.No.Of.Pos.Whse"; Integer)
        {
            Caption = 'Mulit Order Max. No. Of. Positiones in Whse. Shipments';
            DataClassification = CustomerContent;
            Description = 'beterna SFI 23.04.20 PMDE';
        }
        field(601; "Mulit Order Max.No.Of.Qty.Whse"; Integer)
        {
            Caption = 'Mulit Order Max. No. Of. Quantity in Whse. Shipments';
            DataClassification = CustomerContent;
            Description = 'beterna SFI 23.04.20 PMDE';
        }
        field(602; "MDE Default Shipping Unit"; Code[10])
        {
            Caption = 'MDE Default Shipping Unit';
            DataClassification = CustomerContent;
            Description = 'beterna SFI 29.04.20 PMDE';
            TableRelation = "BET FN Shipping Unit";
        }
        field(603; "Activate One Item Orders"; Boolean)
        {
            Caption = 'Activate One Item Orders';
            DataClassification = CustomerContent;
            Description = 'beterna SFI 29.04.20 PMDE';

            trigger OnValidate()
            begin
                if "Activate One Item Orders" then
                    TestField("No. of. Order per Pick")
                else
                    "No. of. Order per Pick" := 0;
            end;
        }
        field(604; "No. of. Order per Pick"; Integer)
        {
            Caption = 'No. of. Order per Pick';
            DataClassification = CustomerContent;
            Description = 'beterna SFI 29.04.20 PMDE';
        }
        field(605; "No.of.Whse. Activity(Single)"; Integer)
        {
            Caption = 'No.of.Whse. Activity(Single)';
            DataClassification = CustomerContent;
            Description = 'beterna SFI 06.05.20 PMDE';
        }
        field(606; "No.of.Whse. Activity(Multi)"; Integer)
        {
            Caption = 'No.of.Whse. Activity(Multi)';
            DataClassification = CustomerContent;
            Description = 'beterna SFI 06.05.20 PMDE';
        }
        field(607; "No.of.Whse. Activity(One Item)"; Integer)
        {
            Caption = 'No.of.Whse. Activity(One Item)';
            DataClassification = CustomerContent;
            Description = 'beterna SFI 06.05.20 PMDE';
        }

        field(608; "MDE Error as Confirm"; Boolean)
        {
            Caption = 'MDE Error as Confirm';
            DataClassification = CustomerContent;
        }

        #endregion [pmde]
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

    procedure FieldLengthBinLevel(BEWarehouseSetup_PT: Record "BET FN BE Warehouse Setup")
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

