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
                    ToolTip = 'Specifies if Perform Reduction.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item No.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item No. 2.';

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
                    ToolTip = 'Specifies the Description.';
                    Editable = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Colour Code.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Colour Description.';
                }
                field(Brand; Rec.Brand)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Brand.';
                    Editable = false;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item Category Code.';
                    Editable = false;
                    Visible = true;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Vendor Item No.';
                }
                field("Reduction Method"; Rec."Reduction Method")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Reduction Method.';
                }
                field(Value; Rec.Value)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Value.';

                    trigger OnValidate()
                    begin
                        ValueOnAfterValidate();
                    end;
                }
                field("Variant Prices Exist"; Rec."Variant Prices Exist")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Variant Prices Exist.';
                    Editable = false;
                }
                field("Curr. Gross Sales Price (LCY)"; Rec."Curr. Gross Sales Price (LCY)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current Gross Sales Price (LCY).';
                    Editable = false;
                }
                field("Last Reduction Date"; Rec."Last Reduction Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Last Reduction Date.';
                }
                field("Exp. Reduction Amount"; Rec."Exp. Reduction Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the expected reduction amount.';
                }
                field("Use Rounded Prices Table"; Rec."Use Rounded Prices Table")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the prices will be rounded according to the defined rounded prices.';
                    Editable = false;
                    Visible = false;
                }
                field("Expected Quantity"; Rec."Expected Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Expected Quantity.';
                }
                field("Exp. Inventory Sales Value"; Rec."Exp. Inventory Sales Value")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the sales value for the expected inventory.';
                }
                field("Exp. New Inventory Sales Value"; Rec."Exp. New Inventory Sales Value")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the sales value for the expected new inventory .';
                    Visible = false;
                }
                field("Change Gross Sales Prices"; Rec."Change Gross Sales Prices")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the Gross Sales Prices will be changed.';
                    Editable = false;
                    Visible = false;
                }
                field("Change Sales Price Table"; Rec."Change Sales Price Table")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the sales price in the sales price table will be changed.';
                    Editable = false;
                    Visible = false;
                }
                field("Change Item Cards"; Rec."Change Item Cards")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the sales price on the item will be changed.';
                    Editable = false;
                    Visible = false;
                }
                field("Change Label Prices"; Rec."Change Label Prices")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the label prices will be changed.';
                    Editable = false;
                    Visible = false;
                }
                field("Inventory Sales Value"; Rec."Inventory Sales Value")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the sales value of the inventory.';
                    Visible = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Quantity.';
                    Visible = false;
                }
                field("New Inventory Sales Value"; Rec."New Inventory Sales Value")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the sales value of the new inventory.';
                    Visible = false;
                }
                field("Reduction Amount"; Rec."Reduction Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Reduction Amount.';
                    Visible = false;
                }
                field("Customer Price Group"; Rec."Customer Price Group")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Customer Price Group.';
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
        UseColour := BETFNFashionSetup."Default Reduction Level" = BETFNFashionSetup."Default Reduction Level"::"Item Colour";
        //...BEDAV FD 18.12.15
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        UseColour: Boolean;

    local procedure ReductionMethodOnAfterValidate()
    begin
        if Rec.Value <> 0 then
            CurrPage.Update();
    end;

    local procedure ValueOnAfterValidate()
    begin
        CurrPage.Update();
    end;

    [Obsolete('Procedure is not used. It will be removed in the future.', '21.4')]
    procedure CallReductionLineLocations()
    var
#pragma warning disable AL0432
        PriceMgtLocation_LT: Record "BET FN Price Mgt Location";
#pragma warning restore AL0432
    begin
        PriceMgtLocation_LT.Reset();
        PriceMgtLocation_LT.SetRange("Document No.", Rec."Document No.");
        PriceMgtLocation_LT.SetRange("Item No.", Rec."Item No.");
        if Rec."Colour Code" <> '' then
            PriceMgtLocation_LT.SetRange("Colour Code", Rec."Colour Code");
        Page.RunModal(Page::"BET FN Price Mgt Locs", PriceMgtLocation_LT);
    end;

}

