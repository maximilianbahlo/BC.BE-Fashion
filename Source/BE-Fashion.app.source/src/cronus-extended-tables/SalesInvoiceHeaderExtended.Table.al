table 5232542 "Sales Invoice Header Extended"
{
    // beterna USC 25.04.2017 Objekt angelegt (#901)

    Caption = 'Sales Invoice Header Extended';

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
    procedure InsertSalesInvHeaderExtFromSalesInvHeader(SalesInvHeader_PT: Record "Sales Invoice Header")
    var
        SalesInvHeaderExtended_LT: Record "Sales Invoice Header Extended";
    begin
        // beterna USC 25.04.2017 (#901)
        SalesInvHeaderExtended_LT.Init();
        SalesInvHeaderExtended_LT."No." := SalesInvHeader_PT."No.";
        SalesInvHeaderExtended_LT.Insert();
    end;

    [Scope('OnPrem')]
    procedure DeleteSalesInvHeaderExtFromSalesInvHeader(SalesInvHeader_PT: Record "Sales Invoice Header")
    var
        SalesInvHeaderExtended_LT: Record "Sales Invoice Header Extended";
    begin
        // beterna USC 25.04.2017 (#901)
        if SalesInvHeaderExtended_LT.Get(SalesInvHeader_PT."No.") then
            SalesInvHeaderExtended_LT.Delete();
    end;
}

