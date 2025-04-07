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
            ToolTip = 'Specifies the Bin Level 1.';
        }
        field(5232651; "BET FN Bin Level 2"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Level 2 (Street)';
            Editable = false;
            ToolTip = 'Specifies the Bin Level 2.';
        }
        field(5232652; "BET FN Bin Level 3"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Level 3 (House)';
            Editable = false;
            ToolTip = 'Specifies the Bin Level 3.';
        }
        field(5232653; "BET FN Bin Level 4"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Level 4 (Floor)';
            Editable = false;
            ToolTip = 'Specifies the Bin Level 4.';
        }
        field(5232654; "BET FN Bin Level 5"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Level 5 (Flat)';
            Editable = false;
            ToolTip = 'Specifies the Bin Level 5.';
        }
        field(5232655; "BET FN Bin Level 6"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Level 6';
            Editable = false;
            ToolTip = 'Specifies the Bin Level 6.';
        }
        field(5232660; "BET FN Zone Description"; Text[100])
        {

            CalcFormula = lookup(Zone.Description where("Location Code" = field("Location Code"),
                                                         Code = field("Zone Code")));
            Caption = 'Zone Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Zone Description.';
        }
        field(5232670; "BET FN Last Physical Invt Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Phys. Inv. Date';
            ToolTip = 'Specifies the Date of the Last Physical Inventory.';
        }
        field(5232671; "BET FN Last Physical Invt User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Phys. Inv. User';
            TableRelation = "Warehouse Employee"."User ID";
            ToolTip = 'Specifies the User of the Last Physical Inventory.';
        }
        field(5232672; "BET FN Last Physical Invt Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Phys. Inv. Time';
            ToolTip = 'Specifies the Time of the Last Physical Inventory.';
        }
        field(5232673; "BET FN No Of Bin Contents"; Integer)
        {
            BlankZero = true;
            CalcFormula = count("Bin Content" where("Location Code" = field("Location Code"),
                                                     "Bin Code" = field(Code)));
            Caption = 'No. of Bin Contents';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Bin Contents.';
        }
        field(5232674; "BET FN No Of Whse Shpt Doc"; Integer)
        {
            BlankZero = true;
            CalcFormula = count("Warehouse Shipment Header" where("Location Code" = field("Location Code"),
                                                                   "BET FN 2MP Pick From Bin" = field(Code)));
            Caption = 'No. of Whse. Shpt. Doc. ass.';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Removed;
            ObsoleteReason = 'field BET FN 2MP Pick From Bin removed';
            ObsoleteTag = '23.0';
        }
    }
}
