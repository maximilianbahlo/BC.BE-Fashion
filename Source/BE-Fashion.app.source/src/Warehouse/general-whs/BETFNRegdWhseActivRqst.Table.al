/// <summary>
/// [general-whs]
/// Modules: 
/// </summary>
table 5407675 "BET FN Regd Whse Activ Rqst"
{
    Caption = 'Regist. Whse. Activity Request';
    DrillDownPageId = "BET FN Regd Whse Activ Rqsts";
    LookupPageId = "BET FN Regd Whse Activ Rqsts";
    PasteIsValid = false;
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Activity Type"; Enum "Warehouse Activity Type")
        {
            Caption = 'Activity Type';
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
        field(10; "Whse. Activity No."; Code[20])
        {
            Caption = 'Whse. Activity No.';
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
        }
        field(15; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            Editable = false;
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Item Variant Code.';
        }
        field(16; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            Editable = false;
            TableRelation = "Item Unit of Measure".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Unit of Measure Code.';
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
        }
        field(7301; "Zone Code"; Code[10])
        {
            Caption = 'Zone Code';
            TableRelation = Zone.Code where("Location Code" = field("Location Code"));
            ToolTip = 'Specifies the Zone Code.';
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
            ToolTip = 'Specifies the Zone Description.';
        }
        field(7312; "Bin Description"; Text[100])
        {

            CalcFormula = lookup(Bin.Description where("Location Code" = field("Location Code"),
                                                        Code = field("Bin Code")));
            Caption = 'Target Bin Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Bin Description.';
        }
        field(5232650; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
        }
        field(5232651; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(5232652; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(5232653; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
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
        }
        field(5232661; "GTIN Code"; Code[50])
        {
            Caption = 'GTIN', Locked = true;
            TableRelation = "Item Reference" where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the GTIN Code.';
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

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'You cannot rename a %1.', Comment = '%1';
    begin
        Error(RenameNotAllowedErr, TableCaption());
    end;
}

