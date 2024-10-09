/// <summary>
/// [be-warehouse]
/// Modules: 
/// </summary>
table 5232650 "BET FN BE Warehouse Setup"
{
    // beterna USC 05.02.18 alle Nummernserie-Felder auf Code20 umgestellt (Upgrade NAV2018)

    Caption = 'BE-Warehouse Setup';
    LookupPageId = "BET FN BE Warehouse Setup";
    DataClassification = CustomerContent;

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
            TableRelation = "Warehouse Journal Batch".Name where("Journal Template Name" = field("MDE Whse. J. Template"));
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
        field(512; "MDE Disable Sound Feedback"; Boolean)
        {
            Caption = 'MDE Disable Sound Feedback';
        }
        field(800; "Scan Code Weight"; Code[20])
        {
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
            Description = 'beterna THK 29.04.20 PMDE';
            TableRelation = "Warehouse Journal Template" where(Type = const("Physical Inventory"));
        }
        field(33; "Phys. Invt. W. B. Name"; Code[10])
        {
            Caption = 'Phys. Invt. Whse. Jnl. Batch Name';
            Description = 'beterna THK 29.04.20 PMDE';
            TableRelation = "Warehouse Journal Batch".Name where("Journal Template Name" = field("Phys. Invt. W. T. Name"));
        }
        field(34; "Item Jnl. Template Name"; Code[10])
        {
            Caption = 'Item Jnl. Template Name';
            Description = 'beterna THK 06.05.20 PMDE';
            TableRelation = "Item Journal Template";
        }
        field(35; "Item Jnl. Batch Name"; Code[10])
        {
            Caption = 'Item Jnl. Batch Name';
            Description = 'beterna THK 06.05.20 PMDE';
            TableRelation = "Item Journal Batch".Name where("Journal Template Name" = field("Item Jnl. Template Name"));
        }
        field(36; "Whse. Cor. J. Template"; Code[10])
        {
            Caption = 'Whse. Correction J. Template';
            Description = 'beterna THK 06.05.20 PMDE';
            TableRelation = "Warehouse Journal Template";
        }
        field(37; "Whse. Cor. J. Batch Name"; Code[10])
        {
            Caption = 'MDE Whse. J. Batch Name';
            Description = 'beterna THK 06.05.20 PMDE';
            TableRelation = "Warehouse Journal Batch".Name where("Journal Template Name" = field("Whse. Cor. J. Template"));
        }
        field(38; "Main ScanPage enable Ident No."; Boolean)
        {
            Caption = 'Main ScanPage enable Ident No.';
        }
        field(39; "Main ScanPage enable Ref. No."; Boolean)
        {
            Caption = 'Main ScanPage enable Reference No.';
        }
        field(40; "Main ScanPage Default ShipUnit"; Code[10])
        {
            Caption = 'Main ScanPage Default Shipping Unit';
            TableRelation = "BET FN Shipping Unit";
        }
        field(41; "ShipScanPage Print Pack.DefLbl"; Boolean)
        {
            Caption = 'Shipment ScanPage print Package Default Label';
        }
        field(42; "ShipScanPage select open Pack."; Boolean)
        {
            Caption = 'Shipment ScanPage automatically reselect the last open package if a Whse. Shipment is scanned';
        }
        field(600; "Mulit Order Max.No.Of.Pos.Whse"; Integer)
        {
            Caption = 'Mulit Order Max. No. Of. Positiones in Whse. Shipments';
            Description = 'beterna SFI 23.04.20 PMDE';
        }
        field(601; "Mulit Order Max.No.Of.Qty.Whse"; Integer)
        {
            Caption = 'Mulit Order Max. No. Of. Quantity in Whse. Shipments';
            Description = 'beterna SFI 23.04.20 PMDE';
        }
        field(602; "MDE Default Shipping Unit"; Code[10])
        {
            Caption = 'MDE Default Shipping Unit';
            Description = 'beterna SFI 29.04.20 PMDE';
            TableRelation = "BET FN Shipping Unit";
        }
        field(603; "Activate One Item Orders"; Boolean)
        {
            Caption = 'Activate One Item Orders';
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
            Description = 'beterna SFI 29.04.20 PMDE';
        }
        field(605; "No.of.Whse. Activity(Single)"; Integer)
        {
            Caption = 'No.of.Whse. Activity(Single)';
            Description = 'beterna SFI 06.05.20 PMDE';
        }
        field(606; "No.of.Whse. Activity(Multi)"; Integer)
        {
            Caption = 'No.of.Whse. Activity(Multi)';
            Description = 'beterna SFI 06.05.20 PMDE';
        }
        field(607; "No.of.Whse. Activity(One Item)"; Integer)
        {
            Caption = 'No.of.Whse. Activity(One Item)';
            Description = 'beterna SFI 06.05.20 PMDE';
        }

        field(608; "MDE Error as Confirm"; Boolean)
        {
            Caption = 'MDE Error as Confirm';
        }

        field(609; "Skip SumWhseRegDocument"; Boolean)
        {
            Caption = 'Skip Summarize Whse. Registered Document';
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

    /// <summary>
    /// FieldLengthBinLevel.
    /// </summary>
    /// <param name="BEWarehouseSetup_PT">Record "BET FN BE Warehouse Setup".</param>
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

