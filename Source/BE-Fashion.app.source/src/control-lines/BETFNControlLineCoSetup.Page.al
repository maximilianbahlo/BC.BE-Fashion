/// <summary>
/// [control-lines]
/// Modules: 
/// </summary>
page 5232704 "BET FN Control Line Co Setup"
{
    // #347 BEDAV FL 01.12.16 - Objekt NEU
    // #807 BE.Terna FL 20.03.17 Feld 15

    ApplicationArea = All;
    Caption = 'Controll Line Company Setup';
    PageType = List;
    SourceTable = "BET FN Control Line Co Setup";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Company Name"; Rec."Company Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Company Name.';
                    Editable = false;
                }
                field("Show in EDI Control Center"; Rec."Show in EDI Control Center")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the control lines will be shown in the EDI Control Center.';
                }
                field("Show in IC Control Center"; Rec."Show in IC Control Center")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the control lines will be shown in the IC Control Center.';
                }
                field("Show in Job Que Contol Center"; Rec."Show in Job Que Contol Center")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the control lines will be shown in the Job Queue Control Center.';
                }
                field("Show in WWS Control Center"; Rec."Show in WWS Control Center")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the control lines will be shown in the WWS Control Center.';
                }
                field("Show in POS Control Center"; Rec."Show in POS Control Center")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the control lines will be shown in the POS Control Center.';
                }
                field("Show in FICO Control Center"; Rec."Show in FICO Control Center")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the control lines will be shown in the FICO Control Center.';
                }
                #region [pmde]
                field("Show in MDE Log.Control Center"; Rec."Show in MDE Log.Control Center")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the control lines will be shown in the MDE Logistics Control Center.';
                }
                #endregion [pmde]
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079200; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        Rec.InitTable();
    end;
}

