/// <summary>
/// [package-scan]
/// Modules: 
/// </summary>
page 5232682 "BET FN Package Scans"
{
    AccessByPermission = tabledata "BET FN Package Scan Header" = R;
    ApplicationArea = All;
    Caption = 'Package Scans';
    PageType = List;
    SourceTable = "BET FN Package Scan Header";
    UsageCategory = Tasks;
    Editable = false;
    CardPageId = "BET FN Package Scan";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                }
                field("Document Type"; Rec."Document Type")
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNWMSMgtFunctions: Codeunit "BET FN WMS Mgt Functions";
    begin
        Rec.SetFilter("Location Code", BETFNWMSMgtFunctions.GetLocationFilterFromWhseEmployee_FN(CopyStr(UserId(), 1, 50)));
    end;
}
