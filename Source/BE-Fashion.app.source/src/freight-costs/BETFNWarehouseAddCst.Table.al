/// <summary>
/// [freight-costs]
/// Modules: 
/// </summary>
table 5079269 "BET FN Warehouse Add Cst"
{
    Caption = 'Whse. Additional Costs';
    DrillDownPageID = "BET FN Warehouse Add Cst";
    LookupPageID = "BET FN Warehouse Add Cst";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Warehouse Shipment No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Warehouse Shipment No.';
            TableRelation = "Warehouse Shipment Header";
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

            trigger OnValidate()
            var
                Resource_LT: Record Resource;
                WhseFreightCostMgt_LC: Codeunit "BET FN Warehouse Frt Cst Mgt";
                FreightCostAlreadyExistErr: Label 'Freight Costs allready exists in Sales Orders.';
            begin
                if Resource_LT.Get(Resource) then
                    "Resource Description" := Resource_LT.Name
                else
                    "Resource Description" := '';

                "Is Freight" := WhseFreightCostMgt_LC.IsResourceFreight(Resource);

                // bei manueller EIngabe --> Prüfen ob im Auftrag schon Fracht vorhanden ist
                if "Is Freight" then
                    if CurrFieldNo = FieldNo(Resource) then begin
                        Clear(WhseFreightCostMgt_LC);
                        if WhseFreightCostMgt_LC.CheckFreightCostExists(Database::"Warehouse Shipment Header", "Warehouse Shipment No.") then
                            Error(FreightCostAlreadyExistErr);
                    end;
            end;
        }
        field(11; "Resource Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Resource Description';
        }
        field(12; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(13; "Unit Price"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Unit Price';
            MinValue = 0;
        }
        field(14; "Source Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            OptionCaption = 'Manually,From Freight Cost Calculation';
            OptionMembers = Manually,"From Freight Cost Calculation";
        }
        field(15; Empty; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Warehouse Shipment No.';
            Enabled = false;
        }
        field(17; "Is Freight"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Freight';
        }
    }

    keys
    {
        key(Key1; "Warehouse Shipment No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

