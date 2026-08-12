/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
page 5407615 "BET FN OLAP Setup List"
{
    AccessByPermission = tabledata "BET FN OLAP Setup" = R;
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'OLAP Setup List';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN OLAP Setup";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control50001)
            {
                ShowCaption = false;
                field(Description; Rec.Description)
                {
                    Caption = 'Description';
                }
                field("OLEDB User"; Rec."OLEDB User")
                {
                    Caption = 'OLEDB User';
                }
                field("OLEDB PW"; Rec."OLEDB PW")
                {
                    Caption = 'OLEDB PW';
                }
                field("Connection Timeout"; Rec."Connection Timeout")
                {
                    Caption = 'Connection Timeout';
                }
                field("Command Timeout"; Rec."Command Timeout")
                {
                    Caption = 'Command Timeout';
                }
            }
        }
    }

    actions
    {
    }
}