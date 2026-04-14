/// <summary>
/// [freight-costs]
/// Modules: 
/// </summary>
table 5407699 "BET FN Posted Whse Add Cst"
{
    Caption = 'Posted Whse. Additional Costs';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Posted Whse Add Cst";
    DrillDownPageId = "BET FN Posted Whse Add Cst";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Posted Warehouse Shipment No."; Code[20])
        {
            Caption = 'Posted Warehouse Shipment No.';
            TableRelation = "Posted Whse. Shipment Header";
            ToolTip = 'Specifies the Posted Warehouse Shipment No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the Line No.';
        }
        field(10; Resource; Code[20])
        {
            Caption = 'Resource';
            TableRelation = Resource;
            ToolTip = 'Specifies the Resource.';
        }
#pragma warning disable AS0086
        field(11; "Resource Description"; Text[100])
        {
            Caption = 'Resource Description';
            ToolTip = 'Specifies the Resource Description.';
        }
#pragma warning restore AS0086
        field(12; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity.';
        }
        field(13; "Unit Price"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Unit Price';
            ToolTip = 'Specifies the Unit Price.';
        }
        field(14; "Source Type"; Option)
        {
            Caption = 'Source Type';
            OptionCaption = 'Manually,From Freight Cost Calculation';
            OptionMembers = Manually,"From Freight Cost Calculation";
            ToolTip = 'Specifies the Source Type.';
        }
#pragma warning disable PC0020
        field(15; "Warehouse Shipment No."; Code[20])
        {
            Caption = 'Warehouse Shipment No.';
            TableRelation = "Warehouse Shipment Header";
            ToolTip = 'Specifies the Warehouse Shipment No.';
            ObsoleteState = Pending;
            ObsoleteReason = '#48402 Pending removal - Field No needs to be changed, cause of relation to other fields on other table (29.5)';
            ObsoleteTag = '27.5';
        }
#pragma warning restore PC0020
        field(16; "Warehouse Shipment No"; Code[20])
        {
            Caption = 'Warehouse Shipment No.';
            TableRelation = "Warehouse Shipment Header";
            ToolTip = 'Specifies the Warehouse Shipment No.';
        }
        field(17; "Is Freight"; Boolean)
        {
            Caption = 'Is Freight';
            ToolTip = 'Specifies if the line is freight.';
        }
        field(101; "Quantity Invoiced"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity Invoiced';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the quantity that is already invoiced.';
        }
        field(102; "Quantity in Invoice"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity in Invoice';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the quantity that is alreade contained in an invoice.';
            trigger OnValidate()
            begin
                "Complete in Invoice" := "Quantity in Invoice" = Quantity;
            end;
        }
        field(103; "Complete in Invoice"; Boolean)
        {
            Caption = 'Complete in Invoice';
            Editable = false;
            ToolTip = 'Specifies if the quantitity is completely included in invoices.';
        }
    }

    keys
    {
        key(Key1; "Posted Warehouse Shipment No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

