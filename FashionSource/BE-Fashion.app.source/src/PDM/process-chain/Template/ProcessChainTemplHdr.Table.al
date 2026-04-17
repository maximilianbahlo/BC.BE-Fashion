namespace BeTerna.PDM.ProcessChain.Template;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
table 5079437 "Process Chain Templ Hdr"
{
    Caption = 'Model Procedur Template Header';
    DrillDownPageId = "Process Chain Templ Hdr";
    LookupPageId = "Process Chain Templ Hdr";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "Process Chain Templ Ln" = rd;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the Code.';
            NotBlank = true;
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(4; "Process Chain Type"; Option)
        {
            Caption = 'Process Chain Type';
            InitValue = Shipment;
            OptionCaption = 'PDM,Shipment';
            OptionMembers = PDM,Shipment;
            ToolTip = 'Specifies the Process Chain Type.';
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
        ProcessChainTemplLn: Record "Process Chain Templ Ln";
        ProcessChainTmplMgt: Codeunit "Process Chain Tmpl Mgt";
    begin
        ProcessChainTmplMgt.CheckProcessChainTemplHdrIsUsedInProcessChain(Rec);

        ProcessChainTemplLn.Reset();
        ProcessChainTemplLn.SetRange(Code, Code);
        ProcessChainTemplLn.DeleteAll();
    end;
}

