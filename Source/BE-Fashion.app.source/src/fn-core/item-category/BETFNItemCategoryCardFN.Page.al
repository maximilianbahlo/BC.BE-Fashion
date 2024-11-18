/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079410 "BET FN Item Category Card FN"
{
    // BEDAV CZ 12.02.16 Konsignations Kennzeichen
    // BEDAV DAN 01.03.17 #885 - Funktion zum Aufruf der Baumansicht
    // beterna CLI 09.12.2018 Feld "Manage Product Groups" im Zuge Upgrade auf BC 130 CU1 entfernt
    // beterna KWE 12.07.19 - Action Produktgruppe entfernt

    Caption = 'Item Category Card';
    DataCaptionFields = "Code", Description;
    PageType = Card;
    SourceTable = "Item Category";
    UsageCategory = None;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                    Importance = Promoted;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    Importance = Promoted;
                }
                field("Def. Label Type"; Rec."BET FN Def Label Type")
                {
                    ToolTip = 'Specifies the Default Label Type.';
                }
                field("Purchaser Code"; Rec."BET FN Purchaser Code")
                {
                    ToolTip = 'Specifies the Purchaser Code.';
                }
                field(Division; Rec."BET FN Division")
                {
                    ToolTip = 'Specifies the Division.';
                    Visible = DivisionVisible;
                }
                field("Main Waregroup"; Rec."BET FN Main Waregroup")
                {
                    ToolTip = 'Specifies the Main Waregroup.';
                    Visible = MainWaregroupVisible;
                }
                field("Manage Colours"; Rec."BET FN Manage Colours")
                {
                    ToolTip = 'Specifies if the colours are managed.';
                }
                field("Manage Dimensions"; Rec."BET FN Manage Dims")
                {
                    ToolTip = 'Specifies the dimensions are managed.';
                }
                field(Ingredient; Rec."BET FN Ingredient")
                {
                    ToolTip = 'Specifies if the items are ingredients.';
                }
                field("Base Unit of Measure"; Rec."BET FN Base Unit Of Measure")
                {
                    ToolTip = 'Specifies the Base Unit of Measure.';
                }
                field("Quantity per Unit Of Measure"; Rec."BET FN Quantity Per Ut Of Meas")
                {
                    ToolTip = 'Specifies the Quantity per Unit Of Measure.';
                }
                field("Def. Calculation %"; Rec."BET FN Def Calculation Pctg")
                {
                    ToolTip = 'Specifies the default Calculation %.';
                }
                field("Def. Ident No. Type"; Rec."BET FN Def Ident No Type")
                {
                    ToolTip = 'Specifies the default Ident No. Type.';
                }
                field("Def. Size Run"; Rec."BET FN Def Size Run")
                {
                    ToolTip = 'Specifies the default Size Run.';
                }
                field("Def. Colour"; Rec."BET FN Def Colour")
                {
                    ToolTip = 'Specifies the default Colour.';
                }
                field("Def. No. Series"; Rec."BET FN Def No Series")
                {
                    ToolTip = 'Specifies the default number series.';
                }
                field("Price Class Code"; Rec."BET FN Price Class Code")
                {
                    ToolTip = 'Specifies the Price Class Code.';
                }
                field("Rounded Prices Code"; Rec."BET FN Rounded Prices Code")
                {
                    ToolTip = 'Specifies the Rounded Prices Code.';
                }
            }
            group(Invoicing)
            {
                Caption = 'Invoicing';
                field("Def. Gen. Prod. Posting Group"; Rec."BET FN Def Gen Prod Post Gr")
                {
                    ToolTip = 'Specifies the default General Product Posting Group.';
                    Importance = Promoted;
                }
                field("Def. VAT Prod. Posting Group"; Rec."BET FN Def VAT Prod Post Gr")
                {
                    ToolTip = 'Specifies the default VAT Product Posting Group.';
                    Importance = Promoted;
                }
                field("Def. Inventory Posting Group"; Rec."BET FN Def Inventory Post Gr")
                {
                    ToolTip = 'Specifies the default Inventory Posting Group.';
                    Importance = Promoted;
                }
                field("Def. VAT Bus. PostingGr.(Pr.)"; Rec."BET FN Def VAT Bus Post Gr Pr")
                {
                    ToolTip = 'Specifies the default VAT Business Posting Group (Price).';
                    Importance = Promoted;
                }
                group(Consignment)
                {
                    Caption = 'Konsignation';
                    field("Retail Con. Def. Gen. P. P. G"; Rec."BET FN Rtl Con Def Gen Prod PG")
                    {
                        ToolTip = 'Specifies the default General Product Posting Group for Retail Consignment.';
                    }
                    field("Retail Con. Def. Inv. Post. G."; Rec."BET FN Rtl Con Def Inv Prod PG")
                    {
                        ToolTip = 'Specifies the default Inventory Posting Group for Retail Consignment.';
                    }
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Hierarchie)
            {
                Caption = 'Hierarchie';
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Hierarchy Group';
                ObsoleteTag = '24.0';
#pragma warning disable AW0014
                Visible = false;
#pragma warning restore AW0014
                Enabled = false;
                action("&Hierarchy")
                {
                    Caption = 'Hierarchy';
                    ToolTip = 'Hierarchy';
                    Image = Hierarchy;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action &Hierarchy2';
                    ObsoleteTag = '24.0';
                    Visible = false;
                    Enabled = false;

                    trigger OnAction()
                    var
                        ItemCategoryTreeList_LP: Page "BET FN Item CategoryTree List2";
                    begin
                        ItemCategoryTreeList_LP.SetExtRecord(Rec);
                        ItemCategoryTreeList_LP.Run();
                    end;
                }
            }
            group("Hierarchy Group")
            {
                Caption = 'Hierarchy';
                action("&Hierarchy2")
                {
                    Caption = 'Hierarchy';
                    ToolTip = 'Hierarchy.';
                    Image = Hierarchy;

                    trigger OnAction()
                    var
                        ItemCategoryTreeList_LP: Page "BET FN Item CategoryTree List2";
                    begin
                        ItemCategoryTreeList_LP.SetExtRecord(Rec);
                        ItemCategoryTreeList_LP.Run();
                    end;
                }
            }
            group("Item &Category")
            {
                Caption = 'Item Category';
                action("&Dimensions")
                {
                    Caption = 'Dimensions';
                    ToolTip = 'Dimensions';
                    Image = Dimensions;
                    RunObject = page "Default Dimensions";
                    RunPageLink = "Table ID" = const(5722),
                                  "No." = field(Code);
                    Visible = false;
                }
                action("&Properties")
                {
                    Caption = 'Properties';
                    ToolTip = 'Properties';
                    Image = DimensionSets;
                    RunObject = page "BET FN Fashion Default Dims";
                    RunPageLink = "Table ID" = const(5722),
                                  "No." = field(Code);
                    RunPageView = sorting("Table ID", "No.", "Dimension Code");
                }
                action("Size Runs")
                {
                    Caption = 'Size Runs';
                    ToolTip = 'Size Runs';
                    Image = ShowMatrix;
                    RunObject = page "BET FN Item Category Size Runs";
                    RunPageLink = "Item Category Code" = field(Code);
                }
                action(Vendors)
                {
                    Caption = 'Vendors';
                    ToolTip = 'Vendors';
                    Image = Shipment;
                    RunObject = page "BET FN Item Category Vendor";
                }
                action(InventoryValuation)
                {
                    Caption = 'Inventory Valuation';
                    ToolTip = 'Inventory Valuation';
                    Image = ValueLedger;
                    RunObject = page "BET FN Inventory Val. Ind. Lev";
                    RunPageLink = "Reference Type" = const("Item Category"),
                                  "Source No. 1" = field(Code),
                                  "Source No. 2" = const('');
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
                        Caption = 'NOS Correction Factor';
                        ToolTip = 'NOS Correction Factor';
                        Image = ViewDetails;
                        RunObject = page "BET FN NOS Correction Factor";
                        RunPageLink = Division = field(Code);
                        RunPageView = sorting(Division, "Main Waregroup", "Item Category Code", "Item No.");
                    }
                    action("NOS &Default Quantities")
                    {
                        Caption = 'NOS Default Quantities';
                        ToolTip = 'NOS Default Quantities';
                        Image = ViewDescription;
                        RunObject = page "BET FN NOS Sales Ent To Rplnsh";
                    }
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';
#pragma warning disable AL0432
                actionref("&Hierarchy_Promoted"; "&Hierarchy")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteTag = '24.0';
                    ObsoleteReason = '#31289 - Will be removed in the future';
                }
#pragma warning restore AL0432
                actionref(InventoryValuation_Promoted; InventoryValuation)
                {
                }
                actionref("Size Runs_Promoted"; "Size Runs")
                {
                }
                actionref(Vendors_Promoted; Vendors)
                {
                }
                actionref("NOS &Correction Factor_Promoted"; "NOS &Correction Factor")
                {
                }
                actionref("NOS &Default Quantities_Promoted"; "NOS &Default Quantities")
                {
                }
            }
        }
    }
    trigger OnOpenPage()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
    begin
        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"BET FN Item Category Card FN");
        DivisionVisible := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"BET FN Item Category Card FN");
    end;

    var
        DivisionVisible: Boolean;
        MainWaregroupVisible: Boolean;
}

