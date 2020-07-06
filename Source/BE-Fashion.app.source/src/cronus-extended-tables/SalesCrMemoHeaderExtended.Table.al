table 5232543 "Sales Cr.Memo Header Extended"
{
    // beterna USC 25.04.2017 Objekjt angelegt (#901)

    Caption = 'Sales Cr.Memo Header Extended';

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
    procedure InsertSalesCrMemoHeaderExtFromSalesCrMemoHeader(SalesCrMemoHeader_PT: Record "Sales Cr.Memo Header")
    var
        SalesCrMemoHeaderExtended_LT: Record "Sales Cr.Memo Header Extended";
    begin
        // beterna USC 25.04.2017 (#901)
        SalesCrMemoHeaderExtended_LT.Init();
        SalesCrMemoHeaderExtended_LT."No." := SalesCrMemoHeader_PT."No.";
        SalesCrMemoHeaderExtended_LT.Insert();
    end;

    [Scope('OnPrem')]
    procedure DeleteSalesCrMemoHeaderExtFromSalesCrMemoHeader(SalesCrMemoHeader_PT: Record "Sales Cr.Memo Header")
    var
        SalesCrMemoHeaderExtended_LT: Record "Sales Cr.Memo Header Extended";
    begin
        // beterna USC 25.04.2017 (#901)
        if SalesCrMemoHeaderExtended_LT.Get(SalesCrMemoHeader_PT."No.") then
            SalesCrMemoHeaderExtended_LT.Delete();
    end;
}

