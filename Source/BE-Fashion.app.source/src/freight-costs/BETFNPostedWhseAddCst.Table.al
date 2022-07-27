/// <summary>
/// [freight-costs]
/// Modules: 
/// </summary>
table 5407699 "BET FN Posted Whse Add Cst"
{
    Caption = 'Posted Whse. Additional Costs';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Posted Warehouse Shipment No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Warehouse Shipment No.';
            TableRelation = "Posted Whse. Shipment Header";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(10; Resource; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Resource';
            TableRelation = Resource;
        }
        field(11; "Resource Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Resource Description';
        }
        field(12; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(13; "Unit Price"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Unit Price';
        }
        field(14; "Source Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            OptionCaption = 'Manually,From Freight Cost Calculation';
            OptionMembers = Manually,"From Freight Cost Calculation";
        }
        field(15; "Warehouse Shipment No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Warehouse Shipment No.';
            TableRelation = "Warehouse Shipment Header";
        }
        field(17; "Is Freight"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Freight';
        }
        field(101; "Quantity Invoiced"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Quantity Invoiced';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(102; "Quantity in Invoice"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Quantity in Invoice';
            DecimalPlaces = 0 : 5;
            Editable = false;

            trigger OnValidate()
            begin
                "Complete in Invoice" := "Quantity in Invoice" = Quantity;
            end;
        }
        field(103; "Complete in Invoice"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Complete in Invoice';
            Editable = false;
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

