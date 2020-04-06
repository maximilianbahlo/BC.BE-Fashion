page 5407615 "OLAP - Setup List"
{
    Caption = 'OLAP Setup List';
    CardPageID = "Webshop Activities";
    Editable = false;
    PageType = List;
    SourceTable = "OLAP - Setup";

    layout
    {
        area(content)
        {
            repeater(Control50001)
            {
                ShowCaption = false;
                field(Description; Description)
                {
                }
                field("OLEDB User"; "OLEDB User")
                {
                }
                field("OLEDB PW"; "OLEDB PW")
                {
                }
                field("Connection Timeout"; "Connection Timeout")
                {
                }
                field("Command Timeout"; "Command Timeout")
                {
                }
            }
        }
    }

    actions
    {
    }
}

