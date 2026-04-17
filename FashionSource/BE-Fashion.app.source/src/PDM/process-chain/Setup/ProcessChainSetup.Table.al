namespace BeTerna.PDM.ProcessChain.Setup;
using Microsoft.Foundation.NoSeries;
table 5138723 "Process Chain Setup"
{
    Caption = 'Process Chain Setup';
    DataClassification = CustomerContent;
    Access = Internal;
    Extensible = false;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Key"; Code[10])
        {
            Caption = 'Key';
            ToolTip = 'Key';
            NotBlank = true;
        }
        field(10; "Process Chain Document Nos"; Code[20])
        {
            Caption = 'Process Chain Document Nos';
            ToolTip = 'Process Chain Document Nos';
            TableRelation = "No. Series";
        }
        field(20; "Show PO Proc. Chain on Item"; Boolean)
        {
            Caption = 'Show Purchase Order Process Chains on Item';
            ToolTip = 'Specifies whether process chains from purchase orders should also be displayed on the item card. When enabled, the Item No. field is populated on process chain headers to enable filtering by item.';
        }
        field(30; "Auto Apply Template"; Boolean)
        {
            Caption = 'Automatically Apply Template on Assignment';
            ToolTip = 'Specifies whether template lines should be automatically applied when a template is assigned to a process chain header. When enabled, the template lines are immediately created without requiring the Get Templates action.';
        }
    }
    keys
    {
        key(PK; "Key")
        {
            Clustered = true;
        }
    }

}
