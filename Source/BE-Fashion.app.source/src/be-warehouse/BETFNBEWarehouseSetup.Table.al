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
            ToolTip = 'Specifies if "Fashion Warehouse Entry Posting" is used.';
        }
        field(11; "Unique Bin Code"; Boolean)
        {
            Caption = 'Unique Bin Code';
            ToolTip = 'Specifies if the Bin Code must be unique.';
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
            ToolTip = 'Specifies the Field Length Bin Level 1.';
            trigger OnValidate()
            begin
                FieldLengthBinLevel(Rec);
            end;
        }
        field(21; "Field Length Bin Level 2"; Integer)
        {
            Caption = 'Field Length Level 2 (Street)';
            ToolTip = 'Specifies the Field Length Bin Level 2.';
            trigger OnValidate()
            begin
                FieldLengthBinLevel(Rec);
            end;
        }
        field(22; "Field Length Bin Level 3"; Integer)
        {
            Caption = 'Field Length Level 3 (House)';
            ToolTip = 'Specifies the Field Length Bin Level 3.';
            trigger OnValidate()
            begin
                FieldLengthBinLevel(Rec);
            end;
        }
        field(23; "Field Length Bin Level 4"; Integer)
        {
            Caption = 'Field Length Level 4 (Floor)';
            ToolTip = 'Specifies the Field Length Bin Level 4.';
            trigger OnValidate()
            begin
                FieldLengthBinLevel(Rec);
            end;
        }
        field(24; "Field Length Bin Level 5"; Integer)
        {
            Caption = 'Field Length Level 5 (Flat)';
            ToolTip = 'Specifies the Field Length Bin Level 5.';
            trigger OnValidate()
            begin
                FieldLengthBinLevel(Rec);
            end;
        }
        field(25; "Field Length Bin Level 6"; Integer)
        {
            Caption = 'Field Length Level 6';
            ToolTip = 'Specifies the Field Length Bin Level 6.';
            trigger OnValidate()
            begin
                FieldLengthBinLevel(Rec);
            end;
        }
        field(30; "MDE Whse. J. Template"; Code[10])
        {
            Caption = 'MDE Whse. J. Template';
            TableRelation = "Warehouse Journal Template";
            ToolTip = 'Specifies the MDE Warehouse Journal Template.';
        }
        field(31; "MDE Whse. J. Batch Name"; Code[10])
        {
            Caption = 'MDE Whse. J. Batch Name';
            TableRelation = "Warehouse Journal Batch".Name where("Journal Template Name" = field("MDE Whse. J. Template"));
            ToolTip = 'Specifies the MDE Warehouse Journal Batch Name.';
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
            ToolTip = 'Specifies the Maximum Permitted Weight Deviation.';
        }
        field(509; "Weight Shipment No Weight Che."; Boolean)
        {
            Caption = 'Weight Shipment non Weight Check';
            ToolTip = 'Weight Shipment No. Weight Che.';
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
            ToolTip = 'Specifies that a sound feedback should appear after scanning.';
        }
        field(800; "Scan Code Weight"; Code[20])
        {
            Caption = 'Scan Code Weight';
            Description = 'SCAN';
            ToolTip = 'Specifies the Scan Code Weight.';
        }

        field(801; "Play Conf. Sound"; Boolean)
        {
            Caption = 'Play Conf. Sound';
            DataClassification = SystemMetadata;
            ToolTip = 'Play confirm sound on Main Scan Page, when Barcode was sucessfully processed';
        }

        field(802; "Play Error Sound"; Boolean)
        {
            Caption = 'Play Error Sound';
            DataClassification = SystemMetadata;
            ToolTip = 'Play sound in case of error scan in Main Scan Page';
        }


        #region [pmde]
        field(32; "Phys. Invt. W. T. Name"; Code[10])
        {
            Caption = 'Phys. Invt. Whse. Tmpl. Name';
            Description = 'beterna THK 29.04.20 PMDE';
            TableRelation = "Warehouse Journal Template" where(Type = const("Physical Inventory"));
            ToolTip = 'Specifies the Physical Inventory Warehouse Template Name.';
        }
        field(33; "Phys. Invt. W. B. Name"; Code[10])
        {
            Caption = 'Phys. Invt. Whse. Jnl. Batch Name';
            Description = 'beterna THK 29.04.20 PMDE';
            TableRelation = "Warehouse Journal Batch".Name where("Journal Template Name" = field("Phys. Invt. W. T. Name"));
            ToolTip = 'Specifies the Physical Inventory Warehouse Batch Name.';
        }
        field(34; "Item Jnl. Template Name"; Code[10])
        {
            ObsoleteState = Pending;
            ObsoleteReason = 'AB#25696 Pending - not needed, no calls';
            ObsoleteTag = '25.1';

            Caption = 'Item Jnl. Template Name';
            TableRelation = "Item Journal Template";
            ToolTip = 'Specifies the Item Journal Template Name.';
        }
        field(35; "Item Jnl. Batch Name"; Code[10])
        {
            ObsoleteState = Pending;
            ObsoleteReason = 'AB#25696 Pending - not needed, no calls';
            ObsoleteTag = '25.1';

            Caption = 'Item Jnl. Batch Name';
            TableRelation = "Item Journal Batch".Name where("Journal Template Name" = field("Item Jnl. Template Name"));
            ToolTip = 'Specifies the Item Journal Batch Name.';
        }
        field(36; "Whse. Cor. J. Template"; Code[10])
        {
            Caption = 'Whse. Correction J. Template';
            Description = 'beterna THK 06.05.20 PMDE';
            TableRelation = "Warehouse Journal Template";
            ToolTip = 'Specifies the Warehouse Correction Journal Template.';
        }
        field(37; "Whse. Cor. J. Batch Name"; Code[10])
        {
            Caption = 'MDE Whse. J. Batch Name';
            Description = 'beterna THK 06.05.20 PMDE';
            TableRelation = "Warehouse Journal Batch".Name where("Journal Template Name" = field("Whse. Cor. J. Template"));
            ToolTip = 'Specifies the Warehouse Correction Journal Batch Name.';
        }
        field(38; "Main ScanPage enable Ident No."; Boolean)
        {
            Caption = 'Main ScanPage enable Ident No.';
            ToolTip = 'Specifies if Ident Nos. can be scanned.';
        }
        field(39; "Main ScanPage enable Ref. No."; Boolean)
        {
            Caption = 'Main ScanPage enable Reference No.';
            ToolTip = 'Specifies if Reference Nos. can be scanned.';
        }
        field(40; "Main ScanPage Default ShipUnit"; Code[10])
        {
            Caption = 'Main ScanPage Default Shipping Unit';
            TableRelation = "BET FN Shipping Unit";
            ToolTip = 'Specifies if Shipping Unit has to be scanned (if empty) or is preset if the process does not require to distinguish between different shipping units.';
        }
        field(41; "ShipScanPage Print Pack.DefLbl"; Boolean)
        {
            Caption = 'Shipment ScanPage print Package Default Label';
            ToolTip = 'Specifies if Default Label for Packages is automatically printed when a new package is created by the scanning process in the Whse. Shipment Scanpage (Main Scanpage).';
        }
        field(42; "ShipScanPage select open Pack."; Boolean)
        {
            Caption = 'Shipment ScanPage automatically reselect the last open package if a Whse. Shipment is scanned';
            ToolTip = 'Shipment ScanPage automatically reselect the last open package if a Whse. Shipment is scanned. This is especially helpful if you reopen the scanpage to continue the work on a Whse. Shipment or you want to prevent the unintended creation of new packages if you do not have a bacode on your packages to reopen the latest open package for this Whse. Shipment.';
        }
        field(600; "Mulit Order Max.No.Of.Pos.Whse"; Integer)
        {
            Caption = 'Mulit Order Max. No. Of. Positiones in Whse. Shipments';
            Description = 'beterna SFI 23.04.20 PMDE';
            ToolTip = 'Specifies the Multi Order Maximum Number of Pos Warehouse.';
        }
        field(601; "Mulit Order Max.No.Of.Qty.Whse"; Integer)
        {
            Caption = 'Mulit Order Max. No. Of. Quantity in Whse. Shipments';
            Description = 'beterna SFI 23.04.20 PMDE';
            ToolTip = 'Specifies the Multi Order Maximum Number of Quantity Warehouse.';
        }
        field(602; "MDE Default Shipping Unit"; Code[10])
        {
            Caption = 'MDE Default Shipping Unit';
            Description = 'beterna SFI 29.04.20 PMDE';
            TableRelation = "BET FN Shipping Unit";
            ToolTip = 'Specifies the MDE Default Shipping Unit.';
        }
        field(603; "Activate One Item Orders"; Boolean)
        {
            Caption = 'Activate One Item Orders';
            Description = 'beterna SFI 29.04.20 PMDE';
            ToolTip = 'Specifies whether to activate one item orders.';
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
            ToolTip = 'Specifies the number of order per pick.';
        }
        field(605; "No.of.Whse. Activity(Single)"; Integer)
        {
            Caption = 'No.of.Whse. Activity(Single)';
            Description = 'beterna SFI 06.05.20 PMDE';
            ToolTip = 'Specifies the number of warehouse activity (single).';
        }
        field(606; "No.of.Whse. Activity(Multi)"; Integer)
        {
            Caption = 'No.of.Whse. Activity(Multi)';
            Description = 'beterna SFI 06.05.20 PMDE';
            ToolTip = 'Specifies the number of warehouse activity (multi).';
        }
        field(607; "No.of.Whse. Activity(One Item)"; Integer)
        {
            Caption = 'No.of.Whse. Activity(One Item)';
            Description = 'beterna SFI 06.05.20 PMDE';
            ToolTip = 'Specifies the number of warehouse activity (one item).';
        }

        field(608; "MDE Error as Confirm"; Boolean)
        {
            Caption = 'MDE Error as Confirm';
            ToolTip = 'Show Errors during MDE Process as confirm message';
        }

        field(609; "Skip SumWhseRegDocument"; Boolean)
        {
            Caption = 'Skip Summarize Whse. Registered Document';
            ToolTip = 'Specifies the value of the Skip Summarize Whse. Registered Document field.', Comment = '%';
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

