page 5079286 "Stockt. Shelf Protocol Line"
{
    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "Stockt. Shelf Protocol Line";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Shelf/Bin No."; "Shelf/Bin No.")
                {
                }
                field(Entries; Entries)
                {
                }
                field("Entries (incorrect)"; "Entries (incorrect)")
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Quantity (incorrect)"; "Quantity (incorrect)")
                {
                }
            }
        }
    }

    actions
    {
    }

    [Scope('OnPrem')]
    procedure AreaPrint()
    begin
    end;

    [Scope('OnPrem')]
    procedure AreaListPrint()
    begin
    end;
}

