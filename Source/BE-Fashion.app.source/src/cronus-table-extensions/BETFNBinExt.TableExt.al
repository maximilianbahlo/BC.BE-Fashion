/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407844 "BET FN Bin Ext" extends Bin
{
    fields
    {
        field(5232650; "BET FN Bin Level 1"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Bin Level 1 (Area)';
            Editable = false;
        }
        field(5232651; "BET FN Bin Level 2"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Level 2 (Street)';
            Editable = false;
        }
        field(5232652; "BET FN Bin Level 3"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Level 3 (House)';
            Editable = false;
        }
        field(5232653; "BET FN Bin Level 4"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Level 4 (Floor)';
            Editable = false;
        }
        field(5232654; "BET FN Bin Level 5"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Level 5 (Flat)';
            Editable = false;
        }
        field(5232655; "BET FN Bin Level 6"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Level 6';
            Editable = false;
        }
        field(5232660; "BET FN Zone Description"; Text[100])
        {

            CalcFormula = Lookup(Zone.Description WHERE("Location Code" = FIELD("Location Code"),
                                                         Code = FIELD("Zone Code")));
            Caption = 'Zone Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232670; "BET FN Last Physical Invt Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Phys. Inv. Date';
        }
        field(5232671; "BET FN Last Physical Invt User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Phys. Inv. User';
            TableRelation = "Warehouse Employee"."User ID";
        }
        field(5232672; "BET FN Last Physical Invt Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Phys. Inv. Time';
        }
        field(5232673; "BET FN No Of Bin Contents"; Integer)
        {
            BlankZero = true;
            CalcFormula = Count("Bin Content" WHERE("Location Code" = FIELD("Location Code"),
                                                     "Bin Code" = FIELD(Code)));
            Caption = 'No. of Bin Contents';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232674; "BET FN No Of Whse Shpt Doc"; Integer)
        {

            BlankZero = true;
            CalcFormula = Count("Warehouse Shipment Header" WHERE("Location Code" = FIELD("Location Code"),
                                                                   "BET FN 2MP Pick From Bin" = FIELD(Code)));
            Caption = 'No. of Whse. Shpt. Doc. ass.';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
