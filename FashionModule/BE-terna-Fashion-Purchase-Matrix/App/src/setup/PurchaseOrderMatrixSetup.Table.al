namespace BeTerna.Fashion.Purchase.OrderMatrix.Setup;

using BeTerna.Fashion.Purchase.OrderMatrix.Implementation;

table 5618865 "Purchase Order Matrix Setup"
{
    Access = Public;
    Extensible = true;
    DataClassification = CustomerContent;
    AllowInCustomizations = AsReadOnly;
    DataPerCompany = true;
    Caption = 'Purchase Order Matrix Setup';

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            Editable = false;
            NotBlank = false;
        }

        field(10; "Purch. Order Matrix Reset Type"; Enum "Purch Matrix Reset Type")
        {
            Caption = 'Purchase Order Matrix Reset Type';
            ToolTip = 'Specifies the type of reset for the purchase order matrix.';
        }

        field(11; "Store Distributions"; Boolean)
        {
            Caption = 'Store Distributions';
            ToolTip = 'Specifies whether to store distributions directly when distributions are created.';
        }
        field(12; "Matrix Recording by Sliding"; Boolean)
        {
            Caption = 'Matrix Recording by Sliding (< >)';
            ToolTip = 'Specifies whether the user can record matrix by sliding through colours.';
            InitValue = true;
        }

    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    trigger OnRename()
    var
        PurchaseOrderMatrixMgt: Codeunit "Purchase Order Matrix Mgt";
    begin
        PurchaseOrderMatrixMgt.ShowRenameError(Rec.TableCaption());
    end;
}