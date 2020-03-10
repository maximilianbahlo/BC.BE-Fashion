page 5079323 "Printjob Entries"
{
    // beterna USC 12.07.17 InsertAllowed = No (#944)

    Caption = 'Printjob Entries';
    DataCaptionFields = "Document No.", "Item No.";
    InsertAllowed = false;
    PageType = List;
    SourceTable = "Printjob Entry";

    layout
    {
        area(content)
        {
            repeater(Control5079229)
            {
                ShowCaption = false;
                field("Entry No."; "Entry No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Item No."; "Item No.")
                {
                    Editable = false;
                }
                field("Posting Date"; "Posting Date")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Entry Type"; "Entry Type")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Source No."; "Source No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Source Document No."; "Source Document No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Location Code"; "Location Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field(Quantity; Quantity)
                {
                }
                field(Size; Size)
                {
                    Editable = false;
                }
                field("Size Run"; "Size Run")
                {
                    Editable = false;
                }
                field(Colour; Colour)
                {
                    Editable = false;
                }
                field("Ident Numbers Type"; "Ident Numbers Type")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Lot No."; "Lot No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Serial No."; "Serial No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("EAN-Code"; "EAN-Code")
                {
                    Editable = false;
                }
                field("Barcode Picture"; "Barcode Picture")
                {
                    Editable = false;
                }
                field(Material; Material)
                {
                    Editable = false;
                    Visible = false;
                }
                field(Season; Season)
                {
                    Editable = false;
                    Visible = false;
                }
                field(Printed; Printed)
                {
                    Editable = false;
                }
                field("Label Type"; "Label Type")
                {
                    Editable = false;
                    Visible = true;
                }
                field(Supplier; Supplier)
                {
                    Editable = false;
                    Visible = false;
                }
                field("Label Price"; "Label Price")
                {
                }
                field("Item Category Code"; "Item Category Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Source Document Line No."; "Source Document Line No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Document No."; "Document No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Currency Code"; "Currency Code")
                {
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            part(Control5079202; "Printjob Entry Prices")
            {
                SubPageLink = "Document No." = FIELD("Document No."),
                              "Entry No." = FIELD("Entry No.");
            }
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
    }
}

