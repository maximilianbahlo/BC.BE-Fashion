/// <summary>
/// [gratification]
/// Modules: 
/// </summary>
table 5079246 "BET FN Gratification"
{

    Caption = 'Gratification';
    DataCaptionFields = Type, "No.";
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Gratification";
    DrillDownPageId = "BET FN Gratification";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = 'Vendor,Customer,Contact';
            OptionMembers = Vendor,Customer,Contact;
        }
        field(2; "No."; Code[20])
        {
            Caption = 'No.';
            TableRelation = if (Type = const(Customer)) Customer."No."
            else
            if (Type = const(Vendor)) Vendor."No."
            else
            if (Type = const(Contact)) Contact."No.";
            ToolTip = 'Specifies the No.';
        }
        field(4; "Code"; Code[10])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the Code.';
        }
        field(5; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(6; "Sales from (LCY)"; Decimal)
        {
            Caption = 'Sales from (LCY)';
            ToolTip = 'Specifies the Sales (LCY) Starting Value.';
            trigger OnValidate()
            begin
                if ("Sales from (LCY)" <> 0) and ("Sales to (LCY)" <> 0) and ("Sales from (LCY)" > "Sales to (LCY)") then
                    Error(SalesFromMustBeLessThanSalesToErr)
            end;
        }
        field(7; "Sales to (LCY)"; Decimal)
        {
            Caption = 'Sales to (LCY)';
            ToolTip = 'Specifies the Sales (LCY) Ending Value.';
            trigger OnValidate()
            begin
                if ("Sales from (LCY)" <> 0) and ("Sales to (LCY)" <> 0) and ("Sales from (LCY)" > "Sales to (LCY)") then
                    Error(SalesFromMustBeLessThanSalesToErr)
            end;
        }
        field(8; "Gratification %"; Decimal)
        {
            Caption = 'Gratification %';
            ToolTip = 'Specifies the Gratification %.';
        }
        field(9; "From Date"; Date)
        {
            Caption = 'From Date';
            ToolTip = 'Specifies the Starting Date.';
            trigger OnValidate()
            begin
                if ("From Date" <> 0D) and ("To Date" <> 0D) and ("From Date" > "To Date") then
                    Error(FromDateMustBeLessThanToDateErr);
            end;
        }
        field(10; "To Date"; Date)
        {
            Caption = 'To Date';
            ToolTip = 'Specifies the Ending Date.';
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
            MaintainSiftIndex = false;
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

