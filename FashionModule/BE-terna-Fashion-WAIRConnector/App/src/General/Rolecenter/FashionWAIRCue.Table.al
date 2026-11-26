namespace BeTerna.Fashion.WAIRConnector;

table 5241090 "Fashion-WAIR Cue"
{
    Access = Public;
    DataClassification = CustomerContent;
    DataPerCompany = true;
    Caption = 'Fashion-WAIR Cue';
    Extensible = true;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            NotBlank = false;
            AllowInCustomizations = Never;
            Caption = 'Primary Key';
            ToolTip = 'Specifies the primary key for the record.';
        }
        field(2; "Stock Target Open"; Integer)
        {
            AllowInCustomizations = Never;
            Caption = 'Stock Target - Open';
            ToolTip = 'Specifies the number of open stock target documents received from WAIR.';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("WR Stock Target Header" where(Status = const("Pending")));
        }
        field(3; "Stock Target Failures"; Integer)
        {
            AllowInCustomizations = Never;
            Caption = 'Stock Target - Failures';
            ToolTip = 'Specifies the number of stock target documents received from WAIR that have errors.';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("WR Stock Target Header" where(Status = const(Checked),
                                                               "Has Error" = const(true)));
        }
        field(4; "Transfer Open"; Integer)
        {
            AllowInCustomizations = Never;
            Caption = 'Transfer - Open';
            ToolTip = 'Specifies the number of open transfer documents received from WAIR.';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("WR Transfer Header" where(Status = const("Pending")));
        }
        field(5; "Transfer Failures"; Integer)
        {
            AllowInCustomizations = Never;
            Caption = 'Transfer - Failures';
            ToolTip = 'Specifies the number of transfer documents received from WAIR that have errors.';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("WR Transfer Header" where(Status = const(Checked),
                                                           "Has Error" = const(true)));
        }
        field(6; "Repl. Status Updates Open"; Integer)
        {
            AllowInCustomizations = Never;
            Caption = 'Repl. Status Updates - Open';
            ToolTip = 'Specifies the number of open replenishment status update documents received from WAIR.';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("WR Repl. Status Update Hdr" where(Status = const("Pending")));
        }
        field(7; "Repl. Status Update Failures"; Integer)
        {
            AllowInCustomizations = Never;
            Caption = 'Repl. Status Updates - Failures';
            ToolTip = 'Specifies the number of open replenishment status update documents received from WAIR that have errors.';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("WR Repl. Status Update Hdr" where(Status = const(Checked),
                                                           "Has Error" = const(true)));
        }
    }

    keys
    {
        key(PK; "Primary Key")
        {
            Clustered = true;
        }
    }
}