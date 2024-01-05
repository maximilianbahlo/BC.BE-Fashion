/// <summary>
/// [customer-block]
/// Modules: 
/// </summary>
table 5407716 "BET FN Customer Block Reason"
{
    // BEDAV FD 26.01.17  New Object

    Caption = 'Customer Block Reason';
    DrillDownPageId = "BET FN Customer Block Reasons";
    LookupPageId = "BET FN Customer Block Reasons";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(3; Disabled; Boolean)
        {
            Caption = 'Disabled';
        }
        field(4; Default; Boolean)
        {
            Caption = 'Default';
        }
        field(5; "Block Order"; Boolean)
        {
            Caption = 'Sales Order blocked';
        }
        field(6; "Block Allocation"; Boolean)
        {
            Caption = 'Allocation blocked';
        }
        field(7; "Block Shipment"; Boolean)
        {
            Caption = 'Warehouse Shipment blocked';
        }
        field(99; "Customer Block"; Enum "Customer Blocked")
        {
            Caption = 'Customer blocked';
        }
        field(100; "No. of Customers"; Integer)
        {

            CalcFormula = count(Customer where("BET FN Customer Block Rsn Code" = field(Code)));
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

