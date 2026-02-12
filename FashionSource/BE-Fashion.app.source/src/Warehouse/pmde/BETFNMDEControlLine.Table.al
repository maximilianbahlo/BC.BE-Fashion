/// <summary>
/// [pmde]
/// Modules:
/// </summary>
table 5407684 "BET FN MDE Control Line"
{
    Caption = 'MDE Control Line';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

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
            ToolTip = 'Specifies the current Company Name.';
        }
        field(9; "Picking Type"; Option)
        {
            Caption = 'Picking Type';
            OptionCaption = 'Single Order,Multi Order,One Item Order,,,,,,,Total';
            OptionMembers = "Single Order","Multi Order","One Item Order",,,,,,,Total;
            ToolTip = 'Specifies Picking Type. The Value were calculated with the Picking type.';
        }
        field(10; "No.of.Whse.Shipments"; Integer)
        {
            BlankZero = true;
            Caption = 'No. of. Warehouse Shipments';
            ToolTip = 'Specifies No Of. Warehouse Shipments in the System.';
        }
        field(11; "No.of.Whse.Shipments(open)"; Integer)
        {
            BlankZero = true;
            Caption = 'No. of. Warehouse Shipments (open)';
            ToolTip = 'Specifies No Of. Warehouse Shipments in Status open in the System.';
        }
        field(12; "No.of.Whse.Shipments(Released)"; Integer)
        {
            BlankZero = true;
            Caption = 'No. of. Warehouse Shipments (Released)';
            ToolTip = 'Specifies No Of. Warehouse Shipments in Status released in the System.';
        }
        field(13; "No.of.Whse.Shipments(InPick)"; Integer)
        {
            BlankZero = true;
            Caption = 'No. of. Warehouse Shipments (In Pick)';
            ToolTip = 'Specifies No Of. Warehouse Shipments in picking in the System.';
        }
        field(14; "No.of.Whse.Shipments(PickFin)"; Integer)
        {
            BlankZero = true;
            Caption = 'No. of. Warehouse Shipments (finished pick)';
            ToolTip = 'Specifies No Of. Warehouse Shipments in picking is finished in the System.';
        }
        field(15; "Qty.Whse.Shipments"; Integer)
        {
            BlankZero = true;
            Caption = 'Quantity Warehouse Shipments';
            ToolTip = 'Specifies Quantity in Warehouse Shipments in the System.';
        }
        field(16; "Qty.Whse.Shipments(open)"; Integer)
        {
            BlankZero = true;
            Caption = 'Quantity Warehouse Shipments (open)';
            ToolTip = 'Specifies Quantity in Warehouse Shipments in Status open in the System.';
        }
        field(17; "Qty.Whse.Shipments(Released)"; Integer)
        {
            BlankZero = true;
            Caption = 'Quantity Warehouse Shipments (Released)';
            ToolTip = 'Specifies Quantity in Warehouse Shipments in Status released in the System.';
        }
        field(18; "Qty.Whse.Shipments(InPick)"; Integer)
        {
            BlankZero = true;
            Caption = 'Quantity Warehouse Shipments (In Pick)';
            ToolTip = 'Specifies Quantity in Warehouse Shipments in picking in the System.';
        }
        field(19; "Qty.Whse.Shipments(PickFin)"; Integer)
        {
            BlankZero = true;
            Caption = 'Quantity Warehouse Shipments (finished pick)';
            ToolTip = 'Specifies Quantity in Warehouse Shipments in picking finished in the System.';
        }
        field(20; "No of.Whs.Activities"; Integer)
        {
            BlankZero = true;
            Caption = 'No of.Whs.Activities';
            ToolTip = 'Specifies the value of the No of.Whs.Activities field.';
        }
        field(21; "No of.Whs.Activities(not ass)"; Integer)
        {
            BlankZero = true;
            Caption = 'No of.Whs.Activities (not assigned)';
            ToolTip = 'Specifies the value of the No of.Whs.Activities (not assigned) field.';
        }
        field(22; "No of.Whs.Activities(started)"; Integer)
        {
            BlankZero = true;
            Caption = 'No of.Whs.Activities (started)';
            ToolTip = 'Specifies the value of the Quantity in Whse.Activities (not started) field.';
        }
        field(23; "No of.Whs.Activities(nstarted)"; Integer)
        {
            BlankZero = true;
            Caption = 'No of.Whs.Activities (not started)';
            ToolTip = 'Specifies the value of the No of.Whs.Activities (not started) field.';
        }
        field(30; "Qty.in Whse.Activities"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity in Whse.Activities';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the value of the Quantity in Whse.Activities field.';
        }
        field(31; "Qty.in Whse.Activities(notass)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity in Whse.Activities (not assigned)';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the value of the Quantity in Whse.Activities (not assigned) field.';
        }
        field(32; "Qty.inWhse.Activities(started)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity in Whse.Activities (started)';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the value of the Quantity in Whse.Activities (started) field.';
        }
        field(33; "Qty.inWhse.Activities(nstarted"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity in Whse.Activities (not started)';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the value of the Quantity in Whse.Activities (not started) field.';
        }
        field(40; "No of.POS Whs.Activities"; Integer)
        {
            BlankZero = true;
            Caption = 'No of.Position Whs.Activities';
            ToolTip = 'Specifies the value of the No of.Position Whs.Activities field.';
        }
        field(41; "No of.POS Activities(not ass)"; Integer)
        {
            BlankZero = true;
            Caption = 'No of.Position Whs.Activities (not assigned)';
            ToolTip = 'Specifies the value of the No of.Position Whs.Activities (not assigned) field.';
        }
        field(42; "No of.POS Activities(started)"; Integer)
        {
            BlankZero = true;
            Caption = 'No of.Position Whs.Activities (started)';
            ToolTip = 'Specifies the value of the No of.Position Whs.Activities (started) field.';
        }
        field(43; "No of.POS Activities(nstarted)"; Integer)
        {
            BlankZero = true;
            Caption = 'No of.Position Whs.Activities (not started)';
            ToolTip = 'Specifies the value of the No of.Position Whs.Activities (not started) field.';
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

