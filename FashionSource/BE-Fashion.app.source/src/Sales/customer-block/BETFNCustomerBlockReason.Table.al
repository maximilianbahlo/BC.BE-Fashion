/// <summary>
/// [customer-block]
/// Modules: 
/// </summary>
table 5407716 "BET FN Customer Block Reason"
{

    Caption = 'Customer Block Reason';
    DrillDownPageId = "BET FN Customer Block Reasons";
    LookupPageId = "BET FN Customer Block Reasons";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "Customer" = r;

    fields
    {
        field(1; "Code"; Code[10])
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
        field(3; Disabled; Boolean)
        {
            Caption = 'Disabled';
            ToolTip = 'Specifies if the customer block reason is disabled.';
        }
        field(4; Default; Boolean)
        {
            Caption = 'Default';
            ToolTip = 'Specifies if this is the default Customer Block Reason.';
        }
        field(5; "Block Order"; Boolean)
        {
            Caption = 'Block Order';
            ToolTip = 'Specifies if the creation of an order is blocked.';
        }
        field(6; "Block Allocation"; Boolean)
        {
            Caption = 'Block Allocation';
            ToolTip = 'Specifies if the creation of an allocation is blocked.';
        }
        field(7; "Block Shipment"; Boolean)
        {
            Caption = 'Block Shipment';
            ToolTip = 'Specifies if the posting of a Shipment is blocked.';
        }
        field(99; "Customer Block"; Enum "Customer Blocked")
        {
            Caption = 'Customer Blocked';
            ToolTip = 'Specifies if the customer is blocked.';

            trigger OnValidate()
            var
                CustomerBlockReasonMgt: Codeunit "BET FN Customer Block Rsn Mgt";
            begin
                CustomerBlockReasonMgt.SetCustomerBlockForCustomers(Rec, xRec);
            end;
        }
        field(100; "No. of Customers"; Integer)
        {

            CalcFormula = count(Customer where("BET FN Customer Block Rsn Code" = field(Code)));
            Caption = 'No. of Customers';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Customers.';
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

