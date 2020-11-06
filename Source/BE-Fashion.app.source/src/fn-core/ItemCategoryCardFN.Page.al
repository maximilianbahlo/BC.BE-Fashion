/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079410 "Item Category Card FN"
{
    // BEDAV CZ 12.02.16 Konsignations Kennzeichen
    // BEDAV DAN 01.03.17 #885 - Funktion zum Aufruf der Baumansicht
    // beterna CLI 09.12.2018 Feld "Manage Product Groups" im Zuge Upgrade auf BC 130 CU1 entfernt
    // beterna KWE 12.07.19 - Action Produktgruppe entfernt

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Item Category Card';
    DataCaptionFields = "Code", Description;
    PageType = Card;
    SourceTable = "Item Category";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                    Importance = Promoted;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Importance = Promoted;
                }
                field("Def. Label Type"; "Def. Label Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Default Label Type.';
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
                    Tooltip = 'Specifies the default General Product Posting Group.';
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
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Hierarchie)
            {
                Caption = 'Hierarchie';
                action("&Hierarchy")
                {
                    ApplicationArea = All;
                    Caption = '&Hierarchy';
                    Tooltip = 'Hierarchy';
                    Image = Hierarchy;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ItemCategoryTreeList_LP: Page "Item Category Tree List";
                    begin
                        ItemCategoryTreeList_LP.SetExtRecord(Rec);
                        ItemCategoryTreeList_LP.Run();
                    end;
                }
            }
            group("Item &Category")
            {
                Caption = 'Item &Category';
                action("&Dimensions")
                {
                    ApplicationArea = All;
                    Caption = '&Dimensions';
                    Tooltip = 'Dimensions';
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
                    Tooltip = 'Properties';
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
                        Tooltip = 'NOS Correction Factor';
                        Image = ViewDetails;
                        Promoted = true;
                        PromotedOnly = true;
                        PromotedCategory = Process;
                        RunObject = Page "NOS Correction Factor";
                        RunPageLink = Division = FIELD(Code);
                        RunPageView = SORTING(Division, "Main Waregroup", "Item Category Code", "Item No.");
                    }
                    action("NOS &Default Quantities")
                    {
                        ApplicationArea = All;
                        Caption = 'NOS &Default Quantities';
                        Tooltip = 'NOS Default Quantities';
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

