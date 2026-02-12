/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079220 "BET FN EAN"
{
    Caption = 'EAN Code';
    DataCaptionFields = "Code", "Item No.";
    DrillDownPageId = "BET FN EAN List";
    LookupPageId = "BET FN EAN List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    ObsoleteState = Pending;
    ObsoleteReason = '#38558: BET FN EAN table is replaced by Item Reference table. All source code must be changed to use the Item Reference table.';
    ObsoleteTag = '26.3';

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the Code.';
            trigger OnValidate()
            var
                LengthInvalidErr: Label 'You have to enter 12 figures. Check digit will be added.';
                IsHandled: Boolean;
            begin
                this.OnValidateEANCode(Rec, xRec, IsHandled);
                if IsHandled then
                    exit;

                if Code = '' then begin
                    this.BETFNFashionSetup.Get();
                    this.BETFNFashionSetup.TestField(this.BETFNFashionSetup."EAN Codes");
                    if this.NoSeries.AreRelated(this.BETFNFashionSetup."EAN Codes", CopyStr(xRec."Vendor Item No. 50", 1, 20)) then
                        "No. Series" := xRec."No. Series"
                    else
                        "No. Series" := this.BETFNFashionSetup."EAN Codes";
                    Code := this.NoSeries.GetNextNo("No. Series", WorkDate());
                end;

                if (StrLen(Code) <> 12) then
                    Error(LengthInvalidErr)
                else
                    this.CreateNewEAN();
            end;
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
            trigger OnValidate()
            begin
                this.GetItem();
                "Item Category Code" := this.Item."Item Category Code";
                "Vendor No." := this.Item."Vendor No.";
                "Vendor Item No. 50" := this.Item."Vendor Item No.";
                Description := this.Item.Description;
                Season := this.Item."BET FN Season";
                Brand := this.Item."BET FN Brand";

                this.BETFNColoursAssigned.SetRange("Item No.", "Item No.");
                if this.BETFNColoursAssigned.Find('-') and (this.BETFNColoursAssigned.Next() = 0) then begin
                    "Colour Code" := this.BETFNColoursAssigned."Colour Code";
                    "Statistic Colour Code" := this.BETFNColoursAssigned."Statistic Colour Code";
                end;

                this.BETFNSizeRunsAssigned.SetRange("Item No.", "Item No.");
                if this.BETFNSizeRunsAssigned.Find('-') and (this.BETFNSizeRunsAssigned.Next() = 0) then
                    "Size Run" := this.BETFNSizeRunsAssigned."Size Run";
            end;
        }
        field(3; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Variant Code.';
            trigger OnValidate()
            var
                BETFNColoursAssigned: Record "BET FN Colours Assigned";
                ItemVariant: Record "Item Variant";
            begin
                if "Variant Code" <> '' then
                    ItemVariant.Get("Item No.", "Variant Code");

                "Size Run" := ItemVariant."BET FN Size Run";
                Size := ItemVariant."BET FN Size";

                BETFNColoursAssigned.Reset();
                BETFNColoursAssigned.SetRange("Item No.", ItemVariant."Item No.");
                BETFNColoursAssigned.SetRange("Colour Code", ItemVariant."BET FN Colour");
                if BETFNColoursAssigned.FindFirst() then begin
                    "Colour Code" := BETFNColoursAssigned."Colour Code";
                    "Statistic Colour Code" := BETFNColoursAssigned."Statistic Colour Code";
                end;
            end;
        }
        field(4; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = "Item Unit of Measure".Code where("Item No." = field("Item No."));

            trigger OnValidate()
            begin
                if "Item No." <> '' then
                    this.GetItemUnitOfMeasure();
            end;
        }
        field(5; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(6; "EAN Type"; Option)
        {
            Caption = 'EAN Type';
            Editable = false;
            OptionCaption = 'Item Variant,Lot';
            OptionMembers = "Item Variant",Lot;
            ToolTip = 'Specifies the EAN Type.';
        }
        field(7; "Lot Code"; Code[10])
        {
            Caption = 'Lot Code';
            TableRelation = "BET FN Lot Header"."Lot Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Lot Code.';
        }
        field(10; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            TableRelation = "Item Category";
        }
        field(12; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = if ("Item No." = filter(<> '')) "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."))
            else
            if ("Item No." = filter(= '')) "BET FN Size Runs Total";
            ToolTip = 'Specifies the Size Run.';
        }
        field(13; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = if ("Size Run" = filter(<> '')) "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"))
            else
            if ("Size Run" = filter(= '')) "BET FN Sizes Total".Code;
            ToolTip = 'Specifies the Size.';
        }
        field(15; Season; Code[10])
        {
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Season.';
        }
        field(16; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(17; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colour";
            ToolTip = 'Specifies the Colour Code.';
        }
        field(18; "Statistic Colour Code"; Code[10])
        {
            Caption = 'Statistic Colour Code';
            TableRelation = "BET FN Statistic Colour";
            ToolTip = 'Specifies the Statistic Colour Code.';
        }
        field(20; "Vendor Item No."; Code[35])
        {
            Caption = 'Vendor Item No.';
            ObsoleteState = Pending;
            ObsoleteReason = '#29271 Pending - field will be replaced with field Vendor Item No 50';
            ObsoleteTag = '26.0';
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(21; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            ToolTip = 'Specifies the Vendor No.';
        }
        field(22; "Vendor Colour"; Code[35])
        {
            Caption = 'Vendor Colour';
            TableRelation = "BET FN Vendor Colour"."Vendor Colour Code" where("Vendor No." = field("Vendor No."));
            ToolTip = 'Specifies the Vendor Colour.';
            trigger OnValidate()
            var
                BETFNVendorColoursAssigned: Record "BET FN Vendor Colours Assigned";
            begin
                if "Vendor Colour" = '' then
                    "Vendor Colour Desription" := ''
                else
                    if BETFNVendorColoursAssigned.Get("Item No.", "Colour Code", "Vendor No.", "Vendor Colour") then
                        "Vendor Colour Desription" := BETFNVendorColoursAssigned."Vendor Colour Description";
            end;
        }
        field(23; "Vendor Name"; Text[100])
        {

            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No.")));
            Caption = 'Vendor Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Vendor Name.';
        }
        field(24; "Vendor Size Run"; Text[35])
        {
            Caption = 'Vendor Size Run';
            ToolTip = 'Specifies the Vendor Size Run.';
        }
        field(25; "Vendor Size"; Text[35])
        {
            Caption = 'Vendor Size';
            ToolTip = 'Specifies the Vendor Size.';
        }
        field(26; "Vendor Colour Desription"; Text[50])
        {
            Caption = 'Vendor Colour Desription';
            ToolTip = 'Specifies the Description of the Vendor Colour.';
        }
        field(27; "Vendor Item No. 50"; Code[50])
        {
            Caption = 'Vendor Item No.';
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(30; "Unit Cost (LCY)"; Decimal)
        {
            Caption = 'Unit Cost (LCY)';
            ObsoleteState = Removed;
            ObsoleteReason = '#33693 Pending removal - field not used anymore';
            ObsoleteTag = '24.5';
            ToolTip = 'Specifies the Unit Cost (LCY).';
        }
        field(31; "Gross Sales Price (LCY)"; Decimal)
        {
            Caption = 'Gross Sales Amount (LCY)';
            ObsoleteState = Removed;
            ObsoleteReason = '#33693 Pending removal - field not used anymore';
            ObsoleteTag = '24.5';
            ToolTip = 'Specifies the Gross Sales Price (LCY).';
        }
        field(32; "Label Price (LCY)"; Decimal)
        {
            Caption = 'Label Price (LCY)';
            ObsoleteState = Removed;
            ObsoleteReason = '#33693 Pending removal - field not used anymore';
            ObsoleteTag = '24.5';
        }
        field(40; "First Possible Order Date"; Date)
        {
            Caption = 'First Possible Order Date';
            ToolTip = 'Specifies the First Possible Order Date.';
        }
        field(41; "Last Possible Order Date"; Date)
        {
            Caption = 'Last Possible Order Date';
            ToolTip = 'Specifies the Last Possible Order Date.';
        }
        field(42; "Earliest Shipment Date"; Date)
        {
            Caption = 'Earliest Shipment Date';
            ToolTip = 'Specifies the Earliest Shipment Date.';
        }
        field(43; "Latest Shipment Date"; Date)
        {
            Caption = 'Latest Shipment Date';
            ToolTip = 'Specifies the Latest Shipment Date.';
        }
        field(44; "Lead Time Calculation"; Code[20])
        {
            Caption = 'Lead Time Calculation';
            ToolTip = 'Specifies the Lead Time Calculation.';
        }
        field(50; "Document No."; Text[35])
        {
            Caption = 'Document No.';
        }
        field(51; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(52; "Transfer To Cash Reg."; Boolean)
        {
            Caption = 'Transfer To Cash Reg.';
            Editable = false;
        }
        field(53; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
            ToolTip = 'Specifies the Currency Code.';
        }
        field(54; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
        }
        field(55; "Manual EAN-Code"; Boolean)
        {
            Caption = 'Manual EAN-Code';
            InitValue = true;
        }
        field(56; "Label Type"; Code[10])
        {
            Caption = 'Label Type';
            TableRelation = "BET FN Label Type";
        }
        field(60; Brand; Code[10])
        {
            Caption = 'Brand Code';
            TableRelation = "BET FN Brand";
        }
        field(61; FDim1; Code[20])
        {
            CaptionClass = '12,1,1';
            Caption = 'Fashion Dimension 1 Code';
            TableRelation = "BET FN Fashion Dimension 1".Code;
        }
        field(62; FDim2; Code[20])
        {
            CaptionClass = '12,2,1';
            Caption = 'Fashion Dimension 2 Code';
            TableRelation = "BET FN Fashion Dimension 2".Code;
        }
        field(63; FDim3; Code[20])
        {
            CaptionClass = '12,3,1';
            Caption = 'Fashion Dimension 3 Code';
            TableRelation = "BET FN Fashion Dimension 3".Code;
        }
        field(64; FDim4; Code[20])
        {
            CaptionClass = '12,4,1';
            Caption = 'Fashion Dimension 4 Code';
            TableRelation = "BET FN Fashion Dimension 4".Code;
        }
        field(65; FDim5; Code[20])
        {
            CaptionClass = '12,5,1';
            Caption = 'Fashion Dimension 5 Code';
            TableRelation = "BET FN Fashion Dimension 5".Code;
        }
        field(66; FDim6; Code[20])
        {
            CaptionClass = '12,6,1';
            Caption = 'Fashion Dimension 6 Code';
            TableRelation = "BET FN Fashion Dimension 6".Code;
        }
        field(67; FDim7; Code[20])
        {
            CaptionClass = '12,7,1';
            Caption = 'Fashion Dimension 7 Code';
            TableRelation = "BET FN Fashion Dimension 7".Code;
        }
        field(68; FDim8; Code[20])
        {
            CaptionClass = '12,8,1';
            Caption = 'Fashion Dimension 8 Code';
            TableRelation = "BET FN Fashion Dimension 8".Code;
        }
        field(69; FDim9; Code[20])
        {
            CaptionClass = '12,9,1';
            Caption = 'Fashion Dimension 9 Code';
            TableRelation = "BET FN Fashion Dimension 9".Code;
        }
        field(70; FDim10; Code[20])
        {
            CaptionClass = '12,10,1';
            Caption = 'Fashion Dimension 10 Code';
            TableRelation = "BET FN Fashion Dimension 10".Code;
        }
        field(75; "Location Filter"; Code[10])
        {

            Caption = 'Location Filter';
            FieldClass = FlowFilter;
            TableRelation = Location;
        }
        field(76; "Date Filter"; Date)
        {

            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(80; Inventory; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("Value Entry"."Item Ledger Entry Quantity" where("Item No." = field("Item No."),
                                                                                "Location Code" = field("Location Filter"),
                                                                                "Posting Date" = field(upperlimit("Date Filter")),
                                                                                "Variant Code" = field("Variant Code")));
            Caption = 'Inventory';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Inventory.';
        }
        field(81; "Sales (Qty.)"; Decimal)
        {

            BlankZero = true;
            CalcFormula = - sum("Value Entry"."Item Ledger Entry Quantity" where("Item Ledger Entry Type" = const(Sale),
                                                                                 "Item No." = field("Item No."),
                                                                                 "Posting Date" = field("Date Filter"),
                                                                                 "Location Code" = field("Location Filter"),
                                                                                 "Variant Code" = field("Variant Code")));
            Caption = 'Sales (Qty.)';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the quantity of sales.';
        }
        field(83; "Purchases (Qty.)"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("Value Entry"."Item Ledger Entry Quantity" where("Item Ledger Entry Type" = const(Purchase),
                                                                                "Item No." = field("Item No."),
                                                                                "Posting Date" = field("Date Filter"),
                                                                                "Location Code" = field("Location Filter"),
                                                                                "Variant Code" = field("Variant Code")));
            Caption = 'Purchases (Qty.)';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the quantity of purchases.';
        }
        field(100; "Depository Item"; Boolean)
        {

            CalcFormula = lookup(Item."BET FN Depository Item" where("No." = field("Item No.")));
            Caption = 'Depository Item';
            Editable = false;
            FieldClass = FlowField;
        }
        field(8; "From EDI Import"; Boolean)
        {
            Caption = 'From EDI Import';
            Editable = false;
        }
        field(5079207; Tmp2; Code[10])
        {
            Caption = 'Tmp2';
            ObsoleteState = Removed;
            ObsoleteReason = '#33947 - field not used';
            ObsoleteTag = '24.5';
        }
        field(5079225; Tmp; Code[10])
        {
            Caption = 'Tmp';
            ObsoleteState = Removed;
            ObsoleteReason = '#33947 - field not used';
            ObsoleteTag = '24.5';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", "Variant Code", "Unit of Measure Code")
        {
        }
        key(Key3; "Item No.", "Vendor Colour", "Size Run", Size, "Vendor No.")
        {
        }
#pragma warning disable AL0432
        key(Key4; "Vendor No.", "Vendor Item No.")
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#35577 Pending - not needed anymore, replaced by Vendor No 50  (29.0)';
            ObsoleteTag = '26.0';
        }
#pragma warning restore AL0432
        key(Key5; "Vendor No.", "Vendor Item No. 50")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
        RecordRefToCheck: RecordRef;
    begin
        RecordRefToCheck.GetTable(Rec);
        BETFNFashionCheckMgt.CheckDelete(RecordRefToCheck);
    end;

    trigger OnInsert()
    var
        IsHandled: Boolean;
    begin
        this.OnInsertEAN(Rec, xRec, IsHandled);
        if IsHandled then
            exit;

        if (Code = '') or (StrLen(Code) < 13) then
            this.CreateNewEAN();
    end;

    trigger OnModify()
    begin
        "Transfer To Cash Reg." := false;
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNEAN: Record "BET FN EAN";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        Item: Record Item;
        ItemUnitOfMeasure: Record "Item Unit of Measure";
        BETFNCreateVrntsAndMore: Codeunit "BET FN Create Vrnts And More";
        NoSeries: Codeunit "No. Series";

    local procedure GetItem()
    begin
        if this.Item."No." <> "Item No." then
            this.Item.Get("Item No.");
    end;

    /// <summary>
    /// GetItemUnitOfMeasure.
    /// </summary>
    procedure GetItemUnitOfMeasure()
    begin
        this.GetItem();
        this.Item.TestField("No.");
        if (this.Item."No." <> this.ItemUnitOfMeasure."Item No.") or
           ("Unit of Measure Code" <> this.ItemUnitOfMeasure.Code)
        then
            if not this.ItemUnitOfMeasure.Get(this.Item."No.", "Unit of Measure Code") then
                this.ItemUnitOfMeasure.Get(this.Item."No.", this.Item."Base Unit of Measure");
    end;

    /// <summary>
    /// VerifyItem.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
    procedure VerifyItem(): Boolean
    var
        BETFNEAN_LT: Record "BET FN EAN";
    begin
        BETFNEAN_LT.SetCurrentKey("Item No.");
        BETFNEAN_LT.SetRange("Item No.", "Item No.");
        BETFNEAN_LT.SetRange("Variant Code", "Variant Code");
        BETFNEAN_LT.SetRange("Unit of Measure Code", "Unit of Measure Code");
        if not BETFNEAN_LT.IsEmpty() then
            exit(false)
        else
            exit(true);
    end;

    /// <summary>
    /// AssistEdit.
    /// </summary>
    /// <param name="OldBETFNEAN">Record "BET FN EAN".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure AssistEdit(OldBETFNEAN: Record "BET FN EAN"): Boolean
    begin
        this.BETFNEAN.Reset();
        this.BETFNEAN := Rec;
        this.BETFNFashionSetup.Get();
        this.BETFNFashionSetup.TestField("EAN Codes");
        if this.NoSeries.LookupRelatedNoSeries(this.BETFNFashionSetup."EAN Codes", OldBETFNEAN."No. Series", this.BETFNEAN."No. Series") then begin
            Rec := this.BETFNEAN;
            Rec.Code := this.NoSeries.GetNextNo(this.BETFNFashionSetup."EAN Codes");
            exit(true);
        end;
    end;

    /// <summary>
    /// CreateNewEAN.
    /// </summary>
    procedure CreateNewEAN()
    var
        EANAlreadyExistsErr: Label 'EAN %1 already exists.', Comment = '%1';
    begin
#pragma warning disable AL0432        
        Code := this.BETFNCreateVrntsAndMore.CreateNewEAN(CopyStr(Code, 1, 12));
#pragma warning restore AL0432
        this.BETFNEAN.Reset();
        this.BETFNEAN.SetRange(this.BETFNEAN.Code, Code);
        if this.BETFNEAN.Find('-') then
            Error(EANAlreadyExistsErr, Code);
    end;

    /// <summary>
    /// GetEAN_FN.
    /// </summary>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="ItemVariantCode">Code[10].</param>
    /// <param name="BETFNEAN_PT">VAR Record "BET FN EAN".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure GetEAN_FN(ItemNo: Code[20]; ItemVariantCode: Code[10]; var BETFNEAN_PT: Record "BET FN EAN"): Boolean
    var
        IsHandled: Boolean;
        ReturnValue: Boolean;
    begin
        ReturnValue := false;
        OnBeforeGetEAN_FN(ItemNo, ItemVariantCode, BETFNEAN_PT, IsHandled);
        OnBeforeGetEAN2_FN(ItemNo, ItemVariantCode, BETFNEAN_PT, IsHandled, ReturnValue);

        if IsHandled then
            exit(ReturnValue);
        if ItemNo = '' then
            exit(false);

        if ItemVariantCode = '' then
            exit(false);

        BETFNEAN_PT.Reset();
        BETFNEAN_PT.SetCurrentKey("Item No.", "Variant Code");
        BETFNEAN_PT.SetRange("Item No.", ItemNo);
        BETFNEAN_PT.SetRange("Variant Code", ItemVariantCode);
        if BETFNEAN_PT.Find('-') and (BETFNEAN_PT.Next() = 0) then
            exit(true);

        exit(false);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnValidateEANCode(var BETFNEAN: Record "BET FN EAN"; var xBETFNEAN: Record "BET FN EAN"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInsertEAN(var BETFNEAN: Record "BET FN EAN"; var xBETFNEAN: Record "BET FN EAN"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetEAN_FN(ItemNo: Code[20]; ItemVariantCode: Code[10]; var BETFNEAN: Record "BET FN EAN"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetEAN2_FN(ItemNo: Code[20]; ItemVariantCode: Code[10]; var BETFNEAN: Record "BET FN EAN"; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;
}