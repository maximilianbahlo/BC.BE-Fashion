table 5138722 "Customer Block Changelog Entry"
{
    Caption = 'Customer Block Changelog Entry';
    DrillDownPageID = "Cust. Block Changelog Entries";
    LookupPageID = "Cust. Block Changelog Entries";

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
        field(3; "Source Subtype"; Option)
        {
            Caption = 'Source Subtype';
            OptionCaption = '0,1,2,3,4,5,6,7,8,9,10';
            OptionMembers = "0","1","2","3","4","5","6","7","8","9","10";
        }
        field(4; "Source No."; Code[20])
        {
            Caption = 'Source No.';
        }
        field(6; "Old Value"; Code[10])
        {
            Caption = 'Old Value';
            TableRelation = "Customer Block Reason";
        }
        field(7; "New Value"; Code[10])
        {
            Caption = 'New Value';
            TableRelation = "Customer Block Reason";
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
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        CustomerBlockChangelogEntry_LT: Record "Customer Block Changelog Entry";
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

