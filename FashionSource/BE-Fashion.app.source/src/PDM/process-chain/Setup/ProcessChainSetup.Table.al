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
        }
        field(10; "Process Chain Document Nos"; Code[20])
        {
            Caption = 'Process Chain Document Nos';
            ToolTip = 'Process Chain Document Nos';
            TableRelation = "No. Series";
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
