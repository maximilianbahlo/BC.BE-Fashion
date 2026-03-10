/// <summary>
/// [customer-block]
/// Modules: 
/// </summary>
table 5138722 "BET FN Customer Blk Chglog Ent"
{
    Caption = 'Customer Block Changelog Entry';
    DrillDownPageId = "BET FN Cust Blk Chglog Entrs";
    LookupPageId = "BET FN Cust Blk Chglog Entrs";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Customer Blk Chglog Ent" = r;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            NotBlank = false;
            ToolTip = 'Specifies the Entry No.';
        }
        field(2; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            ToolTip = 'Specifies the Source Type.';
        }
        field(3; "Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
            ToolTip = 'Specifies the Source Subtype.';
        }
        field(4; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            ToolTip = 'Specifies the Source No.';
        }
        field(6; "Old Value"; Code[10])
        {
            Caption = 'Old Value';
            TableRelation = "BET FN Customer Block Reason";
            ToolTip = 'Specifies the Old Value.';
        }
        field(7; "New Value"; Code[10])
        {
            Caption = 'New Value';
            TableRelation = "BET FN Customer Block Reason";
            ToolTip = 'Specifies the New Value.';
        }
        field(8; "Changed By User"; Code[50])
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
            ObsoleteTag = '27.4';
            Caption = 'Changed By User';
            ToolTip = 'Specifies the changing user.';
        }
        field(9; "Changed At Datetime"; DateTime)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
            ObsoleteTag = '27.4';
            Caption = 'Changed At Datetime';
            ToolTip = 'Specifies the changing timestamp.';
        }
        field(10; "Customer No."; Code[20])
        {
            Caption = 'Sell-To Customer No.';
            TableRelation = Customer;
            ToolTip = 'Specifies the Customer No.';
        }
        field(11; "Bill-To Customer No."; Code[20])
        {
            Caption = 'Bill-To Customer No.';
            TableRelation = Customer;
            ToolTip = 'Specifies the Bill-To Customer No.';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Customer No.")
        {
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        CustomerBlockChangelogEntry_LT: Record "BET FN Customer Blk Chglog Ent";
    begin
        if "Entry No." = 0 then begin
            CustomerBlockChangelogEntry_LT.Reset();
            CustomerBlockChangelogEntry_LT.ReadIsolation := CustomerBlockChangelogEntry_LT.ReadIsolation::UpdLock;

            if CustomerBlockChangelogEntry_LT.FindLast() then
                "Entry No." := CustomerBlockChangelogEntry_LT."Entry No." + 1
            else
                "Entry No." := 1;
        end;
    end;
}

