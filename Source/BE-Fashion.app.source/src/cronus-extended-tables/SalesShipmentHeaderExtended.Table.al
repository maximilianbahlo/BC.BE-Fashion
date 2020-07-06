table 5232541 "Sales Shipment Header Extended"
{
    // beterna USC 25.04.2017 Objekt angelegt (#901)

    Caption = 'Sales Shipment Header Extended';

    fields
    {
        field(3; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    [Scope('OnPrem')]
    procedure InsertSalesShipHeaderExtFromSalesShipHeader(SalesShipHeader_PT: Record "Sales Shipment Header")
    var
        SalesShipHeaderExtended_LT: Record "Sales Shipment Header Extended";
    begin
        // beterna USC 25.04.2017 (#901)
        SalesShipHeaderExtended_LT.Init();
        SalesShipHeaderExtended_LT."No." := SalesShipHeader_PT."No.";
        SalesShipHeaderExtended_LT.Insert();
    end;

    [Scope('OnPrem')]
    procedure DeleteSalesShipHeaderExtFromSalesShipHeader(SalesShipHeader_PT: Record "Sales Shipment Header")
    var
        SalesShipHeaderExtended_LT: Record "Sales Shipment Header Extended";
    begin
        // beterna USC 25.04.2017 (#901)
        if SalesShipHeaderExtended_LT.Get(SalesShipHeader_PT."No.") then
            SalesShipHeaderExtended_LT.Delete();
    end;
}

