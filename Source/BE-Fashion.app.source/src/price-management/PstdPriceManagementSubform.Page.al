page 5232623 "Pstd. Price Management Subform"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 Anpassung für Entwicklungs-DB vorgenommen
    // BEDAV FD 31.01.17 Ticket #788 "Item No. 2"

    AutoSplitKey = true;
    Caption = 'Lines';
    DelayedInsert = true;
    Editable = false;
    MultipleNewLines = true;
    PageType = ListPart;
    SourceTable = "Posted Price Management Line";

    layout
    {
        area(content)
        {
            repeater(Control5079215)
            {
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                }
                field("Item No. 2"; "Item No. 2")
                {
                }
                field(Description; Description)
                {
                }
                field(Brand; Brand)
                {
                }
                field("Item Category Code"; "Item Category Code")
                {
                    Visible = false;
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                }
                field("Reduction Method"; "Reduction Method")
                {
                }
                field("Use Rounded Prices Table"; "Use Rounded Prices Table")
                {
                    Visible = false;
                }
                field("Expected Quantity"; "Expected Quantity")
                {
                }
                field("Exp. Inventory Sales Value"; "Exp. Inventory Sales Value")
                {
                }
                field("Exp. New Inventory Sales Value"; "Exp. New Inventory Sales Value")
                {
                }
                field("Exp. Reduction Amount"; "Exp. Reduction Amount")
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Inventory Sales Value"; "Inventory Sales Value")
                {
                }
                field("New Inventory Sales Value"; "New Inventory Sales Value")
                {
                }
                field("Reduction Amount"; "Reduction Amount")
                {
                }
            }
        }
    }

    actions
    {
    }
}

