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

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                    Importance = Promoted;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Importance = Promoted;
                }
                field("Def. Label Type"; Rec."BET FN Def Label Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Default Label Type.';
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
                    Visible = DivisionVisible;
                }
                field("Main Waregroup"; Rec."BET FN Main Waregroup")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Waregroup.';
                    Visible = MainWaregroupVisible;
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
                    Tooltip = 'Specifies the default General Product Posting Group.';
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
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Hierarchy Group';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;
                action("&Hierarchy")
                {
                    ApplicationArea = All;
                    Caption = 'Hierarchy';
                    Tooltip = 'Hierarchy';
                    Image = Hierarchy;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action &Hierarchy2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;

                    trigger OnAction()
                    var
                        ItemCategoryTreeList_LP: Page "BET FN Item Category Tree List";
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
                    ApplicationArea = All;
                    Caption = 'Hierarchy';
                    Tooltip = 'Hierarchy.';
                    Image = Hierarchy;

                    trigger OnAction()
                    var
                        ItemCategoryTreeList_LP: Page "BET FN Item Category Tree List";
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
                    ApplicationArea = All;
                    Caption = 'Dimensions';
                    Tooltip = 'Dimensions';
                    Image = Dimensions;
                    RunObject = Page "Default Dimensions";
                    RunPageLink = "Table ID" = const(5722),
                                  "No." = FIELD(Code);
                    Visible = false;
                }
                action("&Properties")
                {
                    ApplicationArea = All;
                    Caption = 'Properties';
                    Tooltip = 'Properties';
                    Image = DimensionSets;
                    RunObject = Page "BET FN Fashion Default Dims";
                    RunPageLink = "Table ID" = const(5722),
                                  "No." = FIELD(Code);
                    RunPageView = sorting("Table ID", "No.", "Dimension Code");
                }
                action("Size Runs")
                {
                    ApplicationArea = All;
                    Caption = 'Size Runs';
                    Tooltip = 'Size Runs';
                    Image = ShowMatrix;
                    RunObject = Page "BET FN Item Category Size Runs";
                    RunPageLink = "Item Category Code" = FIELD(Code);
                }
                action(Vendors)
                {
                    ApplicationArea = All;
                    Caption = 'Vendors';
                    Tooltip = 'Vendors';
                    Image = Shipment;
                    RunObject = Page "BET FN Item Category Vendor";
                }
                action(InventoryValuation)
                {
                    ApplicationArea = All;
                    Caption = 'Inventory Valuation';
                    ToolTip = 'Inventory Valuation';
                    Image = ValueLedger;
                    RunObject = Page "BET FN Inventory Val. Ind. Lev";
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
                        ApplicationArea = All;
                        Caption = 'NOS Correction Factor';
                        Tooltip = 'NOS Correction Factor';
                        Image = ViewDetails;
                        RunObject = Page "BET FN NOS Correction Factor";
                        RunPageLink = Division = field(Code);
                        RunPageView = sorting(Division, "Main Waregroup", "Item Category Code", "Item No.");
                    }
                    action("NOS &Default Quantities")
                    {
                        ApplicationArea = All;
                        Caption = 'NOS Default Quantities';
                        Tooltip = 'NOS Default Quantities';
                        Image = ViewDescription;
                        RunObject = Page "BET FN NOS Sales Ent To Rplnsh";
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
        MainWaregroupVisible: Boolean;
        DivisionVisible: Boolean;
}

