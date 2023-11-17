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

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Shelf/Bin No."; Rec."Shelf/Bin No.")
                {
                    ToolTip = 'Specifies the Shelf/Bin No.';
                }
                field(Entries; Rec.Entries)
                {
                    ToolTip = 'Specifies the Entries.';
                }
                field("Entries (incorrect)"; Rec."Entries (incorrect)")
                {
                    ToolTip = 'Specifies the Entries (incorrect).';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                }
                field("Quantity (incorrect)"; Rec."Quantity (incorrect)")
                {
                    ToolTip = 'Specifies the Quantity (incorrect).';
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

