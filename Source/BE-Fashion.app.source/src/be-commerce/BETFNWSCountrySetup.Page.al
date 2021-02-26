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
                field("Destination Type Description"; Rec."Destination Type Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Destination Type Description.';
                    Editable = false;
                }
                field("Destination Code 1"; Rec."Destination Code 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Destination Code 1.';
                }
                field("Customer Posting Group"; Rec."Customer Posting Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Posting Group.';
                }
                field("Gen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the General Business Posting Group.';
                }
                field("Customer Price Group"; Rec."Customer Price Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Price Group.';
                }
                field("VAT Bus. Posting Group"; Rec."VAT Bus. Posting Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT Business Posting Group.';
                }
                field("Freight Charge Type"; Rec."Freight Charge Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Freight Charge Type.';
                }
                field("Freight Charge No."; Rec."Freight Charge No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Freight Charge No.';
                }
                field("Voucher Type"; Rec."Voucher Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Voucher Type.';
                }
                field("Voucher No."; Rec."Voucher No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Voucher No.';
                }
                field("Discount Type"; Rec."Discount Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Type.';
                }
                field("Discount No."; Rec."Discount No.")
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

