/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
page 5407614 "BET FN OLAP Setup Card"
{

    Caption = 'OLAP Setup Card';
    PageType = Card;
    SourceTable = "BET FN OLAP Setup";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control50008)
                {
                    ShowCaption = false;
                    field(Description; Description)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description.';
                    }
                    field("OLEDB User"; "OLEDB User")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the OLEDB User.';
                    }
                    field("OLEDB PW"; "OLEDB PW")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the OLEDB PW.';
                    }
                    field("Connection Timeout"; "Connection Timeout")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Connection Timeout.';
                    }
                    field("Command Timeout"; "Command Timeout")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Command Timeout.';
                    }
                }
            }
        }
    }

    actions
    {
    }
}

