page 5079253 "Price Management Subform"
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
    SourceTable = "Price Management Line";
    SourceTableView = SORTING("Item Category Code")
                      ORDER(Ascending);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Perform Reduction"; "Perform Reduction")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Item No."; "Item No.")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Item No. 2"; "Item No. 2")
                {
                }
                field(Description; Description)
                {
                    Editable = false;
                }
                field("Colour Code"; "Colour Code")
                {
                }
                field("Colour Description"; "Colour Description")
                {
                }
                field(Brand; Brand)
                {
                    Editable = false;
                }
                field("Item Category Code"; "Item Category Code")
                {
                    Editable = false;
                    Visible = true;
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                }
                field("Reduction Method"; "Reduction Method")
                {
                }
                field(Value; Value)
                {

                    trigger OnValidate()
                    begin
                        ValueOnAfterValidate();
                    end;
                }
                field("Variant Prices Exist"; "Variant Prices Exist")
                {
                    Editable = false;
                }
                field("Curr. Gross Sales Price (LCY)"; "Curr. Gross Sales Price (LCY)")
                {
                    Editable = false;
                }
                field("Last Reduction Date"; "Last Reduction Date")
                {
                }
                field("Exp. Reduction Amount"; "Exp. Reduction Amount")
                {
                }
                field("Use Rounded Prices Table"; "Use Rounded Prices Table")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Expected Quantity"; "Expected Quantity")
                {
                }
                field("Exp. Inventory Sales Value"; "Exp. Inventory Sales Value")
                {
                }
                field("Exp. New Inventory Sales Value"; "Exp. New Inventory Sales Value")
                {
                    Visible = false;
                }
                field("Change Gross Sales Prices"; "Change Gross Sales Prices")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Change Sales Price Table"; "Change Sales Price Table")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Change Item Cards"; "Change Item Cards")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Change Label Prices"; "Change Label Prices")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Inventory Sales Value"; "Inventory Sales Value")
                {
                    Visible = false;
                }
                field(Quantity; Quantity)
                {
                    Visible = false;
                }
                field("New Inventory Sales Value"; "New Inventory Sales Value")
                {
                    Visible = false;
                }
                field("Reduction Amount"; "Reduction Amount")
                {
                    Visible = false;
                }
                field("Customer Price Group"; "Customer Price Group")
                {
                    Enabled = false;
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Gross Sales Price Matrix")
            {
                Caption = 'Price Management Matrix';
                ShortCutKey = 'Alt+F7';

                trigger OnAction()
                var
                    PriceMgtMatrix_LP: Page "Price Management Matrix";
                begin
                    Clear(PriceMgtMatrix_LP);
                    PriceMgtMatrix_LP.CallCalcFunction(Rec);
                    PriceMgtMatrix_LP.RunModal();
                    CurrPage.Update(false);
                end;
            }
            action("&Detail Lines")
            {
                Caption = '&Detail Lines';
                RunObject = Page "Price Management Detail Lines";
                RunPageLink = "Document No." = FIELD("Document No."),
                              "Line No." = FIELD("Line No.");
                RunPageView = SORTING("Document No.", "Line No.", "Entry No.");
            }
        }
    }

    trigger OnOpenPage()
    begin
        //BEDAV FD 18.12.15...
        FashionSetup_GT.Get();
        UseColour_G := FashionSetup_GT."Default Reduction Level" = FashionSetup_GT."Default Reduction Level"::"Item Colour";
        //...BEDAV FD 18.12.15
    end;

    var
        FashionSetup_GT: Record "Fashion Setup";
        UseColour_G: Boolean;

    local procedure ReductionMethodOnAfterValidate()
    begin
        if Value <> 0 then
            CurrPage.Update();
    end;

    local procedure ValueOnAfterValidate()
    begin
        CurrPage.Update();
    end;

    [Scope('OnPrem')]
    procedure CallReductionLineLocations()
    var
        PriceMgtLocation_LT: Record "Price Management Location";
    begin
        PriceMgtLocation_LT.Reset();
        PriceMgtLocation_LT.SetRange("Document No.", "Document No.");
        PriceMgtLocation_LT.SetRange("Item No.", "Item No.");
        if "Colour Code" <> '' then
            PriceMgtLocation_LT.SetRange("Colour Code", "Colour Code");
        Page.RunModal(Page::"Price Management Locations", PriceMgtLocation_LT);
    end;

    [Scope('OnPrem')]
    procedure MeldeZeile(var Zeile_P: Record "Price Management Line")
    begin
        Zeile_P := Rec;
    end;
}

