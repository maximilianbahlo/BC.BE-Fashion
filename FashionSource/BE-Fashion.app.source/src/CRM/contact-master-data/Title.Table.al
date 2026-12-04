/// <summary>
/// [crm]
/// Shared setup table for academic and noble titles that can be assigned to contacts.
/// </summary>
namespace BeTerna.Fashion.CRM;

table 5079434 "Title"
{
    Caption = 'Title';
    DrillDownPageId = "Titles";
    LookupPageId = "Titles";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "Salutation Assigned" = r;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the code of the title.';
            DataClassification = EndUserIdentifiableInformation;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the description of the title.';
            DataClassification = EndUserIdentifiableInformation;
        }
        field(3; Type; Enum "Title Type")
        {
            Caption = 'Type';
            ToolTip = 'Specifies whether the title is an academic or a noble title.';
            DataClassification = EndUserIdentifiableInformation;
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }
}
