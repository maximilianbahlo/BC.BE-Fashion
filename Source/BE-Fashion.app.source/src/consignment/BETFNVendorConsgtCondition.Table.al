table 5079318 "BET FN Vendor Consgt Condition"
{
    Caption = 'Vendor Consignment Condition';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            NotBlank = true;
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
            NotBlank = true;
        }
        field(3; "Starting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Starting Date';

            trigger OnValidate()
            var
                InvalidEndingDateErr: Label 'Starting Date must be before (or equal) Ending Date.';
            begin
                if ("Starting Date" <> 0D) and ("Ending Date" <> 0D) and ("Ending Date" < "Starting Date") then
                    Error(InvalidEndingDateErr);
            end;
        }
        field(4; "Ending Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Ending Date';

            trigger OnValidate()
            var
                InvalidEndingDateErr: Label 'Ending Date must be after (or equal) Starting Date.';
                EndingDateErr: Label 'The field ending date for currently valid records can be changed only to an ending date in the future.';

            begin
                if ("Starting Date" <> 0D) and ("Ending Date" <> 0D) and ("Ending Date" < "Starting Date") then
                    Error(InvalidEndingDateErr);

                if (xRec."Starting Date" <= WorkDate()) and (WorkDate() <= xRec."Ending Date") then
                    if (Rec."Ending Date" < WorkDate()) then
                        Error(EndingDateErr);
            end;
        }
        field(5; "Margin  %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Margin %';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            MaxValue = 100;
        }
        field(6; "Margin incl. VAT"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Margin including VAT';
        }
        field(7; "Exclude Discounts"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Exclude Discounts';
        }
        field(8; "Process End Cust. Returns as"; Enum "BET FN Procs End Cust Rets as")
        {
            DataClassification = CustomerContent;
            Caption = 'Process End Customer Returns as';
        }
    }

    keys
    {
        key(Key1; "Vendor No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Vendor No.", "Starting Date", "Ending Date", "Margin  %")
        {
        }
    }

    trigger OnInsert()
    var
        BETFNVendorConsgtCondition: Record "BET FN Vendor Consgt Condition";
        Vendor: Record Vendor;
        NotConsignmentVendorErr: Label 'Vendor must be a consignment Vendor.';
        InsertErr: Label 'There must not be 2 records with the same Vendor No., Starting and Ending Date.';
        FutureValidityErr: Label 'New records must always have validity in the future.';
    begin
        Vendor.Get("Vendor No.");
        if (Vendor."BET FN Retail Consignment Type" = Vendor."BET FN Retail Consignment Type"::" ") then
            Error(NotConsignmentVendorErr);

        BETFNVendorConsgtCondition.Reset();
        BETFNVendorConsgtCondition.SetRange("Vendor No.", "Vendor No.");
        BETFNVendorConsgtCondition.SetRange("Starting Date", "Starting Date");
        BETFNVendorConsgtCondition.SetRange("Ending Date", "Ending Date");
        if not BETFNVendorConsgtCondition.IsEmpty() then
            Error(InsertErr);

        if ("Starting Date" <> 0D) and ("Starting Date" < WorkDate()) then
            Error(FutureValidityErr);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

}