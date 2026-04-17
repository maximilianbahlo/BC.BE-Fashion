/// <summary>
/// [control-lines]
/// Modules: 
/// </summary>
table 5232608 "BET FN Control Line Co Setup"
{
    Caption = 'Control Line Company Setup';
    DataPerCompany = false;
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Control Line Co Setup";
    DrillDownPageId = "BET FN Control Line Co Setup";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Control Line Co Setup" = ri,
                      tabledata "Company" = r;

    fields
    {
        field(1; "Company Name"; Text[50])
        {
            ToolTip = 'Specifies the Company Name.';
            NotBlank = true;
        }
        field(10; "Show in EDI Control Center"; Boolean)
        {
            Caption = 'Show in EDI Control Center';
            InitValue = true;
            ToolTip = 'Specifies if the control lines will be shown in the EDI Control Center.';
        }
        field(11; "Show in IC Control Center"; Boolean)
        {
            Caption = 'Show in IC Control Center';
            InitValue = true;
            ToolTip = 'Specifies if the control lines will be shown in the IC Control Center.';
        }
        field(12; "Show in Job Que Contol Center"; Boolean)
        {
            Caption = 'Show in Job Que Contol Center';
            InitValue = true;
            ToolTip = 'Specifies if the control lines will be shown in the Job Queue Control Center.';
        }
        field(13; "Show in WWS Control Center"; Boolean)
        {
            Caption = 'Show in WWS Control Center';
            InitValue = true;
            ToolTip = 'Specifies if the control lines will be shown in the WWS Control Center.';
        }
        field(14; "Show in POS Control Center"; Boolean)
        {
            Caption = 'Show in POS Control Center';
            InitValue = true;
            ToolTip = 'Specifies if the control lines will be shown in the POS Control Center.';
        }
        field(15; "Show in FICO Control Center"; Boolean)
        {
            Caption = 'Show in FICO Control Center';
            InitValue = true;
            ToolTip = 'Specifies if the control lines will be shown in the FICO Control Center.';
        }
        #region [pmde]
        field(16; "Show in MDE Log.Control Center"; Boolean)
        {
            Caption = 'Show in MDE Log.Control Center';
            ToolTip = 'Specifies if the control lines will be shown in the MDE Logistics Control Center.';
        }
        #endregion [pmde]
    }

    keys
    {
        key(Key1; "Company Name")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    procedure InitTable()
    var
        ControlLineCompanySetup_LT: Record "BET FN Control Line Co Setup";
        Company_LT: Record Company;
    begin
        Company_LT.Reset();
        if Company_LT.FindSet(false) then
            repeat
                if not ControlLineCompanySetup_LT.Get(Company_LT.Name) then begin
                    ControlLineCompanySetup_LT.Reset();
                    ControlLineCompanySetup_LT.Init();
                    ControlLineCompanySetup_LT."Company Name" := Company_LT.Name;
                    ControlLineCompanySetup_LT.Insert();
                end;
            until Company_LT.Next() = 0;
    end;
}

