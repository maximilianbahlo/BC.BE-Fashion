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
                    ToolTip = 'Specifies the default Label Type.';
                }
                field("BET FN Purchaser Code"; Rec."BET FN Purchaser Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Purchaser Code.';
                }
                field("BET FN Division"; Rec."BET FN Division")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Division.';
                    Visible = DivisionVisible;
                }
                field("BET FN Main Waregroup"; Rec."BET FN Main Waregroup")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Main Waregroup.';
                    Visible = MainWaregroupVisible;
                }
                field("BET FN Manage Colours"; Rec."BET FN Manage Colours")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the colours are managed.';
                }
                field("BET FN Manage Dims"; Rec."BET FN Manage Dims")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the dimensions are managed.';
                }
                field("BET FN Ingredient"; Rec."BET FN Ingredient")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the items are ingredients.';
                }
                field("BET FN Base Unit Of Measure"; Rec."BET FN Base Unit Of Measure")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Base Unit of Measure.';
                }
                field("BET FN Quantity Per Ut Of Meas"; Rec."BET FN Quantity Per Ut Of Meas")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Quantity per Unit Of Measure.';
                }
                field("BET FN Def Calculation Pctg"; Rec."BET FN Def Calculation Pctg")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default Calculation %.';
                }
                field("BET FN Def Ident No Type"; Rec."BET FN Def Ident No Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default Ident No. Type.';
                }
                field("BET FN Def Size Run"; Rec."BET FN Def Size Run")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default Size Run.';
                }
                field("BET FN Def Colour"; Rec."BET FN Def Colour")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default Colour.';
                }
                field("BET FN Def No Series"; Rec."BET FN Def No Series")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default number series.';
                }
                field("BET FN Price Class Code"; Rec."BET FN Price Class Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Price Class Code.';
                }
                field("BET FN Rounded Prices Code"; Rec."BET FN Rounded Prices Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Rounded Prices Code.';
                }
            }
            group("BET FN Invoicing")
            {
                Caption = 'Invoicing';
                field("BET FN Def Gen Prod Post Gr"; Rec."BET FN Def Gen Prod Post Gr")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default Gen. Product Posting Group.';
                    Importance = Promoted;
                }
                field("BET FN Def VAT Prod Post Gr"; Rec."BET FN Def VAT Prod Post Gr")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default VAT Product Posting Group.';
                    Importance = Promoted;
                }
                field("BET FN Def Inventory Post Gr"; Rec."BET FN Def Inventory Post Gr")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default Inventory Posting Group.';
                    Importance = Promoted;
                }
                field("BET FN Def VAT Bus Post Gr Pr"; Rec."BET FN Def VAT Bus Post Gr Pr")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default VAT Business Posting Group (Price).';
                    Importance = Promoted;
                }
                group("BET FN Consignment")
                {
                    Caption = 'Consignment';
                    field("BET FN Rtl Con Def Gen Prod PG"; Rec."BET FN Rtl Con Def Gen Prod PG")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the default General Product Posting Group for Retail Consignment.';
                    }
                    field("BET FN Rtl Con Def Inv Prod PG"; Rec."BET FN Rtl Con Def Inv Prod PG")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the default Inventory Posting Group for Retail Consignment.';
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
                    Caption = 'Properties';
                    ToolTip = 'Properties';
                    Image = DimensionSets;
                    RunObject = page "BET FN Fashion Default Dims";
                    RunPageLink = "Table ID" = const(5722),
                                  "No." = field(Code);
                    RunPageView = sorting("Table ID", "No.", "Dimension Code");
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
        }
    }

    trigger OnOpenPage()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
    begin
        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"Item Category Card");
        DivisionVisible := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"Item Category Card");
    end;

    var
        DivisionVisible: Boolean;
        MainWaregroupVisible: Boolean;
}
