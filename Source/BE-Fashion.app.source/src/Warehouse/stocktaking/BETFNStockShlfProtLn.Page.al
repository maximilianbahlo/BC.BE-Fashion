/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
page 5079286 "BET FN Stock Shlf Prot Ln"
{
    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "BET FN Stock Shlf Prot Ln";
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Shelf/Bin No."; Rec."Shelf/Bin No.")
                {
                }
                field(Entries; Rec.Entries)
                {
                }
                field("Entries (incorrect)"; Rec."Entries (incorrect)")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Quantity (incorrect)"; Rec."Quantity (incorrect)")
                {
                }
            }
        }
    }

    actions
    {
    }

    procedure AreaPrint()
    begin
    end;

    procedure AreaListPrint()
    begin
    end;
}

