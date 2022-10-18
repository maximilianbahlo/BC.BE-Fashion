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

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.';
                    ApplicationArea = All;
                }
                field("Document Type"; Rec."Document Type")
                {
                    ToolTip = 'Specifies the value of the Document Type field.';
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the value of the Location Code field.';
                    ApplicationArea = All;
                }
                field("Created Date"; Rec."Created Date")
                {
                    ToolTip = 'Specifies the value of the Created Date field.';
                    ApplicationArea = All;
                }
                field("Created Time"; Rec."Created Time")
                {
                    ToolTip = 'Specifies the value of the Created Time field.';
                    ApplicationArea = All;
                }
                field("Created by user"; Rec."Created by user")
                {
                    ToolTip = 'Specifies the value of the Created by user field.';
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
