pageextension 5079250 "Item Variants Ext" extends "Item Variants"
{
    layout
    {
        addafter(Code)
        {
            field("Size Run"; "Size Run")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field(Size; Size)
            {
                ApplicationArea = All;
                Editable = false;
            }
            field(Sequence; Sequence)
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("Sequence Size"; "Sequence Size")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field(Colour; Colour)
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("Statistic Colour Code"; "Statistic Colour Code")
            {
                ApplicationArea = All;
            }
            field("Blocked for Purchase"; "Blocked for Purchase")
            {
                ApplicationArea = All;
            }
            field(Inventory; Inventory)
            {
                ApplicationArea = All;
            }
            field("Net Weight"; "Net Weight")
            {
                ApplicationArea = All;
            }
            field("Gross Weight"; "Gross Weight")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        addafter("V&ariant")
        {
            action("Add Sequences")
            {
                Caption = 'Add sequences';
                Image = Add;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = report "Add Sequence to Item Variant";
            }

        }
    }
    views
    {
        addfirst
        {
            view("Item variants sequence")
            {
                Caption = 'Sort by sequence';
                OrderBy = ascending(Sequence);
            }
        }
    }
}