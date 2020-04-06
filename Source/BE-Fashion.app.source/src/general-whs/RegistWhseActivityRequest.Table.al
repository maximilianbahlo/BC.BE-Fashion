table 5407675 "Regist. Whse. Activity Request"
{
    Caption = 'Regist. Whse. Activity Request';
    DrillDownPageID = "Regist. Whse.Activity Requests";
    LookupPageID = "Regist. Whse.Activity Requests";
    PasteIsValid = false;

    fields
    {
        field(1; "Activity Type"; Option)
        {
            Caption = 'Activity Type';
            OptionCaption = ' ,Put-away,Pick,Movement';
            OptionMembers = " ","Put-away",Pick,Movement;
        }
        field(2; "No."; Code[20])
        {
            Caption = 'No.';
            Editable = false;
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
            Editable = false;
        }
        field(4; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Editable = false;
        }
        field(5; "Source Subtype"; Option)
        {
            Caption = 'Source Subtype';
            Editable = false;
            OptionCaption = '0,1,2,3,4,5,6,7,8,9,10';
            OptionMembers = "0","1","2","3","4","5","6","7","8","9","10";
        }
        field(6; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Editable = false;
        }
        field(7; "Source Line No."; Integer)
        {
            BlankZero = true;
            Caption = 'Source Line No.';
            Editable = false;
        }
        field(8; "Source Subline No."; Integer)
        {
            BlankZero = true;
            Caption = 'Source Subline No.';
            Editable = false;
        }
        field(9; "Source Document"; Option)
        {
            BlankZero = true;
            Caption = 'Source Document';
            Editable = false;
            OptionCaption = ' ,Sales Order,,,Sales Return Order,Purchase Order,,,Purchase Return Order,Inbound Transfer,Outbound Transfer,Prod. Consumption,Prod. Output,,,,,,Service Order,,Assembly Consumption,Assembly Order';
            OptionMembers = " ","Sales Order",,,"Sales Return Order","Purchase Order",,,"Purchase Return Order","Inbound Transfer","Outbound Transfer","Prod. Consumption","Prod. Output",,,,,,"Service Order",,"Assembly Consumption","Assembly Order";
        }
        field(10; "Whse. Activity No."; Code[20])
        {
            Caption = 'Whse. Activity No.';
            Description = 'Ursprungsbelegnr. aus Tabelle 5707674';
        }
        field(11; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            Editable = false;
            TableRelation = Location;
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
        }
        field(15; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            Editable = false;
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(16; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            Editable = false;
            TableRelation = "Item Unit of Measure".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(17; "Qty. per Unit of Measure"; Decimal)
        {
            Caption = 'Qty. per Unit of Measure';
            DecimalPlaces = 0 : 5;
            Editable = false;
            InitValue = 1;
        }
        field(18; Description; Text[50])
        {
            Caption = 'Description';
            Editable = false;
        }
        field(19; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
            Editable = false;
        }
        field(20; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(24; "Qty. Outstanding"; Decimal)
        {
            Caption = 'Qty. Outstanding';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(28; "Qty. Handled"; Decimal)
        {
            Caption = 'Qty. Handled';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(29; "Canceled Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Canceled Quantity';
            DecimalPlaces = 0 : 2;
        }
        field(40; "Min. Qty."; Decimal)
        {
            Caption = 'Min. Qty.';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(41; "Max. Qty."; Decimal)
        {
            Caption = 'Max. Qty.';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(50; "Inventory Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Inventory Quantity';
            DecimalPlaces = 0 : 2;
        }
        field(51; "Max. Replenisment Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Max. Replenisment Quantity';
            DecimalPlaces = 0 : 2;
        }
        field(52; "Quantity in Transit from Bin"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity in Transit from Bin';
            DecimalPlaces = 0 : 2;
        }
        field(53; "Quantity in Transit to Bin"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity in Transit to Bin';
            DecimalPlaces = 0 : 2;
        }
        field(54; "Avail. Inventory From Rep.Zone"; Decimal)
        {
            BlankZero = true;
            Caption = 'Avail. Inventory From Rep.Zone';
            DecimalPlaces = 0 : 2;
        }
        field(55; "Quantity in Whse. Act. Req. L."; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity in Whse. Act. Req. L.';
            DecimalPlaces = 0 : 2;
        }
        field(56; "Init. Replenisment Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Initial Replenisment Quantity';
            DecimalPlaces = 0 : 2;
        }
        field(7300; "Bin Code"; Code[20])
        {
            AccessByPermission = TableData "Warehouse Source Filter" = R;
            Caption = 'Bin Code';
            TableRelation = IF ("Zone Code" = FILTER('')) Bin.Code WHERE("Location Code" = FIELD("Location Code"))
            ELSE
            IF ("Zone Code" = FILTER(<> '')) Bin.Code WHERE("Location Code" = FIELD("Location Code"),
                                                                               "Zone Code" = FIELD("Zone Code"));
        }
        field(7301; "Zone Code"; Code[10])
        {
            Caption = 'Zone Code';
            TableRelation = Zone.Code WHERE("Location Code" = FIELD("Location Code"));
        }
        field(7310; "Location Name"; Text[100])
        {
            CalcFormula = Lookup (Location.Name WHERE(Code = FIELD("Location Code")));
            Caption = 'Target Location Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7311; "Zone Description"; Text[100])
        {
            CalcFormula = Lookup (Zone.Description WHERE("Location Code" = FIELD("Location Code"),
                                                         Code = FIELD("Zone Code")));
            Caption = 'Target Zone Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7312; "Bin Description"; Text[100])
        {
            CalcFormula = Lookup (Bin.Description WHERE("Location Code" = FIELD("Location Code"),
                                                        Code = FIELD("Bin Code")));
            Caption = 'Target Bin Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232650; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
        }
        field(5232651; Colour; Code[35])
        {
            Caption = 'colore';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(5232652; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(5232653; Size; Code[10])
        {
            Caption = 'Size';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(5232654; "Colour Description"; Text[50])
        {
            CalcFormula = Lookup ("Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232655; "EAN-Code"; Code[20])
        {
            Caption = 'EAN-Code';
            TableRelation = EAN;
            ValidateTableRelation = false;
        }
        field(5232656; "Create from user"; Code[50])
        {
            Caption = 'Create from user';
            TableRelation = User."User Name";
        }
        field(5232657; "Create Date"; Date)
        {
            Caption = 'Create Date';
        }
        field(5232658; "Create Time"; Time)
        {
            Caption = 'Create Time';
        }
        field(5232659; "Whse. Replenishment from Zone"; Code[10])
        {
            Caption = 'Whse. Replenishment from Zone';
            TableRelation = Zone.Code WHERE("Location Code" = FIELD("Location Code"));
        }
        field(5232660; "Manuell created"; Boolean)
        {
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

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'You cannot rename a %1.', Comment = '%1';
    begin
        Error(RenameNotAllowedErr, TableCaption());
    end;
}

