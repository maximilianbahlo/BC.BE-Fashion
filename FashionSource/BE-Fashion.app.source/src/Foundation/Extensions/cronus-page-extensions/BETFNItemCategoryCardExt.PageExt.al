/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079410 "BET FN Item Category Card Ext" extends "Item Category Card"
{
    layout
    {
        addlast(content)
        {
            group("BET FN BeFashion")
            {
                Caption = 'BE-terna Fashion General';
                field("BET FN Def Label Type"; Rec."BET FN Def Label Type")
                {
                    ApplicationArea = All;
                }
                field("BET FN Purchaser Code"; Rec."BET FN Purchaser Code")
                {
                    ApplicationArea = All;
                }
                field("BET FN Division"; Rec."BET FN Division")
                {
                    ApplicationArea = All;
                    Visible = DivisionVisible;
                }
                field("BET FN Main Waregroup"; Rec."BET FN Main Waregroup")
                {
                    ApplicationArea = All;
                    Visible = MainWaregroupVisible;
                }
                field("BET FN Manage Colours"; Rec."BET FN Manage Colours")
                {
                    ApplicationArea = All;
                }
                field("BET FN Manage Dims"; Rec."BET FN Manage Dims")
                {
                    ApplicationArea = All;
                    Visible = ManageFashionDimensionsOnItemCategory;
                }
                field("BET FN Ingredient"; Rec."BET FN Ingredient")
                {
                    ApplicationArea = All;
                }
                field("BET FN Base Unit Of Measure"; Rec."BET FN Base Unit Of Measure")
                {
                    ApplicationArea = All;
                }
                field("BET FN Quantity Per Ut Of Meas"; Rec."BET FN Quantity Per Ut Of Meas")
                {
                    ApplicationArea = All;
                }
                field("BET FN Def Calculation Pctg"; Rec."BET FN Def Calculation Pctg")
                {
                    ApplicationArea = All;
                }
                field("BET FN Def Ident No Type"; Rec."BET FN Def Ident No Type")
                {
                    ApplicationArea = All;
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by BET FN Def Ident Nos Type Enum field to support extensibility';
                    ObsoleteTag = '27.0';
                }
                field("BET FN Def Ident Nos Type Enum"; Rec."BET FN Def Ident Nos Type Enum")
                {
                    ApplicationArea = All;
                }
                field("BET FN Def Size Run"; Rec."BET FN Def Size Run")
                {
                    ApplicationArea = All;
                }
                field("BET FN Def Colour"; Rec."BET FN Def Colour")
                {
                    ApplicationArea = All;
                }
                field("BET FN Def No Series"; Rec."BET FN Def No Series")
                {
                    ApplicationArea = All;
                }
                field("BET FN Price Class Code"; Rec."BET FN Price Class Code")
                {
                    ApplicationArea = All;
                }
                field("BET FN Rounded Prices Code"; Rec."BET FN Rounded Prices Code")
                {
                    ApplicationArea = All;
                }
            }
            group("BET FN Invoicing")
            {
                Caption = 'Invoicing';
                field("BET FN Def Gen Prod Post Gr"; Rec."BET FN Def Gen Prod Post Gr")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field("BET FN Def VAT Prod Post Gr"; Rec."BET FN Def VAT Prod Post Gr")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field("BET FN Def Inventory Post Gr"; Rec."BET FN Def Inventory Post Gr")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field("BET FN Def VAT Bus Post Gr Pr"; Rec."BET FN Def VAT Bus Post Gr Pr")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                group("BET FN Consignment")
                {
                    Caption = 'Consignment';
                    field("BET FN Rtl Con Def Gen Prod PG"; Rec."BET FN Rtl Con Def Gen Prod PG")
                    {
                        ApplicationArea = All;
                    }
                    field("BET FN Rtl Con Def Inv Prod PG"; Rec."BET FN Rtl Con Def Inv Prod PG")
                    {
                        ApplicationArea = All;
                    }
                }
            }
        }
        moveafter("BET FN Invoicing"; Attributes)
    }

    actions
    {
        addlast(processing)
        {
            group("BET FN Item &Category")
            {
                Caption = 'Item Category';
                action("BET FN &Dimensions")
                {
                    ApplicationArea = All;
                    Caption = 'Dimensions';
                    ToolTip = 'Dimensions';
                    Image = Dimensions;
                    RunObject = page "Default Dimensions";
                    RunPageLink = "Table ID" = const(5722),
                                  "No." = field(Code);
                    Visible = false;
                }
                action("BET FN &Properties")
                {
                    ApplicationArea = All;
                    //promoted = true;
                    //PromotedIsBig = true;
                    Caption = 'Allowed Fashion Dimensions';
                    ToolTip = 'Allowed Fashion Dimensions for items in this category';
                    Image = DimensionSets;
                    RunObject = page "BET FN Fashion Default Dims";
                    RunPageLink = "Table ID" = const(5722),
                                  "No." = field(Code);
                    RunPageView = sorting("Table ID", "No.", "Dimension Code");
                    Visible = ManageFashionDimensionsOnItemCategory;
                }
                action("BET FN Size Runs")
                {
                    ApplicationArea = All;
                    Caption = 'Size Runs';
                    ToolTip = 'Size Runs';
                    Image = ShowMatrix;
                    RunObject = page "BET FN Item Category Size Runs";
                    RunPageLink = "Item Category Code" = field(Code);
                }
                action("BET FN Vendors")
                {
                    ApplicationArea = All;
                    Caption = 'Vendors';
                    ToolTip = 'Vendors';
                    Image = Shipment;
                    RunObject = page "BET FN Item Category Vendor";
                }
                group("BET FN NOS")
                {
                    Caption = 'NOS';
                    Image = View;
                    action("BET FN NOS &Correction Factor")
                    {
                        ApplicationArea = All;
                        Caption = 'NOS Correction Factor';
                        ToolTip = 'NOS Correction Factor';
                        Image = ViewDetails;
                        RunObject = page "BET FN NOS Correction Factor";
                        RunPageLink = Division = field("BET FN Division");
                        RunPageView = sorting(Division, "Main Waregroup", "Item Category Code", "Item No.");
                    }
                    action("BET FN NOS &Default Quantities")
                    {
                        ApplicationArea = All;
                        Caption = 'NOS Default Quantities';
                        ToolTip = 'NOS Default Quantities';
                        Image = ViewDescription;
                        RunObject = page "BET FN NOS Sales Ent To Rplnsh";
                    }
                }
            }
        }
        addlast(Category_Process)
        {
            actionref("BET FN Size Runs_Promoted"; "BET FN Size Runs")
            {
            }
            actionref("BET FN Vendors_Promoted"; "BET FN Vendors")
            {
            }
            actionref("BET FN NOS &Correction Factor_Promoted"; "BET FN NOS &Correction Factor")
            {
            }
            actionref("BET FN NOS &Default Quantities_Promoted"; "BET FN NOS &Default Quantities")
            {
            }
            actionref("BET FN &Fashion Default Dimension_Promoted"; "BET FN &Properties")
            {
            }

        }
    }

    trigger OnOpenPage()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
        BETFNFashionDimensionMgt: Codeunit "BET FN Fashion Dimension Mgt.";

    begin
        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"Item Category Card");
        DivisionVisible := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"Item Category Card");
        ManageFashionDimensionsOnItemCategory := BETFNFashionDimensionMgt.ManageFashionDimensionsOnItemCategory();

    end;

    var
        DivisionVisible: Boolean;
        MainWaregroupVisible: Boolean;
        ManageFashionDimensionsOnItemCategory: Boolean;
}
