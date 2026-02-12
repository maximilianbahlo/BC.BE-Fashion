/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407726 "BET FN EDI Ptnr INVRPT Doc Typ"
{
    Caption = 'EDI PARTNER INVRPT Doc. Type';
    DrillDownPageId = "BET FN EDI Ptnr INVRPT Doc Typ";
    LookupPageId = "BET FN EDI Ptnr INVRPT Doc Typ";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            NotBlank = true;
            TableRelation = "BET FN EDI Partner".Code;
            ToolTip = 'Specifies the EDI Partner Code.';
        }
        field(2; "INVRPT Document Type"; Text[3])
        {
            Caption = 'Report Document Type';
            NotBlank = true;
            ToolTip = 'Specifies the INVRPT Document Type.';
        }
        field(3; "Process Inventory"; Boolean)
        {
            Caption = 'Process Inventory';
            ToolTip = 'Specifies if Inventory is processed.';
        }
        field(4; "Process Transfer"; Boolean)
        {
            Caption = 'Process Transfer';
            ToolTip = 'Specifies if the transfer was processed.';
        }
        field(5; "Process Transit Transfer"; Boolean)
        {
            Caption = 'Process Transit Transfer';
            ToolTip = 'Specifies if Transit Transfer is processed.';
        }
        field(6; "Process Inventory Correction"; Boolean)
        {
            Caption = 'Process Inventory Correction';
            ToolTip = 'Specifies if Inventory Correction is processed.';
        }
        field(7; "Process Returned Quantity"; Boolean)
        {
            Caption = 'Process Returned Quantity';
            ToolTip = 'Specifies if Returned Quantity is processed.';
        }
        field(8; "Process Inventory Withdraw"; Boolean)
        {
            Caption = 'Process Inventory Withdraw';
            ToolTip = 'Specifies if Inventory Withdraw is processed.';
        }
    }

    keys
    {
        key(Key1; "EDI Partner Code", "INVRPT Document Type")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}