/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407769 "BET FN EDI Export List"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'EDI Export List';
    CardPageId = "BET FN EDI Export";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN EDI Export Header";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    ToolTip = 'Specifies the EDI Partner Code.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ToolTip = 'Specifies the Document Type.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("OUT INVRPT Document Type"; Rec."OUT INVRPT Document Type")
                {
                    ToolTip = 'Specifies the OUT INVRPT Document Type.';
                }
                field("Inventory Location Code"; Rec."Inventory Location Code")
                {
                    ToolTip = 'Specifies the Inventory Location Code.';
                }
                field("OUT INVRPT Document No."; Rec."OUT INVRPT Document No.")
                {
                    ToolTip = 'Specifies the OUT INVRPT Document No.';
                }
                field("Transfer from Location Code"; Rec."Transfer from Location Code")
                {
                    ToolTip = 'Specifies the Transfer from Location Code.';
                }
                field("Transfer To Location Code"; Rec."Transfer To Location Code")
                {
                    ToolTip = 'Specifies the Transfer To Location Code.';
                }
                field("OUT INVRPT Type"; Rec."OUT INVRPT Type")
                {
                    ToolTip = 'Specifies the OUT INVRPT Type.';
                }
                field("Posting Date From"; Rec."Posting Date From")
                {
                    ToolTip = 'Specifies the Posting Date From.';
                }
                field("Posting Date To"; Rec."Posting Date To")
                {
                    ToolTip = 'Specifies the Posting Date To.';
                }
                field("EDI Export Entry Created"; Rec."EDI Export Entry Created")
                {
                    ToolTip = 'Specifies if EDI Export Entry was created.';
                }
            }
        }
    }

    actions
    {
    }
}