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
    Extensible = true;
    Permissions = tabledata "BET FN Fashion Setup" = r;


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
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Caption = 'Item No.';
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    Caption = 'Item No. 2';
                    Importance = Additional;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Caption = 'Description';
                }
                field("Item Description 2"; Rec."Item Description 2")
                {
                    ApplicationArea = All;
                    Caption = 'Description 2';
                    Importance = Additional;
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                    Caption = 'Unit Price';
                    Importance = Promoted;
                    Style = StandardAccent;
                }
                field("Inventory on Store"; Rec."Inventory on Store")
                {
                    ApplicationArea = All;
                    DecimalPlaces = 0 : 5;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Caption = 'Location';
                    Importance = Additional;
                }
                field("Color Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Caption = 'Colour';
                }
                field("Size Run Description"; Rec."Size Run Description")
                {
                    ApplicationArea = All;
                    Caption = 'Size Run';
                }
                field("Size Code"; Rec."Size Code")
                {
                    ApplicationArea = All;
                    Caption = 'Size';
                }
                field("Main Material"; Rec."Material Description")
                {
                    ApplicationArea = All;
                    Caption = 'Main Material';
                }
                field(Brand; Rec."Brand Description")
                {
                    ApplicationArea = All;
                    Caption = 'Brand';
                }
                field(Season; Rec."Season Description")
                {
                    ApplicationArea = All;
                    Caption = 'Season';
                    Importance = Additional;
                }
            }
            group(ItemHierarchy)
            {
                Caption = 'Item Hierarchy';
                field(Division; Rec."Division Description")
                {
                    ApplicationArea = All;
                    Caption = 'Division';
                }
                field("Main Waregroup"; Rec."Main Waregroup Description")
                {
                    ApplicationArea = All;
                    Caption = 'Main Waregroup';
                }
                field("Item Category"; Rec."Item Category Description")
                {
                    ApplicationArea = All;
                    Caption = 'Item Category';
                }
            }
            group(Dimensions)
            {
                Caption = 'Dimensions';

                field("Fashion Dimension 1"; Rec."FDim1 Description")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimension 1';
                    Visible = FDim1Visible;
                }
                field("Fashion Dimension 2"; Rec."FDim2 Description")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimension 2';
                    Visible = FDim2Visible;
                }
                field("Fashion Dimension 3"; Rec."FDim3 Description")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimension 3';
                    Visible = FDim3Visible;
                }
                field("Fashion Dimension 4"; Rec."FDim4 Description")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimension 4';
                    Visible = FDim4Visible;
                }
                field("Fashion Dimension 5"; Rec."FDim5 Description")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimension 5';
                    Visible = FDim5Visible;
                }
                field("Fashion Dimension 6"; Rec."FDim6 Description")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimension 6';
                    Visible = FDim6Visible;
                }
                field("Fashion Dimension 7"; Rec."FDim7 Description")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimension 7';
                    Visible = FDim7Visible;
                }
                field("Fashion Dimension 8"; Rec."FDim8 Description")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimension 8';
                    Visible = FDim8Visible;
                }
                field("Fashion Dimension 9"; Rec."FDim9 Description")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimension 9';
                    Visible = FDim9Visible;
                }
                field("Fashion Dimension 10"; Rec."FDim10 Description")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimension 10';
                    Visible = FDim10Visible;
                }
            }
        }

        area(FactBoxes)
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

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin

        CurrPage.ItemAttributesFactbox.Page.LoadItemAttributesData(Rec."Item No.");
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