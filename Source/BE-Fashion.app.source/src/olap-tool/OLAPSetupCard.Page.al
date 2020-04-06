page 5407614 "OLAP - Setup Card"
{
    Caption = 'OLAP Einrichtung Karte';
    PageType = Card;
    SourceTable = "OLAP - Setup";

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
    }

    actions
    {
    }
}

