/// <summary>
/// Table BET FN Vendor Consgt Condition (ID 5079318).
/// </summary>
table 5079318 "BET FN Vendor Consgt Condition"
{
    Caption = 'Vendor Consignment Condition';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Vendor Consgt Condition";
    DrillDownPageId = "BET FN Vendor Consgt Condition";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Vendor Consgt Condition" = r,
        tabledata "Vendor" = r;

    fields
    {
        field(1; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            NotBlank = true;
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            NotBlank = true;
        }
        field(3; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
            ToolTip = 'Specifies the value of the Starting Date field.';
            trigger OnValidate()
            var
                InvalidEndingDateErr: Label 'Starting Date must be before (or equal) Ending Date.';
            begin
                if ("Starting Date" <> 0D) and ("Ending Date" <> 0D) and ("Ending Date" < "Starting Date") then
                    Error(InvalidEndingDateErr);

                this.CheckStatus();
            end;
        }
        field(4; "Ending Date"; Date)
        {
            Caption = 'Ending Date';
            ToolTip = 'Specifies the value of the Ending Date field.';
            trigger OnValidate()
            var
                InvalidEndingDateErr: Label 'Ending Date must be after (or equal) Starting Date.';
            begin
                if ("Starting Date" <> 0D) and ("Ending Date" <> 0D) and ("Ending Date" < "Starting Date") then
                    Error(InvalidEndingDateErr);

                this.CheckStatus();
            end;
        }
        field(5; "Margin  %"; Decimal)
        {
            Caption = 'Margin %';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the value of the Margin % field.';
            trigger OnValidate()
            begin
                this.CheckStatus();

                if Rec."Margin  %" <> 0 then
                    Rec.TestField("Calc Method Fixed Price", Rec."Calc Method Fixed Price"::" ");
            end;
        }
        field(6; "Margin incl. VAT"; Boolean)
        {
            Caption = 'Margin including VAT';
            ToolTip = 'Specifies the value of the Margin including VAT field.';
            trigger OnValidate()
            begin
                this.CheckStatus();
            end;
        }
        field(7; "Exclude Discounts"; Boolean)
        {
            Caption = 'Exclude Discounts';
            ToolTip = 'Specifies the value of the Exclude Discounts field.';
            trigger OnValidate()
            begin
                this.CheckStatus();
            end;
        }
        field(8; "Process End Cust. Returns as"; Enum "BET FN Procs End Cust Rets as")
        {
            Caption = 'Process End Customer Returns as';
            ToolTip = 'Specifies the value of the Process End Customer Returns as field.';
            trigger OnValidate()
            begin
                this.CheckStatus();
            end;
        }
        field(9; "Calc Method Fixed Price"; Enum "BET FN Calc Method Fixed Price")
        {
            Caption = 'Calc Method Fixed Price';
            ToolTip = 'Specifies the value of the Calc Method Fixed Price field.';
            trigger OnValidate()
            begin
                this.CheckStatus();

                if Rec."Margin  %" <> 0 then
                    Rec.TestField("Calc Method Fixed Price", Rec."Calc Method Fixed Price"::" ");
            end;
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
        IsHandled: Boolean;
        FutureValidityErr: Label 'New records must always have validity in the future.';
        InsertErr: Label 'There must not be 2 records with the same Vendor No., Starting and Ending Date.';
        NotConsignmentVendorErr: Label 'Vendor %1 (%2) is not configured as a consignment vendor. Open the vendor card and set ''Retail Consignment Type'' to a consignment value before adding a ''Vendor Consignment Condition''.', Comment = '%1 = Vendor No.; %2 = Vendor Name';
    begin
        Vendor.Get(Rec."Vendor No.");

        IsHandled := false;
        this.OnBeforeCheckConsignmentVendorOnInsert(Rec, Vendor, IsHandled);

        if not IsHandled then
            if (Vendor."BET FN Retail Consignment Type" = Vendor."BET FN Retail Consignment Type"::" ") then
                Error(NotConsignmentVendorErr, Vendor."No.", Vendor.Name);

        BETFNVendorConsgtCondition.Reset();
        BETFNVendorConsgtCondition.SetRange("Vendor No.", Rec."Vendor No.");
        BETFNVendorConsgtCondition.SetRange("Starting Date", Rec."Starting Date");
        BETFNVendorConsgtCondition.SetRange("Ending Date", Rec."Ending Date");

        if not BETFNVendorConsgtCondition.IsEmpty() then
            Error(InsertErr);

        if (Rec."Starting Date" <> 0D) and (Rec."Starting Date" < WorkDate()) then
            Error(FutureValidityErr);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    local procedure ActiveCondition(): Boolean
    begin
        if (((xRec."Starting Date" = 0D) or (xRec."Starting Date" <= WorkDate())) and ((xRec."Ending Date" = 0D) or (xRec."Ending Date" >= WorkDate()))) then
            exit(true)
        else
            exit(false);
    end;

    local procedure PastCondition(): Boolean
    begin
        if (((xRec."Starting Date" = 0D) or (xRec."Starting Date" < WorkDate())) and ((xRec."Ending Date" <> 0D) and (xRec."Ending Date" < WorkDate()))) then
            exit(true)
        else
            exit(false);
    end;

    local procedure CheckStatus()
    var
        BETFNVendorConsgtCondition: Record "BET FN Vendor Consgt Condition";
        ActiveConditionErr: Label 'Field cannot be modified because condition is active.';
        EndingDateErr: Label 'The field ending date for currently valid records can be changed only to an ending date in the future or it can be cleared.';
        PastConditionErr: Label 'Field cannot be modified because condition is in the past.';
    begin
        if this.PastCondition() then
            Error(PastConditionErr);

        if (BETFNVendorConsgtCondition.Get(Rec."Vendor No.", Rec."Line No.")) then
            if this.ActiveCondition() then
                if CurrFieldNo <> FieldNo("Ending Date") then
                    Error(ActiveConditionErr)
                else
                    if ((Rec."Ending Date" <> 0D) and (Rec."Ending Date" < WorkDate())) then
                        Error(EndingDateErr);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckConsignmentVendorOnInsert(var BETFNVendorConsgtCondition: Record "BET FN Vendor Consgt Condition"; Vendor: Record Vendor; var IsHandled: Boolean)
    begin
    end;
}