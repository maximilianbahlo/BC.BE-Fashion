/// <summary>
/// [customer-block]
/// Modules: 
/// </summary>
table 5407716 "BET FN Customer Block Reason"
{
    // BEDAV FD 26.01.17  New Object

    Caption = 'Customer Block Reason';
    DrillDownPageID = "BET FN Customer Block Reasons";
    LookupPageID = "BET FN Customer Block Reasons";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; Disabled; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Disabled';
        }
        field(4; Default; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Default';
        }
        field(5; "Block Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Block Order';
        }
        field(6; "Block Allocation"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Block Allocation';
        }
        field(7; "Block Shipment"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Block Shipment';
        }
        field(99; "Customer Block"; Enum "Customer Blocked")
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Blocked';
        }
        field(100; "No. of Customers"; Integer)
        {

            CalcFormula = Count(Customer WHERE("BET FN Customer Block Rsn Code" = FIELD(Code)));
            Caption = 'No. of Customers';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        Cust_LT: Record Customer;
        DeleteNotAllowedErr: Label 'Delete not possible, %1 customers found with this code.', Comment = '%1';
    begin
        Cust_LT.Reset();
        Cust_LT.SetCurrentKey("BET FN Customer Block Rsn Code");
        Cust_LT.SetRange("BET FN Customer Block Rsn Code", Code);
        if not Cust_LT.IsEmpty() then
            Error(DeleteNotAllowedErr, Cust_LT.Count());
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

