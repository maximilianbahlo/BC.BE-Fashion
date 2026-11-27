/// <summary>
/// [agent]
/// Modules: 
/// </summary>
table 5079239 "BET FN Agent"
{
    // [commission]

    Caption = 'Agent';
    DrillDownPageId = "BET FN Agent List";
    LookupPageId = "BET FN Agent List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the Code.';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; "Commission %"; Decimal)
        {
            BlankZero = true;
            Caption = 'Commission %';
            ObsoleteReason = 'Moved to "BETFN Commission %" in the BE-terna Fashion Commission extension of "BET FN Agent" (will be removed in 31.0)';
            ObsoleteState = Pending;
            ObsoleteTag = '29.0';
            ToolTip = 'Specifies the value of the Commission % field';
            trigger OnValidate()
            begin
                "Commission Code" := '';
            end;
        }
        field(4; "Commission Code"; Code[20])
        {
            Caption = 'Commission Code';
#pragma warning disable AL0432
            TableRelation = "BET FN Commission";
#pragma warning restore AL0432
            ObsoleteReason = 'Moved to "BETFN Commission Code" in the BE-terna Fashion Commission extension of "BET FN Agent" (will be removed in 31.0)';
            ObsoleteState = Pending;
            ObsoleteTag = '29.0';
            ToolTip = 'Specifies the Commission Code.';
            trigger OnValidate()
            begin
                "Commission %" := 0;
            end;
        }
        field(7; "Accounting Type"; Option)
        {
            BlankZero = true;
            Caption = 'Accounting Type';
            OptionCaption = ',Purchase Invoice,Sales Credit Memo';
            OptionMembers = ,"Purchase Invoice","Sales Credit Memo";
            ToolTip = 'Specifies the value of the Accounting Type field';
            trigger OnValidate()
            begin
                "Assigned No." := '';
            end;
        }
        field(8; "Assigned No."; Code[20])
        {
            Caption = 'Assigned No.';
            TableRelation = if ("Accounting Type" = const("Purchase Invoice")) Vendor
            else
            if ("Accounting Type" = const("Sales Credit Memo")) Customer;
            ToolTip = 'Specifies the value of the Assigned No. field';
        }
        field(9; "No. of Sub Agents"; Integer)
        {

            CalcFormula = count("BET FN Agents Assigned" where("Main Agent No." = field(Code)));
            Caption = 'No. of Sub Agents';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the No. of Sub Agents.';
        }
        field(10; "G/L Account Commission"; Code[20])
        {
            Caption = 'G/L Account Commission';
            TableRelation = "G/L Account";
            ToolTip = 'Specifies the value of the G/L Account Commission field';
        }
        field(11; "Personal Accounting"; Boolean)
        {
            Caption = 'Personal Accounting';
            ToolTip = 'Specifies if the agent is accounted for via payroll accounting.';
        }
        field(12; "Regard Cash Discount"; Boolean)
        {
            Caption = 'Regard Cash Discount';
        }
        field(13; "No Commission"; Boolean)
        {
            Caption = 'No Commission';
            ToolTip = 'Specifies if "no commission" is active.';
        }
        field(14; "Only Paid Documents"; Boolean)
        {
            Caption = 'Only Paid Documents';
            ToolTip = 'Specifies if "Only Paid Documents" is active.';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
        key(Key2; "Assigned No.")
        {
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
}

