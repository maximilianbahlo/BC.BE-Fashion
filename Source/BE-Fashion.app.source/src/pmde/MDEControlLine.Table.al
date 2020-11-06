/// <summary>
/// [pmde]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
table 5407684 "MDE Control Line"
{
    Caption = 'MDE Control Line';

    fields
    {
        field(1; "Enty No."; Integer)
        {
            Caption = 'Enty No.';
            DataClassification = ToBeClassified;
        }
        field(8; Company; Text[50])
        {
            Caption = 'Company';
            DataClassification = ToBeClassified;
            TableRelation = Company;
        }
        field(9; "Picking Type"; Option)
        {
            Caption = 'Picking Type';
            DataClassification = ToBeClassified;
            OptionCaption = 'Single Order,Multi Order,One Item Order,,,,,,,Total';
            OptionMembers = "Single Order","Multi Order","One Item Order",,,,,,,Total;
        }
        field(10; "No.of.Whse.Shipments"; Integer)
        {
            BlankZero = true;
            Caption = 'No. of. Warehouse Shipments';
            DataClassification = ToBeClassified;
        }
        field(11; "No.of.Whse.Shipments(open)"; Integer)
        {
            BlankZero = true;
            Caption = 'No. of. Warehouse Shipments (open)';
            DataClassification = ToBeClassified;
        }
        field(12; "No.of.Whse.Shipments(Released)"; Integer)
        {
            BlankZero = true;
            Caption = 'No. of. Warehouse Shipments (Released)';
            DataClassification = ToBeClassified;
        }
        field(13; "No.of.Whse.Shipments(InPick)"; Integer)
        {
            BlankZero = true;
            Caption = 'No. of. Warehouse Shipments (In Pick)';
            DataClassification = ToBeClassified;
        }
        field(14; "No.of.Whse.Shipments(PickFin)"; Integer)
        {
            BlankZero = true;
            Caption = 'No. of. Warehouse Shipments (finished pick)';
            DataClassification = ToBeClassified;
        }
        field(15; "Qty.Whse.Shipments"; Integer)
        {
            BlankZero = true;
            Caption = 'Quantity Warehouse Shipments';
            DataClassification = ToBeClassified;
        }
        field(16; "Qty.Whse.Shipments(open)"; Integer)
        {
            BlankZero = true;
            Caption = 'Quantity Warehouse Shipments (open)';
            DataClassification = ToBeClassified;
        }
        field(17; "Qty.Whse.Shipments(Released)"; Integer)
        {
            BlankZero = true;
            Caption = 'Quantity Warehouse Shipments (Released)';
            DataClassification = ToBeClassified;
        }
        field(18; "Qty.Whse.Shipments(InPick)"; Integer)
        {
            BlankZero = true;
            Caption = 'Quantity Warehouse Shipments (In Pick)';
            DataClassification = ToBeClassified;
        }
        field(19; "Qty.Whse.Shipments(PickFin)"; Integer)
        {
            BlankZero = true;
            Caption = 'Quantity Warehouse Shipments (finished pick)';
            DataClassification = ToBeClassified;
        }
        field(20; "No of.Whs.Activities"; Integer)
        {
            BlankZero = true;
            Caption = 'No of.Whs.Activities';
            DataClassification = ToBeClassified;
        }
        field(21; "No of.Whs.Activities(not ass)"; Integer)
        {
            BlankZero = true;
            Caption = 'No of.Whs.Activities (not assigned)';
            DataClassification = ToBeClassified;
        }
        field(22; "No of.Whs.Activities(started)"; Integer)
        {
            BlankZero = true;
            Caption = 'No of.Whs.Activities (started)';
            DataClassification = ToBeClassified;
        }
        field(23; "No of.Whs.Activities(nstarted)"; Integer)
        {
            BlankZero = true;
            Caption = 'No of.Whs.Activities (not started)';
            DataClassification = ToBeClassified;
        }
        field(30; "Qty.in Whse.Activities"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity in Whse.Activities';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 2;
        }
        field(31; "Qty.in Whse.Activities(notass)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity in Whse.Activities (not assigned)';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 2;
        }
        field(32; "Qty.inWhse.Activities(started)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity in Whse.Activities (started)';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 2;
        }
        field(33; "Qty.inWhse.Activities(nstarted"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity in Whse.Activities (not started)';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 2;
        }
        field(40; "No of.POS Whs.Activities"; Integer)
        {
            BlankZero = true;
            Caption = 'No of.Position Whs.Activities';
            DataClassification = ToBeClassified;
        }
        field(41; "No of.POS Activities(not ass)"; Integer)
        {
            BlankZero = true;
            Caption = 'No of.Position Whs.Activities (not assigned)';
            DataClassification = ToBeClassified;
        }
        field(42; "No of.POS Activities(started)"; Integer)
        {
            BlankZero = true;
            Caption = 'No of.Position Whs.Activities (started)';
            DataClassification = ToBeClassified;
        }
        field(43; "No of.POS Activities(nstarted)"; Integer)
        {
            BlankZero = true;
            Caption = 'No of.Position Whs.Activities (not started)';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Enty No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

