page 5407596 "Webshop Country Setup"
{
    // BE.Commerce

    Caption = 'Webshop Country Setup';
    DataCaptionFields = "Source Type Description", "Source Code 1";
    PageType = List;
    SourceTable = "Webshop Properties Assigned";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Destination Type Description"; "Destination Type Description")
                {
                    Editable = false;
                }
                field("Destination Code 1"; "Destination Code 1")
                {
                }
                field("Customer Posting Group"; "Customer Posting Group")
                {
                }
                field("Gen. Bus. Posting Group"; "Gen. Bus. Posting Group")
                {
                }
                field("Customer Price Group"; "Customer Price Group")
                {
                }
                field("VAT Bus. Posting Group"; "VAT Bus. Posting Group")
                {
                }
                field("Freight Charge Type"; "Freight Charge Type")
                {
                }
                field("Freight Charge No."; "Freight Charge No.")
                {
                }
                field("Voucher Type"; "Voucher Type")
                {
                }
                field("Voucher No."; "Voucher No.")
                {
                }
                field("Discount Type"; "Discount Type")
                {
                }
                field("Discount No."; "Discount No.")
                {
                }
            }
        }
    }

    actions
    {
    }
}

