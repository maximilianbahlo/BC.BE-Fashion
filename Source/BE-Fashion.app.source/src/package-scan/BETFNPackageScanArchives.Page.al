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

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ToolTip = 'Specifies the Document Type.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the value of the Location Code field.';
                }
                field("Created Date"; Rec."Created Date")
                {
                    ToolTip = 'Specifies the Created Date.';
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Created Time"; Rec."Created Time")
                {
                    ToolTip = 'Specifies the Created Time.';
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Created by user"; Rec."Created by user")
                {
                    ToolTip = 'Specifies the Created by user.';
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Archived at Date"; Rec."Archived at Date")
                {
                    ToolTip = 'Specifies the Archived at Date.';
                }
                field("Archived at Time"; Rec."Archived at Time")
                {
                    ToolTip = 'Specifies the Archived at Time.';
                }
                field("Archived by user"; Rec."Archived by user")
                {
                    ToolTip = 'Specifies the Archived by user.';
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
