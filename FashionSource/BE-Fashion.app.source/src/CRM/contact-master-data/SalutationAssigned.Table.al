/// <summary>
/// [crm]
/// Assigns salutations to a title, keeping "Title" and the standard Salutation table independent.
/// </summary>
namespace BeTerna.Fashion.CRM;

using Microsoft.CRM.Setup;

table 5079435 "Salutation Assigned"
{
    Caption = 'Salutation Assigned';
    DataCaptionFields = "Noble Title", "Academic Title", "Salutation Code";
    DrillDownPageId = "Salutation Assigned";
    LookupPageId = "Salutation Assigned";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Noble Title"; Code[10])
        {
            Caption = 'Noble Title';
            DataClassification = EndUserIdentifiableInformation;
            TableRelation = "Title".Code where(Type = const("Noble Title"));
            ToolTip = 'Specifies the noble title of the contact.';
        }
        field(2; "Academic Title"; Code[10])
        {
            Caption = 'Academic Title';
            DataClassification = EndUserIdentifiableInformation;
            TableRelation = "Title".Code where(Type = const("Academic Title"));
            ToolTip = 'Specifies the academic title of the contact.';
        }
        field(3; "Salutation Code"; Code[10])
        {
            Caption = 'Salutation Code';
            NotBlank = true;
            DataClassification = EndUserIdentifiableInformation;
            TableRelation = Salutation.Code;
            ToolTip = 'Specifies the salutation code.';
        }
        field(4; Gender; Enum "Gender")
        {
            Caption = 'Gender';
            ToolTip = 'Specifies the gender for which the salutation is used.';
            DataClassification = EndUserIdentifiableInformation;
        }
        field(5; "Salutation Description"; Text[100])
        {
            CalcFormula = lookup(Salutation.Description where(Code = field("Salutation Code")));
            Caption = 'Salutation Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the description of the assigned salutation.';
        }
    }

    keys
    {
        key(PK; "Noble Title", "Academic Title", Gender)
        {
            Clustered = true;
        }
        key(SalutationCode; "Salutation Code")
        {
        }
    }

    trigger OnInsert()
    begin
        TestField("Salutation Code");
    end;

    trigger OnRename()
    begin
        TestField("Salutation Code");
    end;
}
