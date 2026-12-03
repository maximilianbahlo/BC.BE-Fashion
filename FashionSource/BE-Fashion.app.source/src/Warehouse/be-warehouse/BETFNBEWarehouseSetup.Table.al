/// <summary>
/// [be-warehouse]
/// Modules: 
/// </summary>
table 5232650 "BET FN BE Warehouse Setup"
{

    Caption = 'BE-terna Warehouse Setup';
    LookupPageId = "BET FN BE Warehouse Setup";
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
        field(10; "Fashion Whse. Entry Posting"; Boolean)
        {
            Caption = 'Delayed Bin Entry Creation';
            ToolTip = 'Specifies whether the creation of bin entries is delayed in item posting processes. So the bin entries will be created after all item ledger entries are created. This is useful to avoid blocking in the warehouse entries.';
        }
        field(11; "Unique Bin Code"; Boolean)
        {
            Caption = 'Unique Bin Code';
            ToolTip = 'Specifies if the Bin Code must be unique.';
            ObsoleteState = Pending;
            ObsoleteReason = '#47111 Pending removal - Not used (29.1)';
            ObsoleteTag = '27.1';
        }
        field(12; "Registering Date Type in Bin C"; Option)
        {
            Caption = 'Registering Date Type in Bin Content';
            OptionCaption = 'First Entry,Last Entry';
            OptionMembers = "First Entry","Last Entry";
            ObsoleteState = Pending;
            ObsoleteReason = '#37876 Pending removal - Not useful anymore (will be removed in 30.4)';
            ObsoleteTag = '28.4';
        }
        field(20; "Field Length Bin Level 1"; Integer)
        {
            Caption = 'Field Length Level 1 (District)';
            ToolTip = 'Specifies the Field Length Bin Level 1.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37876 Pending removal - Not useful anymore (will be removed in 30.4)';
            ObsoleteTag = '28.4';
        }
        field(21; "Field Length Bin Level 2"; Integer)
        {
            Caption = 'Field Length Level 2 (Street)';
            ToolTip = 'Specifies the Field Length Bin Level 2.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37876 Pending removal - Not useful anymore (will be removed in 30.4)';
            ObsoleteTag = '28.4';
        }
        field(22; "Field Length Bin Level 3"; Integer)
        {
            Caption = 'Field Length Level 3 (House)';
            ToolTip = 'Specifies the Field Length Bin Level 3.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37876 Pending removal - Not useful anymore (will be removed in 30.4)';
            ObsoleteTag = '28.4';
        }
        field(23; "Field Length Bin Level 4"; Integer)
        {
            Caption = 'Field Length Level 4 (Floor)';
            ToolTip = 'Specifies the Field Length Bin Level 4.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37876 Pending removal - Not useful anymore (will be removed in 30.4)';
            ObsoleteTag = '28.4';
        }
        field(24; "Field Length Bin Level 5"; Integer)
        {
            Caption = 'Field Length Level 5 (Flat)';
            ToolTip = 'Specifies the Field Length Bin Level 5.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37876 Pending removal - Not useful anymore (will be removed in 30.4)';
            ObsoleteTag = '28.4';
        }
        field(25; "Field Length Bin Level 6"; Integer)
        {
            Caption = 'Field Length Level 6';
            ToolTip = 'Specifies the Field Length Bin Level 6.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37876 Pending removal - Not useful anymore (will be removed in 30.4)';
            ObsoleteTag = '28.4';
        }
        field(30; "MDE Whse. J. Template"; Code[10])
        {
            Caption = 'Whse. Journal Template';
            TableRelation = "Warehouse Journal Template";
            ToolTip = 'Specifies the Warehouse Journal Template for take and place actions with the MDE.';
        }
        field(31; "MDE Whse. J. Batch Name"; Code[10])
        {
            Caption = 'Whse. Journal Batch Name';
            TableRelation = "Warehouse Journal Batch".Name where("Journal Template Name" = field("MDE Whse. J. Template"));
            ToolTip = 'Specifies the Warehouse Journal Batch Name for take and place actions with the MDE.';
        }
        field(120; "Show Message or Error in Page"; Boolean)
        {
            Caption = 'Show Message or Error in Page';
            ObsoleteState = Pending;
            ObsoleteReason = '#37876 Pending removal - Not useful anymore (will be removed in 30.4)';
            ObsoleteTag = '28.4';
        }

        field(121; "Style Expression Empty Text"; Text[30])
        {
            Caption = 'Style Expression Empty Text';
            //ValuesAllowed = 'Standard', 'StandardAccent', 'Strong', 'StrongAccent', 'Attention', 'AttentionAccent', 'Favorable', 'Unfavorable', 'Ambiguous', 'Subordinate';
            ObsoleteState = Pending;
            ObsoleteReason = '#48404. Pending removal - Replaced by enum-based style field (Removed in 31.0)';
            ObsoleteTag = '28.0';
        }

        field(122; "Style Expression Entered Text"; Text[30])
        {
            Caption = 'Style Expression Entered Text';
            //ValuesAllowed = 'Standard', 'StandardAccent', 'Strong', 'StrongAccent', 'Attention', 'AttentionAccent', 'Favorable', 'Unfavorable', 'Ambiguous', 'Subordinate';
            ObsoleteState = Pending;
            ObsoleteReason = '#48404. Pending removal - Replaced by enum-based style field (Removed in 31.0)';
            ObsoleteTag = '28.0';
        }

        field(123; "Phone Client Control Size"; Decimal)
        {
            Caption = 'Phone Client Control Size';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            ObsoleteState = Pending;
            ObsoleteReason = '#37876 Pending removal - Not useful anymore (will be removed in 30.4)';
            ObsoleteTag = '28.4';
        }

        field(500; "Date Filter"; Date)
        {
            Caption = 'Date Filter';
            FieldClass = FlowFilter;
            ObsoleteState = Pending;
            ObsoleteReason = '#37876 Pending removal - Not useful anymore (will be removed in 30.4)';
            ObsoleteTag = '28.4';
        }
        field(501; "Location Filter"; Code[10])
        {
            Caption = 'Location Filter';
            FieldClass = FlowFilter;
            TableRelation = Location;
            ObsoleteState = Pending;
            ObsoleteReason = '#37876 Pending removal - Not useful anymore (will be removed in 30.4)';
            ObsoleteTag = '28.4';
        }
        field(502; "MDE Picking max. No. of Whse."; Integer)
        {
            Caption = 'MDE Picking max. No. of Whse.';
            InitValue = 10;
            ObsoleteState = Pending;
            ObsoleteReason = '#37876 Pending removal - Not useful anymore (will be removed in 30.4)';
            ObsoleteTag = '28.4';
        }
        field(503; "MDE Picking scan diff. Values"; Boolean)
        {
            Caption = 'MDE Picking scan diff. Values';
            ObsoleteState = Pending;
            ObsoleteReason = '#37876 Pending removal - Not useful anymore (will be removed in 30.4)';
            ObsoleteTag = '28.4';
        }
        field(504; "Whse. Repl. max. Lines per D."; Integer)
        {
            BlankZero = true;
            Caption = 'Whse. Repl. max. Lines per D.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37876 Pending removal - Not useful anymore (will be removed in 30.4)';
            ObsoleteTag = '28.4';
        }
        field(505; "Whse. Repl. max. Qty. per D."; Decimal)
        {
            BlankZero = true;
            Caption = 'Whse. Repl. max. Qty. per D.';
            DecimalPlaces = 0 : 2;
            ObsoleteState = Pending;
            ObsoleteReason = '#37876 Pending removal - Not useful anymore (will be removed in 30.4)';
            ObsoleteTag = '28.4';
        }
        field(506; "Whse. Repl. Nos."; Code[20])
        {
            Caption = 'Whse. Repl. Nos.';
            TableRelation = "No. Series";
            ObsoleteState = Pending;
            ObsoleteReason = '#37876 Pending removal - Not useful anymore (will be removed in 30.4)';
            ObsoleteTag = '28.4';
        }
        field(507; "MDE Whs. Re. max. No. of Whse."; Integer)
        {
            Caption = 'MDE Whse. Activity Replenishment max. No. of Whse.';
            InitValue = 10;
            ObsoleteState = Pending;
            ObsoleteReason = '#37876 Pending removal - Not useful anymore (will be removed in 30.4)';
            ObsoleteTag = '28.4';
        }
        field(508; "Max.Permitted Weight Deviation"; Decimal)
        {
            Caption = 'Max. Weight Deviation';
            InitValue = 100;
            MaxValue = 100;
            MinValue = 0;
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the maximum permitted weight deviation (in %) between the calculated and actual weight.';
        }
        field(509; "Weight Shipment No Weight Che."; Boolean)
        {
            Caption = 'No Weight Check';
            ToolTip = 'Specifies that no Weight Input is needed in the Whse. Shipment Scanpage.';
        }
        field(510; "Inventory Posting - MDE Nos."; Code[20])
        {
            Caption = 'Inventory Posting - MDE Nos.';
            TableRelation = "No. Series".Code;
            ObsoleteState = Pending;
            ObsoleteReason = '#37876 Pending removal - Not useful anymore (will be removed in 30.4)';
            ObsoleteTag = '28.4';
        }
        field(511; "MDE 2 Ste Pick - max. Docs s."; Integer)
        {
            Caption = 'MDE 2 Ste Pick - max. Docs shown';
            InitValue = 10;
            ObsoleteState = Pending;
            ObsoleteReason = '#37876 Pending removal - Not useful anymore (will be removed in 30.4)';
            ObsoleteTag = '28.4';
        }
        field(512; "MDE Disable Sound Feedback"; Boolean)
        {
            Caption = 'Disable Sound Feedback';
            ToolTip = 'Specifies that a sound feedback is disabled during the MDE scan process.';
        }
        field(800; "Scan Code Weight"; Code[20])
        {
            Caption = 'Scan Code Weight';
            ToolTip = 'Specifies the Scan Code that can be scanned in the Whse. Shipment Scanpage to enter the weight mode.';
        }

        field(801; "Play Conf. Sound"; Boolean)
        {
            Caption = 'Confirmation Sound';
            DataClassification = SystemMetadata;
            ToolTip = 'Specifies that a confirm sound will be played on the Whse. Shipment Scanpage, when the scan was successfully processed.';
        }

        field(802; "Play Error Sound"; Boolean)
        {
            Caption = 'Error Sound';
            DataClassification = SystemMetadata;
            ToolTip = 'Specifies that an error sound will be played on the Whse. Shipment Scanpage in case of an error scan.';
        }

        #region [pmde]
        field(32; "Phys. Invt. W. T. Name"; Code[10])
        {
            Caption = 'Whse. Journal Template';
            TableRelation = "Warehouse Journal Template" where(Type = const("Physical Inventory"));
            ToolTip = 'Specifies the Warehouse Journal Template for physical inventory recordings with the MDE.';
        }
        field(33; "Phys. Invt. W. B. Name"; Code[10])
        {
            Caption = 'Whse. Journal Batch Name';
            TableRelation = "Warehouse Journal Batch".Name where("Journal Template Name" = field("Phys. Invt. W. T. Name"));
            ToolTip = 'Specifies the Warehouse Journal Batch Name for physical inventory recordings with the MDE.';
        }
        field(34; "Item Jnl. Template Name"; Code[10])
        {
            ObsoleteState = Removed;
            ObsoleteReason = 'AB#25696 Pending - not needed, no calls';
            ObsoleteTag = '25.1';

            Caption = 'Item Jnl. Template Name';
            TableRelation = "Item Journal Template";
            ToolTip = 'Specifies the Item Journal Template Name.';
        }
        field(35; "Item Jnl. Batch Name"; Code[10])
        {
            ObsoleteState = Removed;
            ObsoleteReason = 'AB#25696 Pending - not needed, no calls';
            ObsoleteTag = '25.1';

            Caption = 'Item Jnl. Batch Name';
            TableRelation = "Item Journal Batch".Name where("Journal Template Name" = field("Item Jnl. Template Name"));
            ToolTip = 'Specifies the Item Journal Batch Name.';
        }
        field(36; "Whse. Cor. J. Template"; Code[10])
        {
            Caption = 'Whse. Journal Template';
            TableRelation = "Warehouse Journal Template";
            ToolTip = 'Specifies the Warehouse Correction Journal Template for the automatic bin posting after item posting from the item journal line or logistic corrections.';
        }
        field(37; "Whse. Cor. J. Batch Name"; Code[10])
        {
            Caption = 'Whse. Journal Batch Name';
            TableRelation = "Warehouse Journal Batch".Name where("Journal Template Name" = field("Whse. Cor. J. Template"));
            ToolTip = 'Specifies the Warehouse Correction Journal Batch Name for the automatic bin posting after item posting from the item journal line or logistic corrections.';
        }
        field(38; "Main ScanPage enable Ident No."; Boolean)
        {
            Caption = 'Ident No.';
            ToolTip = 'Specifies if Ident Nos. can be scanned in the Whse. Shipment Scanpage.';
        }
        field(39; "Main ScanPage enable Ref. No."; Boolean)
        {
            Caption = 'Reference No.';
            ToolTip = 'Specifies if Reference Nos. can be scanned in the Whse. Shipment Scanpage.';
        }
        field(40; "Main ScanPage Default ShipUnit"; Code[10])
        {
            Caption = 'Default Shipping Unit';
            TableRelation = "BET FN Shipping Unit";
            ToolTip = 'Specifies the default Shipping Unit if there are no different shipping units used in the Whse. Shipment Scanpage.';
        }
        field(41; "ShipScanPage Print Pack.DefLbl"; Boolean)
        {
            Caption = 'Print Package Default Label';
            ToolTip = 'Specifies if Default Label for Packages is automatically printed when a new package is created by the scanning process in the Whse. Shipment Scanpage.';
        }
        field(42; "ShipScanPage select open Pack."; Boolean)
        {
            Caption = 'Reselect last open package';
            ToolTip = 'Specifies that the last opened package will automatically be reselected if a Whse. Shipment is scanned. This is especially helpful if you reopen the Whse. Shipment Scanpage to continue the work on a Whse. Shipment or you want to prevent the unintended creation of new packages if you do not have a barcode on your packages to reopen the latest open package for this Whse. Shipment.';
        }
        field(600; "Mulit Order Max.No.Of.Pos.Whse"; Integer)
        {
            Caption = 'Max. No. of Positions Whse. Shipments';
            ToolTip = 'Specifies the maximum number of positions of Whse. Shipments that will be used in the multi order warehouse pick.';
        }
        field(601; "Mulit Order Max.No.Of.Qty.Whse"; Integer)
        {
            Caption = 'Max. Quantity Whse. Shipments';
            ToolTip = 'Specifies the maximum quantity in the warehouse shipments that will be used in the multi order warehouse pick.';
        }
        field(602; "MDE Default Shipping Unit"; Code[10])
        {
            Caption = 'Default Shipping Unit';
            TableRelation = "BET FN Shipping Unit";
            ToolTip = 'Specifies the default Shipping Unit for the MDE picking process.';
        }
        field(603; "Activate One Item Orders"; Boolean)
        {
            Caption = 'Activate One Item Orders';
            ToolTip = 'Specifies that one item orders will be separately picked in the one item warehouse pick. Otherwise, the one item orders will be picked together with the multi item orders in the multi order warehouse pick.';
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
            ToolTip = 'Specifies the number of one item sales orders that will be picked in one iteration.';
        }
        field(605; "No.of.Whse. Activity(Single)"; Integer)
        {
            Caption = 'No. of. Whse. Activities';
            ToolTip = 'Specifies the number of warehouse activities for the single warehouse pick.';
        }
        field(606; "No.of.Whse. Activity(Multi)"; Integer)
        {
            Caption = 'No. of. Whse. Activities';
            ToolTip = 'Specifies the number of warehouse activities for the multi warehouse pick.';
        }
        field(607; "No.of.Whse. Activity(One Item)"; Integer)
        {
            Caption = 'No. of. Whse. Activities';
            ToolTip = 'Specifies the number of warehouse activities for the one item warehouse pick.';
        }

        field(608; "MDE Error as Confirm"; Boolean)
        {
            Caption = 'Error as Confirm';
            ToolTip = 'Specifies that errors during the MDE process will be shown as a confirm message to avoid unnoticed error handling during the scan process.';
        }

        field(609; "Skip SumWhseRegDocument"; Boolean)
        {
            Caption = 'No Registered Whse. Document Summary';
            ToolTip = 'Specifies that every registered warehouse document will be created as a separate document and no summary of registered warehouse documents will be created.';
        }
        field(610; "Use Universal Scan Page"; Boolean)
        {
            Caption = 'Use Universal Scan Page';
            ToolTip = 'Specifies whether the Universal Scan Page will be used for scanning.';
            InitValue = false;
        }
        field(611; "Use Native Barcode Scanner"; Boolean)
        {
            Caption = 'Use Native Barcode Scanner';
            ToolTip = 'Specifies whether the Universal Scan Page uses the native barcode scanner when supported. Otherwise, the BE-Xpansion scan field is used.';
            InitValue = false;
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

    /// <summary>
    /// FieldLengthBinLevel.
    /// </summary>
    /// <param name="BEWarehouseSetup_PT">Record "BET FN BE Warehouse Setup".</param>
    [Obsolete('#37876 Pending removal - Not useful anymore (will be removed in 30.4)', '28.4')]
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

