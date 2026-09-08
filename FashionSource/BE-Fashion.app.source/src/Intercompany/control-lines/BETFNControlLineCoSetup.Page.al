/// <summary>
/// [control-lines]
/// Modules: 
/// </summary>
page 5232704 "BET FN Control Line Co Setup"
{
    AccessByPermission = tabledata "BET FN Control Line" = r;
    ApplicationArea = All;
    Caption = 'Controll Line Company Setup';
    PageType = List;
    SourceTable = "BET FN Control Line Co Setup";
    UsageCategory = Administration;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Company Name"; Rec."Company Name")
                {
                    Editable = false;
                }
                field("Show in EDI Control Center"; Rec."Show in EDI Control Center")
                {
                }
                field("Show in IC Control Center"; Rec."Show in IC Control Center")
                {
                }
                field("Show in Job Que Contol Center"; Rec."Show in Job Que Contol Center")
                {
                }
                field("Show in WWS Control Center"; Rec."Show in WWS Control Center")
                {
                }
                field("Show in POS Control Center"; Rec."Show in POS Control Center")
                {
                }
                field("Show in FICO Control Center"; Rec."Show in FICO Control Center")
                {
                }
                #region [pmde]
                field("Show in MDE Log.Control Center"; Rec."Show in MDE Log.Control Center")
                {
                }
                #endregion [pmde]
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079201; Notes)
            {
            }
            systempart(Control5079200; Links)
            {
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

