/// <summary>
/// [general-whs]
/// Modules: 
/// </summary>
table 5407674 "BET FN Warehouse Activity Rqst"
{
    Caption = 'Warehouse Activity Request';
    DrillDownPageId = "BET FN Warehouse Activ Rqsts";
    LookupPageId = "BET FN Warehouse Activ Rqsts";
    PasteIsValid = false;
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "BET FN Sizes Assigned" = r,
                      tabledata "BET FN Warehouse Activity Rqst" = rm,
#pragma warning disable AL0432
                      tabledata "BET FN EAN" = r,
#pragma warning restore AL0432
                      tabledata "Bin" = r,
                      tabledata "Item" = r,
                      tabledata "Item Reference" = r,
                      tabledata "Item Unit of Measure" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Location" = r,
                      tabledata "User" = r,
                      tabledata "Warehouse Activity Header" = r;

    fields
    {
        field(1; "Activity Type"; Enum "Warehouse Activity Type")
        {
            Caption = 'Activity Type';
            Editable = false;
            ToolTip = 'Specifies the Activity Type.';
        }
        field(2; "No."; Code[20])
        {
            Caption = 'No.';
            Editable = false;
            ToolTip = 'Specifies the No.';
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
            Editable = false;
            ToolTip = 'Specifies the Line No.';
        }
        field(4; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Editable = false;
            ToolTip = 'Specifies the Source Type.';
        }
        field(5; "Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
            Editable = false;
            ToolTip = 'Specifies the Source Subtype.';
        }
        field(6; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Editable = false;
            ToolTip = 'Specifies the Source No.';
        }
        field(7; "Source Line No."; Integer)
        {
            BlankZero = true;
            Caption = 'Source Line No.';
            Editable = false;
            ToolTip = 'Specifies the Source Line No.';
        }
        field(8; "Source Subline No."; Integer)
        {
            BlankZero = true;
            Caption = 'Source Subline No.';
            Editable = false;
            ToolTip = 'Specifies the Source Subline No.';
        }
        field(9; "Source Document"; Option)
        {
            BlankZero = true;
            Caption = 'Source Document';
            Editable = false;
            OptionCaption = ' ,Sales Order,,,Sales Return Order,Purchase Order,,,Purchase Return Order,Inbound Transfer,Outbound Transfer,Prod. Consumption,Prod. Output,,,,,,Service Order,,Assembly Consumption,Assembly Order';
            OptionMembers = " ","Sales Order",,,"Sales Return Order","Purchase Order",,,"Purchase Return Order","Inbound Transfer","Outbound Transfer","Prod. Consumption","Prod. Output",,,,,,"Service Order",,"Assembly Consumption","Assembly Order";
            ToolTip = 'Specifies the Source Document.';
        }
        field(11; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            Editable = false;
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
        }
        field(13; "Sorting Sequence No."; Integer)
        {
            Caption = 'Sorting Sequence No.';
            Editable = false;
        }
        field(14; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            Editable = false;
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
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
            Caption = 'Variant Code';
            Editable = false;
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Item Variant Code.';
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
            Caption = 'Unit of Measure Code';
            Editable = false;
            TableRelation = "Item Unit of Measure".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Unit of Measure Code.';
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
            Caption = 'Qty. per Unit of Measure';
            DecimalPlaces = 0 : 5;
            Editable = false;
            InitValue = 1;
            ToolTip = 'Specifies the quantity per Unit of Measure.';
        }
        field(18; Description; Text[100])
        {
            Caption = 'Description';
            Editable = false;
            ToolTip = 'Specifies the Description.';
        }
        field(19; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
            Editable = false;
            ToolTip = 'Specifies the Description 2.';
        }
        field(20; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the Quantity.';
            trigger OnValidate()
            begin
                Validate("Qty. Outstanding", (Quantity - "Qty. Handled"));
            end;
        }
        field(24; "Qty. Outstanding"; Decimal)
        {
            Caption = 'Qty. Outstanding';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the outstanding quantity.';
        }
        field(28; "Qty. Handled"; Decimal)
        {
            Caption = 'Qty. Handled';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the handled quantity.';
        }
        field(29; "Canceled Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Canceled Quantity';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the canceled quantity.';
        }
        field(40; "Min. Qty."; Decimal)
        {
            Caption = 'Min. Qty.';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the minimum quantity.';
        }
        field(41; "Max. Qty."; Decimal)
        {
            Caption = 'Max. Qty.';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the maximum quantity.';
        }
        field(50; "Inventory Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Inventory Quantity';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the Inventory Quantity.';
        }
        field(51; "Max. Replenisment Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Max. Replenisment Quantity';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the maximum replenishment quantity.';
        }
        field(52; "Quantity in Transit from Bin"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity in Transit from Bin';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the "Quantity in Transit from Bin".';
        }
        field(53; "Quantity in Transit to Bin"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity in Transit to Bin';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the "Quantity in Transit to Bin".';
        }
        field(54; "Available Inv. From Repl. Zone"; Decimal)
        {
            BlankZero = true;
            Caption = 'Available Inventory From Replenishment Zone';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the available inventory on the replenishment zone.';
        }
        field(55; "Quantity in Whse. Act. Req. L."; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity in Whse. Act. Req. L.';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the "Quantity in Whse. Act. Req. L.".';
        }
        field(56; "Init. Replenisment Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Initial Replenisment Quantity';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the "Init. Replenisment Quantity".';
        }
        field(7300; "Bin Code"; Code[20])
        {
            AccessByPermission = tabledata "Warehouse Source Filter" = R;
            Caption = 'Bin Code';
            TableRelation = if ("Zone Code" = filter('')) Bin.Code where("Location Code" = field("Location Code"))
            else
            if ("Zone Code" = filter(<> '')) Bin.Code where("Location Code" = field("Location Code"),
                                                                               "Zone Code" = field("Zone Code"));
            ToolTip = 'Specifies the Bin Code.';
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
            Caption = 'Zone Code';
            TableRelation = Zone.Code where("Location Code" = field("Location Code"));
            ToolTip = 'Specifies the Zone Code.';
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

            CalcFormula = lookup(Location.Name where(Code = field("Location Code")));
            Caption = 'Target Location Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7311; "Zone Description"; Text[100])
        {

            CalcFormula = lookup(Zone.Description where("Location Code" = field("Location Code"),
                                                         Code = field("Zone Code")));
            Caption = 'Target Zone Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7312; "Bin Description"; Text[100])
        {

            CalcFormula = lookup(Bin.Description where("Location Code" = field("Location Code"),
                                                        Code = field("Bin Code")));
            Caption = 'Target Bin Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232650; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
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
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
            trigger OnValidate()
            begin
                VerifyFashionAttributes_FN(Rec, FieldNo(Colour));
            end;
        }
        field(5232652; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
            trigger OnValidate()
            begin
                VerifyFashionAttributes_FN(Rec, FieldNo("Size Run"));
            end;
        }
        field(5232653; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
            trigger OnValidate()
            begin
                VerifyFashionAttributes_FN(Rec, FieldNo(Size));
            end;
        }
        field(5232654; "Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(5232655; "EAN-Code"; Code[20])
        {
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN";
            ValidateTableRelation = false;
            ToolTip = 'Specifies the EAN Code.';
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by "GTIN Code", switch to the new field immediately.';
            ObsoleteTag = '26.3';

            trigger OnValidate()
            var
                EAN_LT: Record "BET FN EAN";
                WarehouseActivityRequestBuffer_LT: Record "BET FN Warehouse Activity Rqst";
                ItemVariant_LT: Record "Item Variant";
                FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
            begin
                if ("EAN-Code" <> '') and ("EAN-Code" <> xRec."EAN-Code") then begin
#pragma warning disable AL0432                    
                    FashionCheckMgt_LC.CheckEANCode("EAN-Code", true);
#pragma warning restore AL0432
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
        field(5232661; "GTIN Code"; Code[50])
        {
            Caption = 'GTIN', Locked = true;
            TableRelation = "Item Reference" where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the GTIN Code.';

            trigger OnValidate()
            var
                ItemReference: Record "Item Reference";
                BETFNWarehouseActivityRqstBuffer: Record "BET FN Warehouse Activity Rqst";
                ItemVariant: Record "Item Variant";
                BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
            begin
                if (Rec."GTIN Code" <> '') and (Rec."GTIN Code" <> xRec."GTIN Code") then begin
                    BETFNFashionCheckMgt.CheckGTINCode(Rec."GTIN Code", true);
                    ItemReference.Reset();
                    ItemReference.BETFNSetGTINReferenceTypeFilter();
                    ItemReference.SetRange("Reference No.", Rec."GTIN Code");
                    ItemReference.FindFirst();  // must exist

                    case ItemReference."Reference Type" of
                        ItemReference."Reference Type"::"BET FN GTIN":
                            begin
                                ItemVariant.Get(ItemReference."Item No.", ItemReference."Variant Code");    // must exist
                                BETFNWarehouseActivityRqstBuffer := Rec;
                                Rec.Validate("Item No.", ItemReference."Item No.");
                                Rec.Validate("Variant Code", ItemReference."Variant Code");
                                Rec."GTIN Code" := BETFNWarehouseActivityRqstBuffer."GTIN Code";
                            end;
                    end;
                end;
            end;
        }
        field(5232656; "Create from user"; Code[50])
        {
            Caption = 'Create from user';
            TableRelation = User."User Name";
            ToolTip = 'Specifies the creating user.';
        }
        field(5232657; "Create Date"; Date)
        {
            Caption = 'Create Date';
            ToolTip = 'Specifies the creation date.';
        }
        field(5232658; "Create Time"; Time)
        {
            Caption = 'Create Time';
            ToolTip = 'Specifies the creation time.';
        }
        field(5232659; "Whse. Replenishment from Zone"; Code[10])
        {
            Caption = 'Whse. Replenishment from Zone';
            TableRelation = Zone.Code where("Location Code" = field("Location Code"));
            ToolTip = 'Specifies the Zone for Warehouse Replenishment.';
        }
        field(5232660; "Manuell created"; Boolean)
        {
            Caption = 'Manuell created';
            ToolTip = 'Specifies if the Document has been created manually.';
        }
    }

    keys
    {
        key(Key1; "Activity Type", "No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "No.", "Item No.", "Variant Code", "Location Code", "Bin Code")
        {
            IncludedFields = "Qty. Outstanding";
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        User: Record User;
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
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
        Bin: Record Bin;
        Item: Record Item;
        ItemUnitOfMeasure: Record "Item Unit of Measure";
        Location: Record Location;
        WMSMgt: Codeunit "WMS Management";

    local procedure GetItem()
    begin
        if Item."No." = "Item No." then
            exit;

        Item.Get("Item No.");
    end;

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

    procedure VerifyFashionAttributes_FN(var WarehouseActivityRequest_PT: Record "BET FN Warehouse Activity Rqst"; CalledByFieldNo_P: Integer)
    var
        ItemReference: Record "Item Reference";
        ItemVariant_LT: Record "Item Variant";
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

        WarehouseActivityRequest_PT."GTIN Code" := '';

        if WarehouseActivityRequest_PT."Variant Code" <> '' then
            if WarehouseActivityRequest_PT.GetGTIN(ItemReference, WarehouseActivityRequest_PT."Item No.", WarehouseActivityRequest_PT."Variant Code") then
                WarehouseActivityRequest_PT."GTIN Code" := ItemReference."Reference No.";

    end;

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

    procedure GetSingleFashionAttributes_FN(var WarehouseActivityRequest_PT: Record "BET FN Warehouse Activity Rqst")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        SizesAss_LT: Record "BET FN Sizes Assigned";
        ItemVariant_LT: Record "Item Variant";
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

    [Obsolete('#38558: replaced by GetGTIN, switch to the new procedure immediately.', '26.3')]
#pragma warning disable AL0432
    procedure GetEAN_FN(var EAN_PT: Record "BET FN EAN"; ItemNo_P: Code[20]; VariantCode_P: Code[10]): Boolean
#pragma warning restore AL0432    
    begin
        exit(EAN_PT.GetEAN_FN(ItemNo_P, VariantCode_P, EAN_PT));
    end;

    procedure GetGTIN(var ItemReference: Record "Item Reference"; ItemNo: Code[20]; VariantCode: Code[10]): Boolean
    begin
        exit(ItemReference.BETFNGetGTIN(ItemNo, VariantCode, ItemReference));
    end;

    procedure UpdateWhseActivityRequestLine(WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; FieldNo_P: Integer)
    var
        WarehouseActivityRequest_LT: Record "BET FN Warehouse Activity Rqst";
        ModiyLine_L: Boolean;
    begin
        WarehouseActivityRequest_LT.Reset();
        WarehouseActivityRequest_LT.SetRange("Activity Type", WarehouseActivityHeader_PT.Type);
        WarehouseActivityRequest_LT.SetRange("No.", WarehouseActivityHeader_PT."No.");
        if WarehouseActivityRequest_LT.FindSet(true) then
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

    procedure CancelQuantities(WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; ItemNo_P: Code[20]; ItemVariant_P: Code[10]; FromZone_P: Code[10]; ToBin_P: Code[20]; AskQuestion_P: Boolean)
    var
        WarehouseActivityRequest_LT: Record "BET FN Warehouse Activity Rqst";
        ConfirmManagement: Codeunit "Confirm Management";
        CancelQty_L: Decimal;
        CancelWhseActivRequestsQst: Label 'Cancel Whse. Act. Requests. Continue?';
    begin
        if AskQuestion_P then
            if not ConfirmManagement.GetResponse(CancelWhseActivRequestsQst, false) then
                exit;

        WarehouseActivityRequest_LT.Reset();
        WarehouseActivityRequest_LT.SetRange("Activity Type", WarehouseActivityHeader_PT.Type);
        WarehouseActivityRequest_LT.SetRange("No.", WarehouseActivityHeader_PT."No.");
        WarehouseActivityRequest_LT.SetRange("Location Code", WarehouseActivityHeader_PT."Location Code");
        WarehouseActivityRequest_LT.SetFilter("Item No.", ItemNo_P);
        WarehouseActivityRequest_LT.SetFilter("Variant Code", ItemVariant_P);
        WarehouseActivityRequest_LT.SetFilter("Whse. Replenishment from Zone", FromZone_P);
        WarehouseActivityRequest_LT.SetFilter("Bin Code", ToBin_P);
        if WarehouseActivityRequest_LT.FindSet(true) then
            repeat
                CancelQty_L := WarehouseActivityRequest_LT."Qty. Outstanding";
                WarehouseActivityRequest_LT."Qty. Outstanding" := 0;
                WarehouseActivityRequest_LT."Canceled Quantity" += CancelQty_L;
                WarehouseActivityRequest_LT.Modify();
            until WarehouseActivityRequest_LT.Next() = 0;
    end;
}

