table 5232544 "Sales Header Archive Extended"
{
    // beterna USC 25.04.2017 Objekt angelegt (#901)

    Caption = 'Sales Header Archive Extended';

    fields
    {
        field(1; "Document Type"; Enum "Sales Document Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Document Type';
            Editable = false;
        }
        field(3; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
            Editable = false;
        }
        field(5047; "Version No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Version No.';
            Editable = false;
        }
        field(5048; "Doc. No. Occurrence"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Doc. No. Occurrence';
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Document Type", "No.", "Version No.", "Doc. No. Occurrence")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    procedure InsertSalesHeaderArchExtFromSalesHeaderArch(SalesHeaderArch_PT: Record "Sales Header Archive")
    var
        SalesHeaderExtended_LT: Record "Sales Header Extended";
        SalesHeaderArchExtended_LT: Record "Sales Header Archive Extended";
    begin
        // beterna USC 25.04.2017 (#901)
        SalesHeaderArchExtended_LT.Init();
        SalesHeaderArchExtended_LT."Document Type" := SalesHeaderArch_PT."Document Type";
        SalesHeaderArchExtended_LT."No." := SalesHeaderArch_PT."No.";
        SalesHeaderArchExtended_LT."Doc. No. Occurrence" := SalesHeaderArch_PT."Doc. No. Occurrence";
        SalesHeaderArchExtended_LT."Version No." := SalesHeaderArch_PT."Version No.";
        SalesHeaderArchExtended_LT.Insert();

        if SalesHeaderExtended_LT.Get(SalesHeaderArch_PT."Document Type", SalesHeaderArch_PT."No.") then begin
            SalesHeaderArchExtended_LT.TransferFields(SalesHeaderExtended_LT);
            SalesHeaderArchExtended_LT.Modify();
        end;
    end;

    [Scope('OnPrem')]
    procedure DeleteSalesHeaderArchExtFromSalesHeaderArch(SalesHeaderArch_PT: Record "Sales Header Archive")
    var
        SalesHeaderArchExtended_LT: Record "Sales Header Archive Extended";
    begin
        // beterna USC 25.04.2017 (#901)
        if SalesHeaderArchExtended_LT.Get(SalesHeaderArch_PT."Document Type",
                                          SalesHeaderArch_PT."No.",
                                          SalesHeaderArch_PT."Doc. No. Occurrence",
                                          SalesHeaderArch_PT."Version No.")
        then
            SalesHeaderArchExtended_LT.Delete();
    end;
}

