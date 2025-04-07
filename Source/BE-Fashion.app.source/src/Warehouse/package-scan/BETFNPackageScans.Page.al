/// <summary>
/// [package-scan]
/// Modules: 
/// </summary>
page 5232682 "BET FN Package Scans"
{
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
                field("Created Date"; Rec."Created Date")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Created Time"; Rec."Created Time")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Created by user"; Rec."Created by user")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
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
