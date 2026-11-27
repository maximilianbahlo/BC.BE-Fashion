namespace BeTerna.Fashion.Commission.Ledger;

using Microsoft.Foundation.Enums;
using Microsoft.Sales.Document;
using System.Security.AccessControl;
using BeTerna.Fashion.Commission.Setup;

/// <summary>
/// [commission]
/// Modules: 
/// </summary>
table 5595071 PostedDocCommissionLine
{
    Caption = 'Posted Document Commission Line';
    DrillDownPageId = PostedDocCommissionLines;
    LookupPageId = PostedDocCommissionLines;
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    DataPerCompany = true;

    fields
    {
        field(1; Type; Enum GeneralCommissionType)
        {
            Caption = 'Type';
        }
#pragma warning disable PC0020
        field(2; "Source Document Type"; Enum "Sales Document Type")
        {
            Caption = 'Document Type';
            NotBlank = true;
            ToolTip = 'Specifies the Source Document Type.';
        }
#pragma warning restore PC0020
        field(3; "Source Document No."; Code[20])
        {
            Caption = 'Document No.';
            NotBlank = true;
            ToolTip = 'Specifies the Source Document No.';
        }
        field(4; "Source Document Line No."; Integer)
        {
            Caption = 'Source Document Line No.';
            NotBlank = true;
            ToolTip = 'Specifies the Source Document Line No.';
        }
        field(5; "Agent No."; Code[20])
        {
            Caption = 'Agent No.';
            NotBlank = true;
            TableRelation = "BET FN Agent";
            ToolTip = 'Specifies the Agent No.';
        }
        field(7; "Agent Name"; Text[50])
        {

            CalcFormula = lookup("BET FN Agent".Description where(Code = field("Agent No.")));
            Caption = 'Agent Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Agent Name.';
        }
        field(10; "Main Agent"; Boolean)
        {
            Caption = 'Main Agent';
            Editable = false;
            ToolTip = 'Specifies the Main Agent.';
        }
        field(11; "Posted Document No."; Code[20])
        {
            Caption = 'Posted Document No.';
            ToolTip = 'Specifies the Posted Document No.';
        }
        field(12; "Posted Document Line No."; Integer)
        {
            Caption = 'Posted Document Line No.';
            ToolTip = 'Specifies the Posted Document Line No.';
        }
#pragma warning disable AS0086
        field(14; "Commission Code"; Code[20])
        {
            Caption = 'Commission Code';
            TableRelation = "Commission";
            ToolTip = 'Specifies the Commission Code.';
        }
#pragma warning disable AS0086
        field(15; "Commission Rate"; Decimal)
        {
            Caption = 'Commission %';
            ToolTip = 'Specifies the Commission.';
            AutoFormatType = 0;
        }
        field(16; "Manual Commission"; Boolean)
        {
            Caption = 'Manual Commission';
            ToolTip = 'Specifies the Manual Commission.';
        }
        field(17; "Original Commission Rate"; Decimal)
        {
            Caption = 'Original Commission %';
            ToolTip = 'Specifies the Original Commission.';
            AutoFormatType = 0;
        }
#pragma warning disable AS0086
        field(18; "Original Commission Code"; Code[20])
        {
            Caption = 'Original Commission Code';
            TableRelation = "Commission";
            ToolTip = 'Specifies the Original Commission Code.';
        }
#pragma warning restore AS0086
        field(20; "Commission From Posted Invoice"; Boolean)
        {
            Caption = 'Commission From Posted Invoice';
        }
        field(21; "Commission Code 20"; Code[20])
        {
            Caption = 'Commission Code';
            TableRelation = "Commission";
            ToolTip = 'Specifies the Commission Code.';
        }
        field(22; "Original Commission Code 20"; Code[20])
        {
            Caption = 'Original Commission Code';
            TableRelation = "Commission";
            ToolTip = 'Specifies the Original Commission Code.';
        }
        field(100; "Changed by"; Code[50])
        {
            Caption = 'Changed by';
            TableRelation = User."User Name";
            ToolTip = 'Specifies the Changed by.';
        }
        field(101; "Changing Date"; DateTime)
        {
            Caption = 'Changing Date';
            Editable = false;
            ToolTip = 'Specifies the Changing Date.';
        }
    }

    keys
    {
        key(Key1; Type, "Posted Document No.", "Posted Document Line No.", "Agent No.")
        {
            Clustered = true;
        }
        key(Key2; "Posted Document No.", "Posted Document Line No.", "Agent No.", Type)
        {
        }
    }

    fieldgroups
    {
    }
}

