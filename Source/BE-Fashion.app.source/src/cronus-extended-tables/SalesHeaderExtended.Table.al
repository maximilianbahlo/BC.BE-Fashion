table 5232540 "Sales Header Extended"
{
    // beterna USC 25.04.2017 Objekt angelegt (#901)

    Caption = 'Sales Header Extended';

    fields
    {
        field(1; "Document Type"; Option)
        {
            Caption = 'Document Type';
            Editable = false;
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order";
        }
        field(3; "No."; Code[20])
        {
            Caption = 'No.';
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Document Type", "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    [Scope('OnPrem')]
    procedure InsertSalesHeaderExtFromSalesHeader(SalesHeader_PT: Record "Sales Header")
    var
        SalesHeaderExtended_LT: Record "Sales Header Extended";
    begin
        // beterna USC 25.04.2017 (#901)
        // Insert Sales Header Extension
        SalesHeaderExtended_LT.Init();
        SalesHeaderExtended_LT."Document Type" := SalesHeader_PT."Document Type";
        SalesHeaderExtended_LT."No." := SalesHeader_PT."No.";
        SalesHeaderExtended_LT.Insert();
    end;

    [Scope('OnPrem')]
    procedure DeleteSalesHeaderExtFromSalesHeader(SalesHeader_PT: Record "Sales Header")
    var
        SalesHeaderExtended_LT: Record "Sales Header Extended";
    begin
        // beterna USC 25.04.2017 (#901)
        // Delete sales header extension
        if SalesHeaderExtended_LT.Get(SalesHeader_PT."Document Type", SalesHeader_PT."No.") then
            SalesHeaderExtended_LT.Delete();
    end;
}

