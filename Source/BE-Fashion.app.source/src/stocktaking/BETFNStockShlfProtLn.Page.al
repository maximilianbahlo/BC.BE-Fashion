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

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Shelf/Bin No."; Rec."Shelf/Bin No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shelf/Bin No.';
                }
                field(Entries; Rec.Entries)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entries.';
                }
                field("Entries (incorrect)"; Rec."Entries (incorrect)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entries (incorrect).';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Quantity (incorrect)"; Rec."Quantity (incorrect)")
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

