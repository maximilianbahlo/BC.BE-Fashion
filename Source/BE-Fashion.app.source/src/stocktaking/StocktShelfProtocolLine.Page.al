/// <summary>
/// [stocktaking]
/// Modules: 
/// </summary>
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shelf/Bin No.';
                }
                field(Entries; Entries)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entries.';
                }
                field("Entries (incorrect)"; "Entries (incorrect)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entries (incorrect).';
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Quantity (incorrect)"; "Quantity (incorrect)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity (incorrect).';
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

