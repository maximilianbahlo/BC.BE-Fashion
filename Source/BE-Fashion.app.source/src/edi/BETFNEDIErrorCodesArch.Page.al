/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407757 "BET FN EDI Error Codes  Arch"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'EDI Error Codes Assgined Archive';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN EDI Error Codes  Arch";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Source No."; "Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field("Source Line No."; "Source Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Line No.';
                }
                field("Error Code"; "Error Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Code.';
                }
                field("Error Description"; "Error Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Description.';
                }
                field("Version No."; "Version No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Version No.';
                }
            }
        }
    }

    actions
    {
    }
}

