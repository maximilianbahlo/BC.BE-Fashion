/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407757 "BET FN EDI Error Codes  Arch"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'EDI Error Codes Assgined Archive';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN EDI Error Codes  Arch";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Source No."; Rec."Source No.")
                {
                    ToolTip = 'Specifies the Source No.';
                }
                field("Source Line No."; Rec."Source Line No.")
                {
                    ToolTip = 'Specifies the Source Line No.';
                }
                field("Error Code"; Rec."Error Code")
                {
                    ToolTip = 'Specifies the Error Code.';
                }
                field("Error Description"; Rec."Error Description")
                {
                    ToolTip = 'Specifies the Error Description.';
                }
                field("Version No."; Rec."Version No.")
                {
                    ToolTip = 'Specifies the Version No.';
                }
            }
        }
    }

    actions
    {
    }
}