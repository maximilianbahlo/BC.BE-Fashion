/// <summary>
/// [store-manager]
/// Modules: 
/// </summary>
page 5232693 "BET FN Mobile Item Info"
{
    PageType = Card;
    UsageCategory = None;
    Caption = 'Item Information';
    SourceTable = "BET FN Mobile Item Info";
    SourceTableTemporary = true;
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;


    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General Information';

                field("EAN Code"; Rec."EAN Code")
                {
                    ApplicationArea = All;
                    Caption = 'EAN Code';
                    ToolTip = 'Specifies the value of the EAN Code field.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Caption = 'Item No.';
                    ToolTip = 'Specifies the value of the Item No. field.';
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    Caption = 'Item No. 2';
                    Importance = Additional;
                    ToolTip = 'Specifies the value of the Item No. 2 field.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Caption = 'Description';
                    ToolTip = 'Specifies the value of the Description field.';
                }
                field("Item Description 2"; Rec."Item Description 2")
                {
                    ApplicationArea = All;
                    Caption = 'Description 2';
                    Importance = Additional;
                    ToolTip = 'Specifies the value of the Description 2 field.';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                    Caption = 'Unit Price';
                    Importance = Promoted;
                    Style = StandardAccent;
                    Tooltip = 'Specifies the Unit Price.';
                }
                field("Inventory on Store"; Rec."Inventory on Store")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity of the Inventory on your Store.';
                    DecimalPlaces = 0 : 5;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Caption = 'Location';
                    Importance = Additional;
                    ToolTip = 'Specifies the value of the Location field.';
                }
                field("Color Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Caption = 'Colour';
                    ToolTip = 'Specifies the value of the Colour field.';
                }
                field("Size Run Description"; Rec."Size Run Description")
                {
                    ApplicationArea = All;
                    Caption = 'Size Run';
                    ToolTip = 'Specifies the value of the Size Run field.';
                }
                field("Size Code"; Rec."Size Code")
                {
                    ApplicationArea = All;
                    Caption = 'Size';
                    ToolTip = 'Specifies the value of the Size field.';
                }
                field("Main Material"; Rec."Material Description")
                {
                    ApplicationArea = All;
                    Caption = 'Main Material';
                    ToolTip = 'Specifies the value of the Main Material field.';
                }
                field("Brand"; Rec."Brand Description")
                {
                    ApplicationArea = All;
                    Caption = 'Brand';
                    ToolTip = 'Specifies the value of the Brand field.';
                }
                field("Season"; Rec."Season Description")
                {
                    ApplicationArea = All;
                    Caption = 'Season';
                    Importance = Additional;
                    ToolTip = 'Specifies the value of the Season field.';
                }
            }
            group(ItemHierarchy)
            {
                Caption = 'Item Hierarchy';
                field("Division"; Rec."Division Description")
                {
                    ApplicationArea = All;
                    Caption = 'Division';
                    ToolTip = 'Specifies the value of the Division field.';
                }
                field("Main Waregroup"; Rec."Main Waregroup Description")
                {
                    ApplicationArea = All;
                    Caption = 'Main Waregroup';
                    ToolTip = 'Specifies the value of the Main Waregroup field.';
                }
                field("Item Category"; Rec."Item Category Description")
                {
                    ApplicationArea = All;
                    Caption = 'Item Category';
                    ToolTip = 'Specifies the value of the Item Category field.';
                }
            }
            group(Dimensions)
            {
                Caption = 'Dimensions';

                field("Fashion Dimension 1"; Rec."FDim1 Description")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimension 1';
                    Tooltip = 'Specifies the Fashion Dimension 1.';
                    Visible = FDim1Visible;
                }
                field("Fashion Dimension 2"; Rec."FDim2 Description")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimension 2';
                    Tooltip = 'Specifies the Fashion Dimension 2.';
                    Visible = FDim2Visible;
                }
                field("Fashion Dimension 3"; Rec."FDim3 Description")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimension 3';
                    Tooltip = 'Specifies the Fashion Dimension 3.';
                    Visible = FDim3Visible;
                }
                field("Fashion Dimension 4"; Rec."FDim4 Description")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimension 4';
                    Tooltip = 'Specifies the Fashion Dimension 4.';
                    Visible = FDim4Visible;
                }
                field("Fashion Dimension 5"; Rec."FDim5 Description")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimension 5';
                    Tooltip = 'Specifies the Fashion Dimension 5.';
                    Visible = FDim5Visible;
                }
                field("Fashion Dimension 6"; Rec."FDim6 Description")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimension 6';
                    Tooltip = 'Specifies the Fashion Dimension 6.';
                    Visible = FDim6Visible;
                }
                field("Fashion Dimension 7"; Rec."FDim7 Description")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimension 7';
                    Tooltip = 'Specifies the Fashion Dimension 7.';
                    Visible = FDim7Visible;
                }
                field("Fashion Dimension 8"; Rec."FDim8 Description")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimension 8';
                    Tooltip = 'Specifies the Fashion Dimension 8.';
                    Visible = FDim8Visible;
                }
                field("Fashion Dimension 9"; Rec."FDim9 Description")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimension 9';
                    Tooltip = 'Specifies the Fashion Dimension 9.';
                    Visible = FDim9Visible;
                }
                field("Fashion Dimension 10"; Rec."FDim10 Description")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimension 10';
                    Tooltip = 'Specifies the Fashion Dimension 10.';
                    Visible = FDim10Visible;
                }
            }
        }

        area(factboxes)
        {
            part(Control1117300138; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                Caption = 'Picture';
                SubPageLink = "No." = field("Item No.");
                SubPageView = sorting("No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                ApplicationArea = All;
                Caption = 'Picture';
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("Item No."),
                              "Colour Code" = field("Colour Code");
            }
            part(Control1117300018; "BET FN Assgd Wshg Lbls FactB")
            {
                ApplicationArea = All;
                Caption = 'Washing Labels';
                SubPageLink = "Item No." = field("Item No.");
            }
            part(ItemAttributesFactbox; "Item Attributes Factbox")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Attributes';
            }
            part(ItemDetailPart; "BET FN Mobile Item Dtl. FactB")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field("Item No."),
                              "Location Filter" = field("Location Code");
            }
        }

    }
    actions //TODO create actionrefs for the obsoleted actions 
    {
        area(Processing)
        {
            action(AssignedColour)
            {
                ApplicationArea = All;
                Caption = 'Change Colour';
                Image = Change;
                ToolTip = 'Change the colour of the item.';

                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;

                ObsoleteState = Pending;
                ObsoleteReason = '#26677 Pending - Action will be removed in future updates and later replaced.';
                ObsoleteTag = '22.2';

                trigger OnAction()
                var
                    BETFNColoursAssigned: Record "BET FN Colours Assigned";
                    ItemVariant: Record "Item Variant";
                    BETFNMobileItemInfoMgt: Codeunit "BET FN Mobile Item Info Mgt";
                    BETFNMobileAssignedColors: Page "BET FN Mobile Assigned Colors";
                begin

                    BETFNColoursAssigned.SetRange("Item No.", Rec."Item No.");
                    BETFNMobileAssignedColors.LookupMode(true);
                    BETFNMobileAssignedColors.SetTableView(BETFNColoursAssigned);
                    if BETFNMobileAssignedColors.RunModal() = Action::LookupOK then begin
                        BETFNMobileAssignedColors.GetRecord(BETFNColoursAssigned);
                        ItemVariant.Reset();
                        ItemVariant.SetRange("Item No.", Rec."Item No.");
                        ItemVariant.SetRange("BET FN Colour", BETFNColoursAssigned."Colour Code");
                        if ItemVariant.FindFirst() then
                            BETFNMobileItemInfoMgt.ModelInsert(ItemVariant, Rec."Location Code", Rec."EAN Code");
                    end;
                    CurrPage.Update(false);


                end;
            }
            action(Sizes)
            {
                ApplicationArea = All;
                Caption = 'Change Size';
                Image = Change;
                ToolTip = 'Change the size of the item.';

                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;

                ObsoleteState = Pending;
                ObsoleteReason = '#26677 Pending - Action will be removed in future updates and later replaced.';
                ObsoleteTag = '22.2';

                trigger OnAction()
                var
                    BETFNMobileItemInfoMgt: Codeunit "BET FN Mobile Item Info Mgt";
                begin
                    BETFNMobileItemInfoMgt.ShowItemSizesAndInventory(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(Locations)
            {
                ApplicationArea = All;
                Caption = 'Change Location';
                Image = Warehouse;
                ToolTip = 'Change the current location.';

                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;

                ObsoleteState = Pending;
                ObsoleteReason = '#26677 Pending - Action will be removed in future updates and later replaced.';
                ObsoleteTag = '22.2';

                trigger OnAction()
                var
                    WarehouseEmployee: Record "Warehouse Employee";
                    ItemVariant: Record "Item Variant";
                    BETFNMobileItemInfoMgt: Codeunit "BET FN Mobile Item Info Mgt";
                    BETFNMobileItemLocation: Page "BET FN Mobile Item Location";
                begin
                    WarehouseEmployee.Reset();
                    WarehouseEmployee.SetRange("User ID", UserId());
                    BETFNMobileItemLocation.LookupMode(true);
                    BETFNMobileItemLocation.SetTableView(WarehouseEmployee);
                    if BETFNMobileItemLocation.RunModal() = Action::LookupOK then begin
                        BETFNMobileItemLocation.GetRecord(WarehouseEmployee);
                        ItemVariant.Get(Rec."Item No.", Rec."Variant Code");
                        BETFNMobileItemInfoMgt.ModelInsert(ItemVariant, WarehouseEmployee."Location Code", Rec."EAN Code");
                    end;
                    CurrPage.Update(false);
                end;
            }
            action("BET FN Items b&y Colours And Sizes")
            {
                ApplicationArea = All;
                Caption = 'Inventory Matrix';
                Tooltip = 'Inventory Matrix';

                Promoted = true;
                PromotedCategory = Process;

                ObsoleteState = Pending;
                ObsoleteReason = '#26677 Pending - Action will be removed in future updates and later replaced.';
                ObsoleteTag = '22.2';

                Image = ShowList;

                trigger OnAction()
                var
                    BETFNMobileInventoryMatrix: Page "BET FN Mobile Inventory Matrix";
                begin
                    Clear(BETFNMobileInventoryMatrix);
                    BETFNMobileInventoryMatrix.SetItemFilter(Rec."Item No.");
                    BETFNMobileInventoryMatrix.SetColourFilter(Rec."Colour Code");
                    BETFNMobileInventoryMatrix.SetSizeRunFilter(Rec."Size Run Code");
                    BETFNMobileInventoryMatrix.SetLocationFilter(Rec."Location Code");
                    BETFNMobileInventoryMatrix.SetSkipSales(true);
                    BETFNMobileInventoryMatrix.SetSkipPurchases(true);
                    BETFNMobileInventoryMatrix.SetOnlyItemWithInv(true);
                    BETFNMobileInventoryMatrix.Run();
                end;
            }
        }
        area(Navigation)
        {
            action(ModelCard)
            {
                ApplicationArea = All;
                Caption = 'Model Card';
                Image = Card;
                ToolTip = 'Shows Model Card for the current Item No.';
                RunObject = Page "BET FN Model Card";
                RunPageLink = "No." = field("Item No.");

                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;

                ObsoleteState = Pending;
                ObsoleteReason = '#26677 Pending - Action will be removed in future updates and later replaced.';
                ObsoleteTag = '22.2';
            }
            action(ItemVariants)
            {
                ApplicationArea = All;
                Caption = 'Item Variants';
                Image = ShowList;
                ToolTip = 'Shows Item Variants for current Item No.';
                RunPageMode = View;
                RunObject = Page "BET FN Item Search Mob. Vrnts.";
                RunPageLink = "Item No." = field("Item No.");

                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;

                ObsoleteState = Pending;
                ObsoleteReason = '#26677 Pending - Action will be removed in future updates and later replaced.';
                ObsoleteTag = '22.2';
            }
        }
        // area(Promoted)
        // {
        //     actionref(AssignedColour_Promoted; AssignedColour) { }
        //     actionref(Sizes_Promoted; Sizes) { }
        //     actionref(Locations_Promoted; Locations) { }
        //     actionref(ItemVariants_Promoted; ItemVariants) { }
        //     actionref(ModelCard_Promoted; ModelCard) { }
        //     actionref("BET FN Items b&y Colours And Sizes_Promoted"; "BET FN Items b&y Colours And Sizes") { }
        // }
    }

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin

        CurrPage.ItemAttributesFactBox.Page.LoadItemAttributesData(Rec."Item No.");
        if Rec."FDim1 Description" <> ' ' then
            FDim1Visible := true;
        if Rec."FDim2 Description" <> ' ' then
            FDim2Visible := true;
        if Rec."FDim3 Description" <> ' ' then
            FDim3Visible := true;
        if Rec."FDim4 Description" <> ' ' then
            FDim4Visible := true;
        if Rec."FDim5 Description" <> ' ' then
            FDim5Visible := true;
        if Rec."FDim6 Description" <> ' ' then
            FDim6Visible := true;
        if Rec."FDim7 Description" <> ' ' then
            FDim7Visible := true;
        if Rec."FDim8 Description" <> ' ' then
            FDim8Visible := true;
        if Rec."FDim9 Description" <> ' ' then
            FDim9Visible := true;
        if Rec."FDim10 Description" <> ' ' then
            FDim10Visible := true;

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        FDim1Visible: Boolean;
        FDim2Visible: Boolean;
        FDim3Visible: Boolean;
        FDim4Visible: Boolean;
        FDim5Visible: Boolean;
        FDim6Visible: Boolean;
        FDim7Visible: Boolean;
        FDim8Visible: Boolean;
        FDim9Visible: Boolean;
        FDim10Visible: Boolean;
        UseAssignedColours: Boolean;
}