table 5079269 "Whse. Additional Costs"
{
    Caption = 'Whse. Additional Costs';
    DrillDownPageID = "Whse. Additional Costs";
    LookupPageID = "Whse. Additional Costs";

    fields
    {
        field(1; "Warehouse Shipment No."; Code[20])
        {
            Caption = 'Warehouse Shipment No.';
            TableRelation = "Warehouse Shipment Header";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(10; Resource; Code[20])
        {
            Caption = 'Resource';
            TableRelation = Resource;

            trigger OnValidate()
            var
                Resource_LT: Record Resource;
                WhseFreightCostMgt_LC: Codeunit "Whse. Freight Cost Mgt.";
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
        field(11; "Resource Description"; Text[50])
        {
            Caption = 'Resource Description';
        }
        field(12; Quantity; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(13; "Unit Price"; Decimal)
        {
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Unit Price';
            MinValue = 0;
        }
        field(14; "Source Type"; Option)
        {
            Caption = 'Source Type';
            OptionCaption = 'Manually,From Freight Cost Calculation';
            OptionMembers = Manually,"From Freight Cost Calculation";
        }
        field(15; Empty; Integer)
        {
            Caption = 'Warehouse Shipment No.';
            Enabled = false;
        }
        field(17; "Is Freight"; Boolean)
        {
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

