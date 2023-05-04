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
        area(content)
        {
            repeater(Control5079215)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Brand; Rec.Brand)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                    Visible = false;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                }
                field("Reduction Method"; Rec."Reduction Method")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reduction Method.';
                }
                field("Use Rounded Prices Table"; Rec."Use Rounded Prices Table")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the prices will be rounded according to the defined rounded prices.';
                    Visible = false;
                }
                field("Expected Quantity"; Rec."Expected Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Quantity.';
                }
                field("Exp. Inventory Sales Value"; Rec."Exp. Inventory Sales Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the sales value for the expected inventory.';
                }
                field("Exp. New Inventory Sales Value"; Rec."Exp. New Inventory Sales Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the sales value for the expected new inventory .';
                }
                field("Exp. Reduction Amount"; Rec."Exp. Reduction Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the expected reduction amount.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Inventory Sales Value"; Rec."Inventory Sales Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the sales value of the inventory.';
                }
                field("New Inventory Sales Value"; Rec."New Inventory Sales Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the sales value of the new inventory.';
                }
                field("Reduction Amount"; Rec."Reduction Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reduction Amount.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("&Detail Lines")
            {
                ApplicationArea = All;
                Caption = 'Detail Lines';
                Tooltip = 'Detail Lines';
                Image = ViewDocumentLine;
                RunObject = Page "BET FN Posted Pr Mgt Dtl Lns";
                RunPageLink = "Document No." = FIELD("Document No."),
                              "Line No." = FIELD("Line No.");
                RunPageView = SORTING("Document No.", "Line No.", "Entry No.");
            }
            action(SalesPriceLists)
            {
                AccessByPermission = TableData "Sales Price Access" = R;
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

