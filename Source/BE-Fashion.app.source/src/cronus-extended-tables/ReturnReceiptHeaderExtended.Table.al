table 5232551 "Return Receipt Header Extended"
{
    // beterna CLI 07.05.19 - #1309 Objekt angelegt

    Caption = 'Return Receipt Header Extended';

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
    procedure InsertReturnReceiptHeaderExtFromReturnReceiptHeader(ReturnReceiptHeader_PT: Record "Return Receipt Header")
    var
        ReturnReceiptHeaderExtended_LT: Record "Return Receipt Header Extended";
    begin
        // beterna CLI 07.05.19
        ReturnReceiptHeaderExtended_LT.Init();
        ReturnReceiptHeaderExtended_LT."No." := ReturnReceiptHeader_PT."No.";
        ReturnReceiptHeaderExtended_LT.Insert();
    end;

    [Scope('OnPrem')]
    procedure DeleteReturnReceiptHeaderExtFromReturnReceiptHeader(ReturnReceiptHeader_PT: Record "Return Receipt Header")
    var
        ReturnReceiptHeaderExtended_LT: Record "Return Receipt Header Extended";
    begin
        // beterna CLI 07.05.19
        if ReturnReceiptHeaderExtended_LT.Get(ReturnReceiptHeader_PT."No.") then
            ReturnReceiptHeaderExtended_LT.Delete();
    end;
}

