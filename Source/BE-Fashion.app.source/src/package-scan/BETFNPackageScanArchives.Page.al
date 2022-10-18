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
        area(content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                    ApplicationArea = All;
                }
                field("Document Type"; Rec."Document Type")
                {
                    ToolTip = 'Specifies the Document Type.';
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the value of the Location Code field.';
                    ApplicationArea = All;
                }
                field("Created Date"; Rec."Created Date")
                {
                    ToolTip = 'Specifies the Created Date.';
                    ApplicationArea = All;
                }
                field("Created Time"; Rec."Created Time")
                {
                    ToolTip = 'Specifies the Created Time.';
                    ApplicationArea = All;
                }
                field("Created by user"; Rec."Created by user")
                {
                    ToolTip = 'Specifies the Created by user.';
                    ApplicationArea = All;
                }
                field("Archived at Date"; Rec."Archived at Date")
                {
                    ToolTip = 'Specifies the Archived at Date.';
                    ApplicationArea = All;
                }
                field("Archived at Time"; Rec."Archived at Time")
                {
                    ToolTip = 'Specifies the Archived at Time.';
                    ApplicationArea = All;
                }
                field("Archived by user"; Rec."Archived by user")
                {
                    ToolTip = 'Specifies the Archived by user.';
                    ApplicationArea = All;
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNWMSMgtFunctions: Codeunit "BET FN WMS Mgt Functions";
    begin
        Rec.SetFilter("Location Code", BETFNWMSMgtFunctions.GetLocationFilterFromWhseEmployee_FN(UserId()));
    end;
}
