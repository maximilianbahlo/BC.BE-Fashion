/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407844 "Bin Ext" extends Bin
{
    fields
    {
        field(5232650; "Bin Level 1"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Bin Level 1 (Area)';
            Description = 'FN WHS';
            Editable = false;
        }
        field(5232651; "Bin Level 2"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Level 2 (Street)';
            Description = 'FN WHS';
            Editable = false;
        }
        field(5232652; "Bin Level 3"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Level 3 (House)';
            Description = 'FN WHS';
            Editable = false;
        }
        field(5232653; "Bin Level 4"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Level 4 (Floor)';
            Description = 'FN WHS';
            Editable = false;
        }
        field(5232654; "Bin Level 5"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Level 5 (Flat)';
            Description = 'FN WHS';
            Editable = false;
        }
        field(5232655; "Bin Level 6"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Level 6';
            Description = 'FN WHS';
            Editable = false;
        }
        field(5232660; "Zone Description"; Text[100])
        {

            CalcFormula = Lookup (Zone.Description WHERE("Location Code" = FIELD("Location Code"),
                                                         Code = FIELD("Zone Code")));
            Caption = 'Zone Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232670; "Last Phys. Inv. Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Phys. Inv. Date';
            Description = 'FN WHS';
        }
        field(5232671; "Last Phys. Inv. User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Phys. Inv. User';
            Description = 'FN WHS';
            TableRelation = "Warehouse Employee"."User ID";
        }
        field(5232672; "Last Phys. Inv. Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Phys. Inv. Time';
            Description = 'FN WHS';
        }
        field(5232673; "No. of Bin Contents"; Integer)
        {

            BlankZero = true;
            CalcFormula = Count ("Bin Content" WHERE("Location Code" = FIELD("Location Code"),
                                                     "Bin Code" = FIELD(Code)));
            Caption = 'No. of Bin Contents';
            Description = 'FN WHS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232674; "No. of Whse. Shpt. Doc. ass."; Integer)
        {

            BlankZero = true;
            CalcFormula = Count ("Warehouse Shipment Header" WHERE("Location Code" = FIELD("Location Code"),
                                                                   "2 Step Multip. Pick From Bin" = FIELD(Code)));
            Caption = 'No. of Whse. Shpt. Doc. ass.';
            Description = 'FN WHS';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
