namespace BeTerna.Fashion.WAIRConnector;

table 5241091 "WAIR Discount Reason"
{
    DataClassification = CustomerContent;
    DataPerCompany = true;
    Caption = 'WAIR Discount Reason';
    Access = Public;
    Extensible = true;
    LookupPageId = "WAIR Discount Reasons";
    DrillDownPageId = "WAIR Discount Reasons";

    fields
    {
        field(1; "Code"; Code[20])
        {
            NotBlank = true;
            Caption = 'Code';
            ToolTip = 'Specifies the code of the discount reason.';
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the description of the discount reason.';
        }
        field(3; "Default Discount Reason"; Boolean)
        {
            Caption = 'Default Discount Reason';
            ToolTip = 'Specifies if the discount reason is a default discount reason for WAIR in the case of deviations between realized and original price.';
        }
    }

    keys
    {
        key(PK; Code)
        {
            Clustered = true;
        }
    }
}