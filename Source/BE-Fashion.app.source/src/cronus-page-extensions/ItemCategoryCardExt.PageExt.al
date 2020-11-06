/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079410 "Item Category Card Ext" extends "Item Category Card"
{
    layout
    {
        addlast(content)
        {
            group(General_FN)
            {
                Caption = 'BE-Fashion General';
                field("Def. Label Type"; "Def. Label Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Label Type.';
                }
                field("Purchaser Code"; "Purchaser Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchaser Code.';
                }
                field(Division; Division)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Division.';
                }
                field("Main Waregroup"; "Main Waregroup")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Waregroup.';
                }
                field("Manage Colours"; "Manage Colours")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the colours are managed.';
                }
                field("Manage Dimensions"; "Manage Dimensions")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the dimensions are managed.';
                }
                field(Ingredient; Ingredient)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the items are ingredients.';
                }
                field("Base Unit of Measure"; "Base Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Base Unit of Measure.';
                }
                field("Quantity per Unit Of Measure"; "Quantity per Unit Of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity per Unit Of Measure.';
                }
                field("Def. Calculation %"; "Def. Calculation %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Calculation %.';
                }
                field("Def. Ident No. Type"; "Def. Ident No. Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Ident No. Type.';
                }
                field("Def. Size Run"; "Def. Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Size Run.';
                }
                field("Def. Colour"; "Def. Colour")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Colour.';
                }
                field("Def. No. Series"; "Def. No. Series")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default number series.';
                }
                field("Price Class Code"; "Price Class Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price Class Code.';
                }
                field("Rounded Prices Code"; "Rounded Prices Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Rounded Prices Code.';
                }
            }
            group(Invoicing)
            {
                Caption = 'Invoicing';
                field("Def. Gen. Prod. Posting Group"; "Def. Gen. Prod. Posting Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Gen. Product Posting Group.';
                    Importance = Promoted;
                }
                field("Def. VAT Prod. Posting Group"; "Def. VAT Prod. Posting Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default VAT Product Posting Group.';
                    Importance = Promoted;
                }
                field("Def. Inventory Posting Group"; "Def. Inventory Posting Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Inventory Posting Group.';
                    Importance = Promoted;
                }
                field("Def. VAT Bus. PostingGr.(Pr.)"; "Def. VAT Bus. PostingGr.(Pr.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default VAT Business Posting Group (Price).';
                    Importance = Promoted;
                }
                group(Consignment)
                {
                    Caption = 'Konsignation';
                    field("Retail Con. Def. Gen. P. P. G"; "Retail Con. Def. Gen. P. P. G")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the default General Product Posting Group for Retail Consignment.';
                    }
                    field("Retail Con. Def. Inv. Post. G."; "Retail Con. Def. Inv. Post. G.")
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
                action("&Dimensions")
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
                action("&Properties")
                {
                    ApplicationArea = All;
                    Caption = '&Properties';
                    Tooltip = '&Properties';
                    Image = DimensionSets;
                    RunObject = Page "Fashion Default Dimensions";
                    RunPageLink = "Table ID" = CONST(5722),
                                  "No." = FIELD(Code);
                    RunPageView = SORTING("Table ID", "No.", "Dimension Code");
                }
                action("Size Runs")
                {
                    ApplicationArea = All;
                    Caption = 'Size Runs';
                    Tooltip = 'Size Runs';
                    Image = ShowMatrix;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Item Category Size Runs";
                    RunPageLink = "Item Category Code" = FIELD(Code);
                }
                action(Vendors)
                {
                    ApplicationArea = All;
                    Caption = 'Vendors';
                    Tooltip = 'Vendors';
                    Image = Shipment;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Item Category Vendor";
                }
                separator(Action1117300020)
                {
                }
                group(NOS)
                {
                    Caption = 'NOS';
                    Image = View;
                    action("NOS &Correction Factor")
                    {
                        ApplicationArea = All;
                        Caption = 'NOS &Correction Factor';
                        Tooltip = 'NOS &Correction Factor';
                        Image = ViewDetails;
                        Promoted = true;
                        PromotedCategory = Process;
                        RunObject = Page "NOS Correction Factor";
                        RunPageLink = Division = FIELD(Division);
                        RunPageView = SORTING(Division, "Main Waregroup", "Item Category Code", "Item No.");
                    }
                    action("NOS &Default Quantities")
                    {
                        ApplicationArea = All;
                        Caption = 'NOS &Default Quantities';
                        Tooltip = 'NOS &Default Quantities';
                        Image = ViewDescription;
                        Promoted = true;
                        PromotedCategory = Process;
                        RunObject = Page "NOS Sales Entry to Replenish";
                    }
                }
            }
        }
    }
}
