/// <summary>
/// [pmde]
/// Modules:
/// </summary>
table 5407684 "BET FN MDE Control Line"
{
    Caption = 'MDE Control Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Enty No."; Integer)
        {
            Caption = 'Enty No.';
        }
        field(8; Company; Text[50])
        {
            Caption = 'Company';
            TableRelation = Company;
        }
        field(9; "Picking Type"; Option)
        {
            Caption = 'Picking Type';
            OptionCaption = 'Single Order,Multi Order,One Item Order,,,,,,,Total';
            OptionMembers = "Single Order","Multi Order","One Item Order",,,,,,,Total;
        }
        field(10; "No.of.Whse.Shipments"; Integer)
        {
            BlankZero = true;
            Caption = 'No. of. Warehouse Shipments';
        }
        field(11; "No.of.Whse.Shipments(open)"; Integer)
        {
            BlankZero = true;
            Caption = 'No. of. Warehouse Shipments (open)';
        }
        field(12; "No.of.Whse.Shipments(Released)"; Integer)
        {
            BlankZero = true;
            Caption = 'No. of. Warehouse Shipments (Released)';
        }
        field(13; "No.of.Whse.Shipments(InPick)"; Integer)
        {
            BlankZero = true;
            Caption = 'No. of. Warehouse Shipments (In Pick)';
        }
        field(14; "No.of.Whse.Shipments(PickFin)"; Integer)
        {
            BlankZero = true;
            Caption = 'No. of. Warehouse Shipments (finished pick)';
        }
        field(15; "Qty.Whse.Shipments"; Integer)
        {
            BlankZero = true;
            Caption = 'Quantity Warehouse Shipments';
        }
        field(16; "Qty.Whse.Shipments(open)"; Integer)
        {
            BlankZero = true;
            Caption = 'Quantity Warehouse Shipments (open)';
        }
        field(17; "Qty.Whse.Shipments(Released)"; Integer)
        {
            BlankZero = true;
            Caption = 'Quantity Warehouse Shipments (Released)';
        }
        field(18; "Qty.Whse.Shipments(InPick)"; Integer)
        {
            BlankZero = true;
            Caption = 'Quantity Warehouse Shipments (In Pick)';
        }
        field(19; "Qty.Whse.Shipments(PickFin)"; Integer)
        {
            BlankZero = true;
            Caption = 'Quantity Warehouse Shipments (finished pick)';
        }
        field(20; "No of.Whs.Activities"; Integer)
        {
            BlankZero = true;
            Caption = 'No of.Whs.Activities';
        }
        field(21; "No of.Whs.Activities(not ass)"; Integer)
        {
            BlankZero = true;
            Caption = 'No of.Whs.Activities (not assigned)';
        }
        field(22; "No of.Whs.Activities(started)"; Integer)
        {
            BlankZero = true;
            Caption = 'No of.Whs.Activities (started)';
        }
        field(23; "No of.Whs.Activities(nstarted)"; Integer)
        {
            BlankZero = true;
            Caption = 'No of.Whs.Activities (not started)';
        }
        field(30; "Qty.in Whse.Activities"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity in Whse.Activities';
            DecimalPlaces = 0 : 2;
        }
        field(31; "Qty.in Whse.Activities(notass)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity in Whse.Activities (not assigned)';
            DecimalPlaces = 0 : 2;
        }
        field(32; "Qty.inWhse.Activities(started)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity in Whse.Activities (started)';
            DecimalPlaces = 0 : 2;
        }
        field(33; "Qty.inWhse.Activities(nstarted"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity in Whse.Activities (not started)';
            DecimalPlaces = 0 : 2;
        }
        field(40; "No of.POS Whs.Activities"; Integer)
        {
            BlankZero = true;
            Caption = 'No of.Position Whs.Activities';
        }
        field(41; "No of.POS Activities(not ass)"; Integer)
        {
            BlankZero = true;
            Caption = 'No of.Position Whs.Activities (not assigned)';
        }
        field(42; "No of.POS Activities(started)"; Integer)
        {
            BlankZero = true;
            Caption = 'No of.Position Whs.Activities (started)';
        }
        field(43; "No of.POS Activities(nstarted)"; Integer)
        {
            BlankZero = true;
            Caption = 'No of.Position Whs.Activities (not started)';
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

