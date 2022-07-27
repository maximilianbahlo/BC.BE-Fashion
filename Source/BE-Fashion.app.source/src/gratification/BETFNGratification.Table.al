/// <summary>
/// [gratification]
/// Modules: 
/// </summary>
table 5079246 "BET FN Gratification"
{
    // BEDAV THK 23.04.14 - komplett überarbeitet

    Caption = 'Gratification';
    DataCaptionFields = Type, "No.";
    DataClassification = CustomerContent;

    fields
    {
        field(1; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            OptionCaption = 'Vendor,Customer,Contact';
            OptionMembers = Vendor,Customer,Contact;
        }
        field(2; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
            TableRelation = if (Type = CONST(Customer)) Customer."No."
            else
            if (Type = CONST(Vendor)) Vendor."No."
            else
            if (Type = CONST(Contact)) Contact."No.";
        }
        field(4; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(5; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(6; "Sales from (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales from (LCY)';

            trigger OnValidate()
            begin
                if ("Sales from (LCY)" <> 0) and ("Sales to (LCY)" <> 0) and ("Sales from (LCY)" > "Sales to (LCY)") then
                    Error(SalesFromMustBeLessThanSalesToErr)
            end;
        }
        field(7; "Sales to (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales to (LCY)';

            trigger OnValidate()
            begin
                if ("Sales from (LCY)" <> 0) and ("Sales to (LCY)" <> 0) and ("Sales from (LCY)" > "Sales to (LCY)") then
                    Error(SalesFromMustBeLessThanSalesToErr)
            end;
        }
        field(8; "Gratification %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Gratification %';
        }
        field(9; "From Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'From Date';

            trigger OnValidate()
            begin
                if ("From Date" <> 0D) and ("To Date" <> 0D) and ("From Date" > "To Date") then
                    Error(FromDateMustBeLessThanToDateErr);
            end;
        }
        field(10; "To Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'To Date';

            trigger OnValidate()
            begin
                if ("From Date" <> 0D) and ("To Date" <> 0D) and ("From Date" > "To Date") then
                    Error(FromDateMustBeLessThanToDateErr);
            end;
        }
    }

    keys
    {
        key(Key1; Type, "No.", "Code", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "No.", Type, "Code", "Sales from (LCY)")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Renaming is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        FromDateMustBeLessThanToDateErr: Label 'From Date must be less than To Date.';
        SalesFromMustBeLessThanSalesToErr: Label 'Sales from must be less than Sales to.';
}

