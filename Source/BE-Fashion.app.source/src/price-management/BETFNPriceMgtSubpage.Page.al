/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
page 5079253 "BET FN Price Mgt Subpage"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 13.06.13 Anpassung für Entwicklungs-DB vorgenommen
    // BEDAV FD 18.12.15 Abschriften auf Farbebene
    // BEDAV FD 31.01.17 Ticket #788 "Item No. 2"

    AutoSplitKey = true;
    Caption = 'Lines';
    DelayedInsert = true;
    MultipleNewLines = true;
    PageType = ListPart;
    SourceTable = "BET FN Price Mgt Line";
    SourceTableView = sorting("Item Category Code")
                      order(ascending);

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Perform Reduction"; Rec."Perform Reduction")
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Item_LT: Record Item;
                    begin
                        Item_LT.Reset();
                        if Rec."Item No." <> '' then
                            Item_LT.Get(Rec."Item No.");
                        if Page.RunModal(0, Item_LT) = Action::LookupOK then begin
                            Rec.Validate("Item No.", Item_LT."No.");
                            CurrPage.Update();
                        end;
                    end;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                }
                field(Brand; Rec.Brand)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = true;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ApplicationArea = All;
                }
                field("Reduction Method"; Rec."Reduction Method")
                {
                    ApplicationArea = All;
                }
                field(Value; Rec.Value)
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        ValueOnAfterValidate();
                    end;
                }
                field("Variant Prices Exist"; Rec."Variant Prices Exist")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Curr. Gross Sales Price (LCY)"; Rec."Curr. Gross Sales Price (LCY)")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Last Reduction Date"; Rec."Last Reduction Date")
                {
                    ApplicationArea = All;
                }
                field("Exp. Reduction Amount"; Rec."Exp. Reduction Amount")
                {
                    ApplicationArea = All;
                }
                field("Use Rounded Prices Table"; Rec."Use Rounded Prices Table")
                {
                    ApplicationArea = All;
                    Editable = false;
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
                    Visible = false;
                }
                field("Change Gross Sales Prices"; Rec."Change Gross Sales Prices")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field("Change Sales Price Table"; Rec."Change Sales Price Table")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field("Change Item Cards"; Rec."Change Item Cards")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field("Change Label Prices"; Rec."Change Label Prices")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field("Inventory Sales Value"; Rec."Inventory Sales Value")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("New Inventory Sales Value"; Rec."New Inventory Sales Value")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Reduction Amount"; Rec."Reduction Amount")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Customer Price Group"; Rec."Customer Price Group")
                {
                    ApplicationArea = All;
                    Enabled = false;
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Gross Sales Price Matrix")
            {
                ApplicationArea = All;
                Caption = 'Price Management Matrix';
                ToolTip = 'Price Management Matrix';
                Image = ShowMatrix;
                ShortcutKey = 'Alt+M';

                trigger OnAction()
                var
                    PriceMgtMatrix_LP: Page "BET FN Price Mgt Matrix";
                begin
                    Clear(PriceMgtMatrix_LP);
                    PriceMgtMatrix_LP.CallCalcFunction(Rec);
                    PriceMgtMatrix_LP.RunModal();
                    CurrPage.Update(false);
                end;
            }
            action("&Detail Lines")
            {
                ApplicationArea = All;
                Caption = 'Detail Lines';
                ToolTip = 'Detail Lines';
                Image = ViewDocumentLine;
                RunObject = page "BET FN Price Mgt Dtl Lns";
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

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        //BEDAV FD 18.12.15...
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        //...BEDAV FD 18.12.15
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        UseColour: Boolean;

    local procedure ValueOnAfterValidate()
    begin
        CurrPage.Update();
    end;
}

