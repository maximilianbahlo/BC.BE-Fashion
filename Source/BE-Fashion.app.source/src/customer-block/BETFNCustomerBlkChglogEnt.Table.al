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

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            NotBlank = false;
        }
        field(2; "Source Type"; Integer)
        {
            Caption = 'Source Type';
        }
        field(3; "Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
        }
        field(4; "Source No."; Code[20])
        {
            Caption = 'Source No.';
        }
        field(6; "Old Value"; Code[10])
        {
            Caption = 'Old Value';
            TableRelation = "BET FN Customer Block Reason";
        }
        field(7; "New Value"; Code[10])
        {
            Caption = 'New Value';
            TableRelation = "BET FN Customer Block Reason";
        }
        field(8; "Changed By User"; Code[50])
        {
            Caption = 'Changed By User';
        }
        field(9; "Changed At Datetime"; DateTime)
        {
            Caption = 'Changed At Datetime';
        }
        field(10; "Customer No."; Code[20])
        {
            Caption = 'Sell-To Customer No.';
            TableRelation = Customer;
        }
        field(11; "Bill-To Customer No."; Code[20])
        {
            Caption = 'Bill-To Customer No.';
            TableRelation = Customer;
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
            CustomerBlockChangelogEntry_LT.LockTable();
            if CustomerBlockChangelogEntry_LT.FindLast() then
                "Entry No." := CustomerBlockChangelogEntry_LT."Entry No." + 1
            else
                "Entry No." := 1;
        end;
    end;
}

