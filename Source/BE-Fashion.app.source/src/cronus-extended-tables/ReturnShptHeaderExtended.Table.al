table 5232550 "Return Shpt. Header Extended"
{
    // beterna CLI 07.05.19 - #1309 Objekt angelegt

    Caption = 'Return Shipment Header Extended';

    fields
    {
        field(3; "No."; Code[20])
        {

            Caption = 'No.';
            DataClassification = CustomerContent;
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
    procedure InsertReturnShptHeaderExtFromReturnShptHeader(ReturnShipmentHeader_PT: Record "Return Shipment Header")
    var
        ReturnShptHeaderExtended_LT: Record "Return Shpt. Header Extended";
    begin
        // beterna CLI 07.05.19
        ReturnShptHeaderExtended_LT.Init();
        ReturnShptHeaderExtended_LT."No." := ReturnShipmentHeader_PT."No.";
        ReturnShptHeaderExtended_LT.Insert();
    end;

    [Scope('OnPrem')]
    procedure DeleteReturnShptHeaderExtFromReturnShptHeader(ReturnShipmentHeader_PT: Record "Return Shipment Header")
    var
        ReturnShptHeaderExtended_LT: Record "Return Shpt. Header Extended";
    begin
        // beterna CLI 07.05.19
        if ReturnShptHeaderExtended_LT.Get(ReturnShipmentHeader_PT."No.") then
            ReturnShptHeaderExtended_LT.Delete();
    end;
}

