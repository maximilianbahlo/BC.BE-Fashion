/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
page 5232623 "BET FN Posted Price Mgt Subp"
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
    SourceTable = "BET FN Posted Price Mgt Ln";

    layout
    {
        area(Content)
        {
            repeater(Control5079215)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field(Brand; Rec.Brand)
                {
                    ApplicationArea = All;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ApplicationArea = All;
                }
                field("Reduction Method"; Rec."Reduction Method")
                {
                    ApplicationArea = All;
                }
                field("Use Rounded Prices Table"; Rec."Use Rounded Prices Table")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Expected Quantity"; Rec."Expected Quantity")
                {
                    ApplicationArea = All;
                }
                field("Exp. Inventory Sales Value"; Rec."Exp. Inventory Sales Value")
                {
                    ApplicationArea = All;
                }
                field("Exp. New Inventory Sales Value"; Rec."Exp. New Inventory Sales Value")
                {
                    ApplicationArea = All;
                }
                field("Exp. Reduction Amount"; Rec."Exp. Reduction Amount")
                {
                    ApplicationArea = All;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                }
                field("Inventory Sales Value"; Rec."Inventory Sales Value")
                {
                    ApplicationArea = All;
                }
                field("New Inventory Sales Value"; Rec."New Inventory Sales Value")
                {
                    ApplicationArea = All;
                }
                field("Reduction Amount"; Rec."Reduction Amount")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("&Detail Lines")
            {
                ApplicationArea = All;
                Caption = 'Detail Lines';
                ToolTip = 'Detail Lines';
                Image = ViewDocumentLine;
                RunObject = page "BET FN Posted Pr Mgt Dtl Lns";
                RunPageLink = "Document No." = field("Document No."),
                              "Line No." = field("Line No.");
                RunPageView = sorting("Document No.", "Line No.", "Entry No.");
            }
            action(SalesPriceLists)
            {
                AccessByPermission = tabledata "Sales Price Access" = R;
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Prices';
                Image = Price;
                ToolTip = 'Show existing sales prices.';

                trigger OnAction()
                var
                    Item: Record Item;
                    AmountType: Enum "Price Amount Type";
                    PriceType: Enum "Price Type";
                begin
                    if Item.Get(Rec."Item No.") then
                        Item.ShowPriceListLines(PriceType::Sale, AmountType::Price);
                end;
            }
        }
    }
}

