/// <summary>
/// [general-whs]
/// Modules: 
/// </summary>
table 5407674 "BET FN Warehouse Activity Rqst"
{
    Caption = 'Warehouse Activity Request';
    DrillDownPageID = 5407711;
    LookupPageID = 5407711;
    PasteIsValid = false;

    fields
    {
        field(1; "Activity Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Activity Type';
            Editable = false;
            OptionCaption = ' ,Put-away,Pick,Movement,Invt. Put-away,Invt. Pick,Invt. Movement';
            OptionMembers = " ","Put-away",Pick,Movement,"Invt. Put-away","Invt. Pick","Invt. Movement";
        }
        field(2; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
            Editable = false;
        }
        field(3; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
            Editable = false;
        }
        field(4; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Editable = false;
        }
        field(5; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Editable = false;
        }
        field(6; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Editable = false;
        }
        field(7; "Source Line No."; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Line No.';
            Editable = false;
        }
        field(8; "Source Subline No."; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Subline No.';
            Editable = false;
        }
        field(9; "Source Document"; Option)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Document';
            Editable = false;
            OptionCaption = ' ,Sales Order,,,Sales Return Order,Purchase Order,,,Purchase Return Order,Inbound Transfer,Outbound Transfer,Prod. Consumption,Prod. Output,,,,,,Service Order,,Assembly Consumption,Assembly Order';
            OptionMembers = " ","Sales Order",,,"Sales Return Order","Purchase Order",,,"Purchase Return Order","Inbound Transfer","Outbound Transfer","Prod. Consumption","Prod. Output",,,,,,"Service Order",,"Assembly Consumption","Assembly Order";
        }
        field(11; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            Editable = false;
            TableRelation = Location;
        }
        field(13; "Sorting Sequence No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sorting Sequence No.';
            Editable = false;
        }
        field(14; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            Editable = false;
            TableRelation = Item;

            trigger OnValidate()
            begin
                if "Item No." <> xRec."Item No." then
                    "Variant Code" := '';

                if "Item No." <> '' then begin
                    GetItemUnitOfMeasure();
                    Description := Item.Description;
                    "Description 2" := Item."Description 2";
                    Validate("Unit of Measure Code", ItemUnitOfMeasure.Code);

                    "Item No. 2" := Item."No. 2";

                    if CurrFieldNo = FieldNo("Item No.") then
                        GetSingleFashionAttributes_FN(Rec);
                end else begin
                    Description := '';
                    "Description 2" := '';
                    "Variant Code" := '';
                    Validate("Unit of Measure Code", '');
                end;
            end;
        }
        field(15; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            Editable = false;
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                ItemVariant: Record "Item Variant";
            begin
                if "Variant Code" = '' then
                    Validate("Item No.")
                else begin
                    ItemVariant.Get("Item No.", "Variant Code");

                    VerifyFashionAttributes_FN(Rec, FieldNo("Variant Code"));
                end;
            end;
        }
        field(16; "Unit of Measure Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Unit of Measure Code';
            Editable = false;
            TableRelation = "Item Unit of Measure".Code WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            begin
                if "Item No." <> '' then begin
                    GetItemUnitOfMeasure();
                    "Qty. per Unit of Measure" := ItemUnitOfMeasure."Qty. per Unit of Measure";
                end else
                    "Qty. per Unit of Measure" := 1;

                Validate(Quantity);
                Validate("Qty. Outstanding");
            end;
        }
        field(17; "Qty. per Unit of Measure"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. per Unit of Measure';
            DecimalPlaces = 0 : 5;
            Editable = false;
            InitValue = 1;
        }
        field(18; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
            Editable = false;
        }
        field(19; "Description 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 2';
            Editable = false;
        }
        field(20; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;

            trigger OnValidate()
            begin
                Validate("Qty. Outstanding", (Quantity - "Qty. Handled"));
            end;
        }
        field(24; "Qty. Outstanding"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. Outstanding';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(28; "Qty. Handled"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. Handled';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(29; "Canceled Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Canceled Quantity';
            DecimalPlaces = 0 : 2;
        }
        field(40; "Min. Qty."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Min. Qty.';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(41; "Max. Qty."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Max. Qty.';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(50; "Inventory Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Inventory Quantity';
            DecimalPlaces = 0 : 2;
        }
        field(51; "Max. Replenisment Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Max. Replenisment Quantity';
            DecimalPlaces = 0 : 2;
        }
        field(52; "Quantity in Transit from Bin"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Quantity in Transit from Bin';
            DecimalPlaces = 0 : 2;
        }
        field(53; "Quantity in Transit to Bin"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Quantity in Transit to Bin';
            DecimalPlaces = 0 : 2;
        }
        field(54; "Available Inv. From Repl. Zone"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Available Inventory From Replenishment Zone';
            DecimalPlaces = 0 : 2;
        }
        field(55; "Quantity in Whse. Act. Req. L."; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Quantity in Whse. Act. Req. L.';
            DecimalPlaces = 0 : 2;
        }
        field(56; "Init. Replenisment Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Initial Replenisment Quantity';
            DecimalPlaces = 0 : 2;
        }
        field(7300; "Bin Code"; Code[20])
        {
            DataClassification = CustomerContent;
            AccessByPermission = TableData "Warehouse Source Filter" = R;
            Caption = 'Bin Code';
            TableRelation = IF ("Zone Code" = FILTER('')) Bin.Code WHERE("Location Code" = FIELD("Location Code"))
            ELSE
            IF ("Zone Code" = FILTER(<> '')) Bin.Code WHERE("Location Code" = FIELD("Location Code"),
                                                                               "Zone Code" = FIELD("Zone Code"));

            trigger OnValidate()
            begin
                if "Bin Code" <> '' then
                    WMSMgt.FindBin("Location Code", "Bin Code", "Zone Code");

                if "Bin Code" <> xRec."Bin Code" then
                    if GetBin("Location Code", "Bin Code") then
                        //"Bin Ranking" := Bin."Bin Ranking";
                        //"Bin Type Code" := Bin."Bin Type Code";
                        "Zone Code" := Bin."Zone Code"
                    else
                        //"Bin Ranking" := 0;
                        //"Bin Type Code" := '';
                        "Zone Code" := '';
            end;
        }
        field(7301; "Zone Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Zone Code';
            TableRelation = Zone.Code WHERE("Location Code" = FIELD("Location Code"));

            trigger OnValidate()
            begin
                if xRec."Zone Code" <> "Zone Code" then begin
                    GetLocation("Location Code");
                    "Bin Code" := '';
                    //"Bin Ranking" := 0;
                    //"Bin Type Code" := '';
                end;
            end;
        }
        field(7310; "Location Name"; Text[100])
        {

            CalcFormula = Lookup(Location.Name WHERE(Code = FIELD("Location Code")));
            Caption = 'Target Location Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7311; "Zone Description"; Text[100])
        {

            CalcFormula = Lookup(Zone.Description WHERE("Location Code" = FIELD("Location Code"),
                                                         Code = FIELD("Zone Code")));
            Caption = 'Target Zone Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7312; "Bin Description"; Text[100])
        {

            CalcFormula = Lookup(Bin.Description WHERE("Location Code" = FIELD("Location Code"),
                                                        Code = FIELD("Bin Code")));
            Caption = 'Target Bin Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232650; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';

            trigger OnLookup()
            begin
                LookUpModelCard_FN(Rec);
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                if "Item No. 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "Item No. 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                        Validate("Item No.", Item_LT."No.")
                    else
                        Error(NoIsNotUniqueErr);
                end;
            end;
        }
        field(5232651; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'colore';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            begin
                VerifyFashionAttributes_FN(Rec, FieldNo(Colour));
            end;
        }
        field(5232652; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            begin
                VerifyFashionAttributes_FN(Rec, FieldNo("Size Run"));
            end;
        }
        field(5232653; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));

            trigger OnValidate()
            begin
                VerifyFashionAttributes_FN(Rec, FieldNo(Size));
            end;
        }
        field(5232654; "Colour Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232655; "EAN-Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN-Code';
            TableRelation = "BET FN EAN";
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                EAN_LT: Record "BET FN EAN";
                ItemVariant_LT: Record "Item Variant";
                WarehouseActivityRequestBuffer_LT: Record "BET FN Warehouse Activity Rqst";
                FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
            begin
                if ("EAN-Code" <> '') and ("EAN-Code" <> xRec."EAN-Code") then begin
                    FashionCheckMgt_LC.CheckEANCode("EAN-Code", true);
                    EAN_LT.Get("EAN-Code");
                    case EAN_LT."EAN Type" of
                        EAN_LT."EAN Type"::"Item Variant":
                            begin
                                ItemVariant_LT.Get(EAN_LT."Item No.", EAN_LT."Variant Code");
                                WarehouseActivityRequestBuffer_LT := Rec;
                                Validate("Item No.", EAN_LT."Item No.");
                                Validate("Variant Code", EAN_LT."Variant Code");
                                "EAN-Code" := WarehouseActivityRequestBuffer_LT."EAN-Code";
                            end;
                    end;
                end;
            end;
        }
        field(5232656; "Create from user"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Create from user';
            TableRelation = User."User Name";
        }
        field(5232657; "Create Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Date';
        }
        field(5232658; "Create Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Time';
        }
        field(5232659; "Whse. Replenishment from Zone"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Replenishment from Zone';
            TableRelation = Zone.Code WHERE("Location Code" = FIELD("Location Code"));
        }
        field(5232660; "Manuell created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Manuell created';
        }
    }

    keys
    {
        key(Key1; "Activity Type", "No.", "Line No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
        key(Key2; "No.", "Item No.", "Variant Code", "Location Code", "Bin Code")
        {
            SumIndexFields = "Qty. Outstanding";
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
        User: Record User;
    begin
        User.Get(UserSecurityId());
        "Create from user" := User."User Name";
        "Create Date" := Today();
        "Create Time" := Time();

        if WarehouseActivityHeader_LT.Get("Activity Type", "No.") then begin
            "Whse. Replenishment from Zone" := WarehouseActivityHeader_LT."BET FN Whse Rplnsht Frm Zn";
            Validate("Location Code", WarehouseActivityHeader_LT."Location Code");
        end;
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'You cannot rename a %1.', Comment = '%1';
    begin
        Error(RenameNotAllowedErr, TableCaption());
    end;

    var
        Location: Record Location;
        Item: Record Item;
        Bin: Record Bin;
        ItemUnitOfMeasure: Record "Item Unit of Measure";
        WMSMgt: Codeunit "WMS Management";

    local procedure GetItem()
    begin
        if Item."No." = "Item No." then
            exit;

        Item.Get("Item No.");
    end;

    [Scope('OnPrem')]
    procedure GetBin(LocationCode: Code[10]; BinCode: Code[20]): Boolean
    begin
        if (Bin."Location Code" <> LocationCode) or
           (Bin.Code <> BinCode)
        then begin
            GetLocation(LocationCode);
            if not Location."Directed Put-away and Pick" then
                exit(true);
            if Bin.Get(LocationCode, BinCode) then begin
                CheckBin();
                exit(true);
            end;
            exit(false);
        end;

        CheckBin();
        exit(true);
    end;

    local procedure GetItemUnitOfMeasure()
    begin
        GetItem();
        Item.TestField("No.");
        if (Item."No." <> ItemUnitOfMeasure."Item No.") or
           ("Unit of Measure Code" <> ItemUnitOfMeasure.Code)
        then
            if not ItemUnitOfMeasure.Get(Item."No.", "Unit of Measure Code") then
                ItemUnitOfMeasure.Get(Item."No.", Item."Base Unit of Measure");
    end;

    local procedure GetLocation(LocationCode: Code[10])
    begin
        if LocationCode = '' then
            Clear(Location)
        else
            if Location.Code <> LocationCode then
                Location.Get(LocationCode);
    end;

    local procedure CheckBin()
    var
        YouCannotEnterErr: Label 'You cannot enter the %1 of the %2 as %3.', Comment = '%1, %2, %3';
    begin
        GetLocation("Location Code");
        Location.TestField("Directed Put-away and Pick");
        if Location."Adjustment Bin Code" <> '' then
            if "Bin Code" = Location."Adjustment Bin Code" then
                Error(
                  YouCannotEnterErr,
                  Location.FieldCaption("Adjustment Bin Code"), Location.TableCaption(),
                  FieldCaption("Bin Code"));
    end;

    [Scope('OnPrem')]
    procedure VerifyFashionAttributes_FN(var WarehouseActivityRequest_PT: Record "BET FN Warehouse Activity Rqst"; CalledByFieldNo_P: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
        EAN_LT: Record "BET FN EAN";
    begin
        if WarehouseActivityRequest_PT."Item No." = '' then
            exit;

        case true of
            CalledByFieldNo_P in [WarehouseActivityRequest_PT.FieldNo(WarehouseActivityRequest_PT."Variant Code")]:
                if WarehouseActivityRequest_PT."Variant Code" <> '' then begin
                    ItemVariant_LT.Get(WarehouseActivityRequest_PT."Item No.", WarehouseActivityRequest_PT."Variant Code");
                    WarehouseActivityRequest_PT."Size Run" := ItemVariant_LT."BET FN Size Run";
                    WarehouseActivityRequest_PT.Size := ItemVariant_LT."BET FN Size";
                    WarehouseActivityRequest_PT.Colour := ItemVariant_LT."BET FN Colour";
                    WarehouseActivityRequest_PT.Validate(WarehouseActivityRequest_PT."Size Run");
                    WarehouseActivityRequest_PT.Validate(WarehouseActivityRequest_PT.Size);
                    WarehouseActivityRequest_PT.Validate(WarehouseActivityRequest_PT.Colour);
                end else begin
                    WarehouseActivityRequest_PT.Validate(WarehouseActivityRequest_PT."Size Run", '');
                    WarehouseActivityRequest_PT.Validate(WarehouseActivityRequest_PT.Size, '');
                    WarehouseActivityRequest_PT.Validate(WarehouseActivityRequest_PT.Colour, '');
                end;
            (CalledByFieldNo_P = WarehouseActivityRequest_PT.FieldNo(WarehouseActivityRequest_PT."Size Run")) or
            (CalledByFieldNo_P = WarehouseActivityRequest_PT.FieldNo(WarehouseActivityRequest_PT.Size)) or
            (CalledByFieldNo_P = WarehouseActivityRequest_PT.FieldNo(WarehouseActivityRequest_PT.Colour)):
                if (WarehouseActivityRequest_PT."Size Run" <> '') and (WarehouseActivityRequest_PT.Size <> '')
                    and (WarehouseActivityRequest_PT.Colour <> '')
                then begin
                    WarehouseActivityRequest_PT.GetItemVariant_FN(ItemVariant_LT,
                                        WarehouseActivityRequest_PT."Item No.",
                                        WarehouseActivityRequest_PT."Size Run",
                                        WarehouseActivityRequest_PT.Size,
                                        WarehouseActivityRequest_PT.Colour,
                                        true);
                    if ItemVariant_LT.Code <> WarehouseActivityRequest_PT."Variant Code" then
                        WarehouseActivityRequest_PT.Validate(WarehouseActivityRequest_PT."Variant Code", ItemVariant_LT.Code);
                end else
                    if WarehouseActivityRequest_PT."Variant Code" <> '' then
                        WarehouseActivityRequest_PT.Validate(WarehouseActivityRequest_PT."Variant Code", '');
        end;

        WarehouseActivityRequest_PT."EAN-Code" := '';

        if WarehouseActivityRequest_PT."Variant Code" <> '' then
            if WarehouseActivityRequest_PT.GetEAN_FN(EAN_LT, WarehouseActivityRequest_PT."Item No.", WarehouseActivityRequest_PT."Variant Code") then
                WarehouseActivityRequest_PT."EAN-Code" := EAN_LT.Code;

    end;

    [Scope('OnPrem')]
    procedure GetItemVariant_FN(var ItemVariant_PT: Record "Item Variant"; ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColourCode_P: Code[35]; ThrowError_P: Boolean): Boolean
    var
        MultipleVariantsErr: Label 'There are multiple variants for %1 %2, %3 %4, %5 %6, %7 %8.', Comment = '%1, %2, %3, %4, %5, %6, %7, %8';
    begin
        ItemVariant_PT.Reset();
        ItemVariant_PT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        ItemVariant_PT.SetRange("Item No.", ItemNo_P);
        ItemVariant_PT.SetRange("BET FN Size Run", SizeRunCode_P);
        ItemVariant_PT.SetRange("BET FN Size", SizeCode_P);
        ItemVariant_PT.SetRange("BET FN Colour", ColourCode_P);
        if ThrowError_P then begin
            ItemVariant_PT.FindFirst();
            if ItemVariant_PT.Next() <> 0 then
                Error(MultipleVariantsErr, ItemVariant_PT.FieldCaption("Item No."), ItemVariant_PT."Item No.",
                  ItemVariant_PT.FieldCaption("BET FN Size Run"), ItemVariant_PT."BET FN Size Run",
                  ItemVariant_PT.FieldCaption("BET FN Size"), ItemVariant_PT."BET FN Size",
                  ItemVariant_PT.FieldCaption("BET FN Colour"), ItemVariant_PT."BET FN Colour");
        end else
            if ItemVariant_PT.FindFirst() and (ItemVariant_PT.Next() = 0) then
                exit(true)
            else
                exit(false);
    end;

    [Scope('OnPrem')]
    procedure GetSingleFashionAttributes_FN(var WarehouseActivityRequest_PT: Record "BET FN Warehouse Activity Rqst")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        ItemVariant_LT: Record "Item Variant";
        SizesAss_LT: Record "BET FN Sizes Assigned";
    begin
        if WarehouseActivityRequest_PT."Item No." = '' then
            exit;

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", WarehouseActivityRequest_PT."Item No.");
        if ItemVariant_LT.Find('-') and (ItemVariant_LT.Next() = 0) then
            WarehouseActivityRequest_PT.Validate(WarehouseActivityRequest_PT."Variant Code", ItemVariant_LT.Code)
        else begin
            ColoursAssigned_LT.Reset();
            ColoursAssigned_LT.SetRange("Item No.", WarehouseActivityRequest_PT."Item No.");
            if ColoursAssigned_LT.Find('-') and (ColoursAssigned_LT.Next() = 0) then
                WarehouseActivityRequest_PT.Validate(WarehouseActivityRequest_PT.Colour, ColoursAssigned_LT."Colour Code");

            SizeRunsAssigned_LT.Reset();
            SizeRunsAssigned_LT.SetRange("Item No.", WarehouseActivityRequest_PT."Item No.");
            if SizeRunsAssigned_LT.Find('-') and (SizeRunsAssigned_LT.Next() = 0) then begin
                WarehouseActivityRequest_PT.Validate(WarehouseActivityRequest_PT."Size Run", SizeRunsAssigned_LT."Size Run");

                SizesAss_LT.Reset();
                SizesAss_LT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                if SizesAss_LT.Find('-') and (SizesAss_LT.Next() = 0) then
                    WarehouseActivityRequest_PT.Validate(WarehouseActivityRequest_PT.Size, SizesAss_LT.Size);
            end;
        end;

    end;

    [Scope('OnPrem')]
    procedure LookUpModelCard_FN(var WarehouseActivityRequest_PT: Record "BET FN Warehouse Activity Rqst")
    var
        Item_LT: Record Item;
        ModelCard_LP: Page "BET FN Model Card";
    begin
        Item_LT.Reset();
        Item_LT.SetRange("No.", WarehouseActivityRequest_PT."Item No.");
        Clear(ModelCard_LP);
        ModelCard_LP.SetTableView(Item_LT);
        ModelCard_LP.RunModal();
    end;

    [Scope('OnPrem')]
    procedure GetEAN_FN(var EAN_PT: Record "BET FN EAN"; ItemNo_P: Code[20]; VariantCode_P: Code[10]): Boolean
    begin
        exit(EAN_PT.GetEAN_FN(ItemNo_P, VariantCode_P, EAN_PT));
    end;

    [Scope('OnPrem')]
    procedure UpdateWhseActivityRequestLine(WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; FieldNo_P: Integer)
    var
        WarehouseActivityRequest_LT: Record "BET FN Warehouse Activity Rqst";
        ModiyLine_L: Boolean;
    begin
        WarehouseActivityRequest_LT.Reset();
        WarehouseActivityRequest_LT.SetRange("Activity Type", WarehouseActivityHeader_PT.Type);
        WarehouseActivityRequest_LT.SetRange("No.", WarehouseActivityHeader_PT."No.");
        if WarehouseActivityRequest_LT.FindSet(true, false) then
            repeat
                ModiyLine_L := false;

                case FieldNo_P of
                    WarehouseActivityRequest_LT.FieldNo("Whse. Replenishment from Zone"):
                        if WarehouseActivityHeader_PT."BET FN Whse Rplnsht Frm Zn" <> WarehouseActivityRequest_LT."Whse. Replenishment from Zone" then begin
                            WarehouseActivityRequest_LT."Whse. Replenishment from Zone" := WarehouseActivityHeader_PT."BET FN Whse Rplnsht Frm Zn";
                            ModiyLine_L := true;
                        end;
                end;

                if ModiyLine_L then
                    WarehouseActivityRequest_LT.Modify();

            until WarehouseActivityRequest_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CancelQuantities(WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; ItemNo_P: Code[20]; ItemVariant_P: Code[10]; FromZone_P: Code[10]; ToBin_P: Code[20]; AskQuestion_P: Boolean)
    var
        WarehouseActivityRequest_LT: Record "BET FN Warehouse Activity Rqst";
        CancelQty_L: Decimal;
        CancelWhseActivRequestsQst: Label 'Cancel Whse. Act. Requests. Continue?';
    begin
        if AskQuestion_P then
            if not Confirm(CancelWhseActivRequestsQst, false) then
                exit;

        WarehouseActivityRequest_LT.Reset();
        WarehouseActivityRequest_LT.SetRange("Activity Type", WarehouseActivityHeader_PT.Type);
        WarehouseActivityRequest_LT.SetRange("No.", WarehouseActivityHeader_PT."No.");
        WarehouseActivityRequest_LT.SetRange("Location Code", WarehouseActivityHeader_PT."Location Code");
        WarehouseActivityRequest_LT.SetFilter("Item No.", ItemNo_P);
        WarehouseActivityRequest_LT.SetFilter("Variant Code", ItemVariant_P);
        WarehouseActivityRequest_LT.SetFilter("Whse. Replenishment from Zone", FromZone_P);
        WarehouseActivityRequest_LT.SetFilter("Bin Code", ToBin_P);
        if WarehouseActivityRequest_LT.FindSet(true, false) then
            repeat
                CancelQty_L := WarehouseActivityRequest_LT."Qty. Outstanding";
                WarehouseActivityRequest_LT."Qty. Outstanding" := 0;
                WarehouseActivityRequest_LT."Canceled Quantity" += CancelQty_L;
                WarehouseActivityRequest_LT.Modify();
            until WarehouseActivityRequest_LT.Next() = 0;
    end;
}

