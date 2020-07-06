table 5232548 "Purch. Cr. Memo Hdr. Extended"
{
    // beterna USC 28.04.2017 Objekt angelegt (#901)

    Caption = 'Purch. Cr. Memo Hdr. Extended';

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
    procedure InsertPurchCrMemoHeaderExtFromPurchCrMemoHeader(PurchCrMemoHdr_PT: Record "Purch. Cr. Memo Hdr.")
    var
        PurchCrMemoHdrExtended_LT: Record "Purch. Cr. Memo Hdr. Extended";
    begin
        // beterna USC 28.04.2017 (#901)
        PurchCrMemoHdrExtended_LT.Init();
        PurchCrMemoHdrExtended_LT."No." := PurchCrMemoHdr_PT."No.";
        PurchCrMemoHdrExtended_LT.Insert();
    end;

    [Scope('OnPrem')]
    procedure DeletePurchCrMemoHeaderExtFromPurchCrMemoHeader(PurchCrMemoHdr_PT: Record "Purch. Cr. Memo Hdr.")
    var
        PurchCrMemoHdrExtended_LT: Record "Purch. Cr. Memo Hdr. Extended";
    begin
        // beterna USC 28.04.2017 (#901)
        if PurchCrMemoHdrExtended_LT.Get(PurchCrMemoHdr_PT."No.") then
            PurchCrMemoHdrExtended_LT.Delete();
    end;
}

