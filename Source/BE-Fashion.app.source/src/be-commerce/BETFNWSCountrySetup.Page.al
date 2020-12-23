/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407596 "BET FN WS Country Setup"
{
    // [be-commerce]

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Webshop Country Setup';
    DataCaptionFields = "Source Type Description", "Source Code 1";
    PageType = List;
    SourceTable = "BET FN WS Properties Assigned";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Destination Type Description"; "Destination Type Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Destination Type Description.';
                    Editable = false;
                }
                field("Destination Code 1"; "Destination Code 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Destination Code 1.';
                }
                field("Customer Posting Group"; "Customer Posting Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Posting Group.';
                }
                field("Gen. Bus. Posting Group"; "Gen. Bus. Posting Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the General Business Posting Group.';
                }
                field("Customer Price Group"; "Customer Price Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Price Group.';
                }
                field("VAT Bus. Posting Group"; "VAT Bus. Posting Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT Business Posting Group.';
                }
                field("Freight Charge Type"; "Freight Charge Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Freight Charge Type.';
                }
                field("Freight Charge No."; "Freight Charge No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Freight Charge No.';
                }
                field("Voucher Type"; "Voucher Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Voucher Type.';
                }
                field("Voucher No."; "Voucher No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Voucher No.';
                }
                field("Discount Type"; "Discount Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Type.';
                }
                field("Discount No."; "Discount No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount No.';
                }
            }
        }
    }

    actions
    {
    }
}

