/// <summary>
/// [adv-text]
/// Modules: 
/// </summary>
table 5232601 "BET FN Advanced Text Mgt Ln"
{

    Caption = 'Text Management Line';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Advanced Text Mgt. No."; BigInteger)
        {
            Caption = 'Advanced Text Management No.';
            TableRelation = "BET FN Advanced Text Mgt Hdr";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; Text; Text[250])
        {
            Caption = 'Text';
            ToolTip = 'Specifies the Text.';
        }
        field(4; "Change Date"; Date)
        {
                        ObsoleteState = Pending;
            ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
            ObsoleteTag = '27.4';
            Caption = 'Change Date';
        }
        field(5; "Change Time"; Time)
        {
                        ObsoleteState = Pending;
            ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
            ObsoleteTag = '27.4';
            Caption = 'Change Time';
        }
        field(6; "Change User"; Code[50])
        {
                        ObsoleteState = Pending;
            ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
            ObsoleteTag = '27.4';
            Caption = 'Change User';
        }
    }

    keys
    {
        key(Key1; "Advanced Text Mgt. No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";

    trigger OnInsert()
    begin
#pragma warning disable AL0432
        "Change Date" := Today();
        "Change Time" := Time();
        "Change User" := BETFNHelpersGeneral.ReturnUserId();
#pragma warning restore AL0432
    end;

    trigger OnModify()
    begin
#pragma warning disable AL0432
        "Change Date" := Today();
        "Change Time" := Time();
        "Change User" := BETFNHelpersGeneral.ReturnUserId();
#pragma warning restore AL0432
    end;
}

