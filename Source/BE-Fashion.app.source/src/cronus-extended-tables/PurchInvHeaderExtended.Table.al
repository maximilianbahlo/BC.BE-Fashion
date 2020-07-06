table 5232547 "Purch. Inv. Header Extended"
{
    // beterna USC 28.04.2017 Objekt angelegt (#901)

    Caption = 'Purch. Inv. Header Exended';

    fields
    {
        field(3; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
            Editable = false;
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
    procedure InsertPurchInvHeaderExtFromPurchInvHeader(PurchInvHeader_PT: Record "Purch. Inv. Header")
    var
        PurchInvHeaderExtended_LT: Record "Purch. Inv. Header Extended";
    begin
        // beterna USC 28.04.2017 (#901)
        PurchInvHeaderExtended_LT.Init();
        PurchInvHeaderExtended_LT."No." := PurchInvHeader_PT."No.";
        PurchInvHeaderExtended_LT.Insert();
    end;

    [Scope('OnPrem')]
    procedure DeletePurchInvHeaderExtFromPurchInvHeader(PurchInvHeader_pt: Record "Purch. Inv. Header")
    var
        PurchInvHeaderExtended_LT: Record "Purch. Inv. Header Extended";
    begin
        // beterna USC 28.04.2017 (#901)
        if PurchInvHeaderExtended_LT.Get(PurchInvHeader_pt."No.") then
            PurchInvHeaderExtended_LT.Delete();
    end;
}

