/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
page 5407615 "BET FN OLAP Setup List"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'OLAP Setup List';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN OLAP Setup";

    layout
    {
        area(content)
        {
            repeater(Control50001)
            {
                ShowCaption = false;
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Caption = 'Description';
                }
                field("OLEDB User"; Rec."OLEDB User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OLEDB User.';
                    Caption = 'OLEDB User';
                }
                field("OLEDB PW"; Rec."OLEDB PW")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OLEDB PW.';
                    Caption = 'OLEDB PW';
                }
                field("Connection Timeout"; Rec."Connection Timeout")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Connection Timeout.';
                    Caption = 'Connection Timeout';
                }
                field("Command Timeout"; Rec."Command Timeout")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Command Timeout.';
                    Caption = 'Command Timeout';
                }
            }
        }
    }

    actions
    {
    }
}