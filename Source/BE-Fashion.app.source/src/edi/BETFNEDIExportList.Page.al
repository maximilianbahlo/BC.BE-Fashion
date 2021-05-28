#if ONPREM
/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407769 "BET FN EDI Export List"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'EDI Export List';
    CardPageID = "BET FN EDI Export";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN EDI Export Header";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Type.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("OUT INVRPT Document Type"; Rec."OUT INVRPT Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT INVRPT Document Type.';
                }
                field("Inventory Location Code"; Rec."Inventory Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Location Code.';
                }
                field("OUT INVRPT Document No."; Rec."OUT INVRPT Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT INVRPT Document No.';
                }
                field("Transfer from Location Code"; Rec."Transfer from Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer from Location Code.';
                }
                field("Transfer To Location Code"; Rec."Transfer To Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer To Location Code.';
                }
                field("OUT INVRPT Type"; Rec."OUT INVRPT Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT INVRPT Type.';
                }
                field("Posting Date From"; Rec."Posting Date From")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date From.';
                }
                field("Posting Date To"; Rec."Posting Date To")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date To.';
                }
                field("EDI Export Entry Created"; Rec."EDI Export Entry Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if EDI Export Entry was created.';
                }
            }
        }
    }

    actions
    {
    }
}
#endif