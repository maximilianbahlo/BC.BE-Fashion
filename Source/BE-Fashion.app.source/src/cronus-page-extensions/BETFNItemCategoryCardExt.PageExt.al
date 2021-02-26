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
            group(General_FN)
            {
                Caption = 'BE-Fashion General';
                field("Def. Label Type"; Rec."BET FN Def Label Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Label Type.';
                }
                field("Purchaser Code"; Rec."BET FN Purchaser Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchaser Code.';
                }
                field(Division; Rec."BET FN Division")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Division.';
                }
                field("Main Waregroup"; Rec."BET FN Main Waregroup")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Waregroup.';
                }
                field("Manage Colours"; Rec."BET FN Manage Colours")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the colours are managed.';
                }
                field("Manage Dimensions"; Rec."BET FN Manage Dims")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the dimensions are managed.';
                }
                field(Ingredient; Rec."BET FN Ingredient")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the items are ingredients.';
                }
                field("Base Unit of Measure"; Rec."BET FN Base Unit Of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Base Unit of Measure.';
                }
                field("Quantity per Unit Of Measure"; Rec."BET FN Quantity Per Ut Of Meas")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity per Unit Of Measure.';
                }
                field("Def. Calculation %"; Rec."BET FN Def Calculation Pctg")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Calculation %.';
                }
                field("Def. Ident No. Type"; Rec."BET FN Def Ident No Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Ident No. Type.';
                }
                field("Def. Size Run"; Rec."BET FN Def Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Size Run.';
                }
                field("Def. Colour"; Rec."BET FN Def Colour")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Colour.';
                }
                field("Def. No. Series"; Rec."BET FN Def No Series")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default number series.';
                }
                field("Price Class Code"; Rec."BET FN Price Class Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price Class Code.';
                }
                field("Rounded Prices Code"; Rec."BET FN Rounded Prices Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Rounded Prices Code.';
                }
            }
            group(Invoicing)
            {
                Caption = 'Invoicing';
                field("Def. Gen. Prod. Posting Group"; Rec."BET FN Def Gen Prod Post Gr")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Gen. Product Posting Group.';
                    Importance = Promoted;
                }
                field("Def. VAT Prod. Posting Group"; Rec."BET FN Def VAT Prod Post Gr")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default VAT Product Posting Group.';
                    Importance = Promoted;
                }
                field("Def. Inventory Posting Group"; Rec."BET FN Def Inventory Post Gr")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Inventory Posting Group.';
                    Importance = Promoted;
                }
                field("Def. VAT Bus. PostingGr.(Pr.)"; Rec."BET FN Def VAT Bus Post Gr Pr")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default VAT Business Posting Group (Price).';
                    Importance = Promoted;
                }
                group(Consignment)
                {
                    Caption = 'Konsignation';
                    field("Retail Con. Def. Gen. P. P. G"; Rec."BET FN Rtl Con Def Gen Prod PG")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the default General Product Posting Group for Retail Consignment.';
                    }
                    field("Retail Con. Def. Inv. Post. G."; Rec."BET FN Rtl Con Def Inv Prod PG")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the default Inventory Posting Group for Retail Consignment.';
                    }
                }
            }
        }
        moveafter(Invoicing; Attributes)
    }

    actions
    {
        addlast(processing)
        {
            group("Item &Category")
            {
                Caption = 'Item &Category';
                action("BET FN &Dimensions")
                {
                    ApplicationArea = All;
                    Caption = '&Dimensions';
                    Tooltip = '&Dimensions';
                    Image = Dimensions;
                    RunObject = Page "Default Dimensions";
                    RunPageLink = "Table ID" = CONST(5722),
                                  "No." = FIELD(Code);
                    Visible = false;
                }
                action("BET FN &Properties")
                {
                    ApplicationArea = All;
                    Caption = '&Properties';
                    Tooltip = '&Properties';
                    Image = DimensionSets;
                    RunObject = Page "BET FN Fashion Default Dims";
                    RunPageLink = "Table ID" = CONST(5722),
                                  "No." = FIELD(Code);
                    RunPageView = SORTING("Table ID", "No.", "Dimension Code");
                }
                action("BET FN Size Runs")
                {
                    ApplicationArea = All;
                    Caption = 'Size Runs';
                    Tooltip = 'Size Runs';
                    Image = ShowMatrix;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "BET FN Item Category Size Runs";
                    RunPageLink = "Item Category Code" = FIELD(Code);
                }
                action("BET FN Vendors")
                {
                    ApplicationArea = All;
                    Caption = 'Vendors';
                    Tooltip = 'Vendors';
                    Image = Shipment;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "BET FN Item Category Vendor";
                }
                separator(Action1117300020)
                {
                }
                group(NOS)
                {
                    Caption = 'NOS';
                    Image = View;
                    action("BET FN NOS &Correction Factor")
                    {
                        ApplicationArea = All;
                        Caption = 'NOS &Correction Factor';
                        Tooltip = 'NOS &Correction Factor';
                        Image = ViewDetails;
                        Promoted = true;
                        PromotedCategory = Process;
                        RunObject = Page "BET FN NOS Correction Factor";
                        RunPageLink = Division = FIELD("BET FN Division");
                        RunPageView = SORTING(Division, "Main Waregroup", "Item Category Code", "Item No.");
                    }
                    action("BET FN NOS &Default Quantities")
                    {
                        ApplicationArea = All;
                        Caption = 'NOS &Default Quantities';
                        Tooltip = 'NOS &Default Quantities';
                        Image = ViewDescription;
                        Promoted = true;
                        PromotedCategory = Process;
                        RunObject = Page "BET FN NOS Sales Ent To Rplnsh";
                    }
                }
            }
        }
    }
}
