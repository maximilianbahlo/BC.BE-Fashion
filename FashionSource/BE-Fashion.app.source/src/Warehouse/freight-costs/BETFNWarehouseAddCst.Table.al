/// <summary>
/// [freight-costs]
/// Modules: 
/// </summary>
table 5079269 "BET FN Warehouse Add Cst"
{
    Caption = 'Whse. Additional Costs';
    DrillDownPageId = "BET FN Warehouse Add Cst";
    LookupPageId = "BET FN Warehouse Add Cst";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "Resource" = r;

    fields
    {
        field(1; "Warehouse Shipment No."; Code[20])
        {
            Caption = 'Warehouse Shipment No.';
            TableRelation = "Warehouse Shipment Header";
            ToolTip = 'Specifies the Warehouse Shipment No.';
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
            Caption = 'Resource Description';
            ToolTip = 'Specifies the Resource Description.';
        }
        field(12; Quantity; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the Quantity.';
        }
        field(13; "Unit Price"; Decimal)
        {
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Unit Price';
            MinValue = 0;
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
        field(15; Empty; Integer)
        {
            Caption = 'Warehouse Shipment No.';
            Enabled = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#48402 Pending removal - Field Empty uses wrong data type (29.5)';
            ObsoleteTag = '27.5';
        }
#pragma warning restore PC0020
        field(16; EmptyNo; Code[20])
        {
            Caption = 'Warehouse Shipment No.';
            Enabled = false;
        }
        field(17; "Is Freight"; Boolean)
        {
            Caption = 'Is Freight';
            ToolTip = 'Specifies the Is Freight.';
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

