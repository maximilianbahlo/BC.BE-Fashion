/// <summary>
/// [package-scan]
/// Modules: 
/// </summary>
page 5232681 "BET FN Package Scan Archives"
{
    ApplicationArea = All;
    Caption = 'Finished Package Scans';
    PageType = List;
    SourceTable = "BET FN Package Scan Hdr Arch";
    UsageCategory = History;
    Editable = false;
    CardPageId = "BET FN Package Scan Archive";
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
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Created Time"; Rec."Created Time")
                {
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Created by user"; Rec."Created by user")
                {
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Archived at Date"; Rec."Archived at Date")
                {
                }
                field("Archived at Time"; Rec."Archived at Time")
                {
                }
                field("Archived by user"; Rec."Archived by user")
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
