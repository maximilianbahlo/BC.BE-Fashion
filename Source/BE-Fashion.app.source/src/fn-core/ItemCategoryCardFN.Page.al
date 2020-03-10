page 5079410 "Item Category Card FN"
{
    // BEDAV CZ 12.02.16 Konsignations Kennzeichen
    // BEDAV DAN 01.03.17 #885 - Funktion zum Aufruf der Baumansicht
    // beterna CLI 09.12.2018 Feld "Manage Product Groups" im Zuge Upgrade auf BC 130 CU1 entfernt
    // beterna KWE 12.07.19 - Action Produktgruppe entfernt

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
                    Importance = Promoted;
                }
                field(Description; Description)
                {
                    Importance = Promoted;
                }
                field("Def. Label Type"; "Def. Label Type")
                {
                }
                field("Purchaser Code"; "Purchaser Code")
                {
                }
                field(Division; Division)
                {
                }
                field("Main Waregroup"; "Main Waregroup")
                {
                }
                field("Manage Colours"; "Manage Colours")
                {
                }
                field("Manage Dimensions"; "Manage Dimensions")
                {
                }
                field(Ingredient; Ingredient)
                {
                }
                field("Base Unit of Measure"; "Base Unit of Measure")
                {
                }
                field("Quantity per Unit Of Measure"; "Quantity per Unit Of Measure")
                {
                }
                field("Def. Calculation %"; "Def. Calculation %")
                {
                }
                field("Def. Ident No. Type"; "Def. Ident No. Type")
                {
                }
                field("Def. Size Run"; "Def. Size Run")
                {
                }
                field("Def. Colour"; "Def. Colour")
                {
                }
                field("Def. No. Series"; "Def. No. Series")
                {
                }
                field("Price Class Code"; "Price Class Code")
                {
                }
                field("Rounded Prices Code"; "Rounded Prices Code")
                {
                }
            }
            group(Invoicing)
            {
                Caption = 'Invoicing';
                field("Def. Gen. Prod. Posting Group"; "Def. Gen. Prod. Posting Group")
                {
                    Importance = Promoted;
                }
                field("Def. VAT Prod. Posting Group"; "Def. VAT Prod. Posting Group")
                {
                    Importance = Promoted;
                }
                field("Def. Inventory Posting Group"; "Def. Inventory Posting Group")
                {
                    Importance = Promoted;
                }
                field("Def. VAT Bus. PostingGr.(Pr.)"; "Def. VAT Bus. PostingGr.(Pr.)")
                {
                    Importance = Promoted;
                }
                group(Consignment)
                {
                    Caption = 'Konsignation';
                    field("Retail Con. Def. Gen. P. P. G"; "Retail Con. Def. Gen. P. P. G")
                    {
                    }
                    field("Retail Con. Def. Inv. Post. G."; "Retail Con. Def. Inv. Post. G.")
                    {
                    }
                }
            }
        }
        area(factboxes)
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
        area(navigation)
        {
            group(Hierarchie)
            {
                Caption = 'Hierarchie';
                action("&Hierarchy")
                {
                    Caption = '&Hierarchy';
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
                    Caption = '&Dimensions';
                    Image = Dimensions;
                    RunObject = Page "Default Dimensions";
                    RunPageLink = "Table ID" = CONST(5722),
                                  "No." = FIELD(Code);
                    Visible = false;
                }
                action("&Properties")
                {
                    Caption = '&Properties';
                    Image = DimensionSets;
                    RunObject = Page "Fashion Default Dimensions";
                    RunPageLink = "Table ID" = CONST(5722),
                                  "No." = FIELD(Code);
                    RunPageView = SORTING("Table ID", "No.", "Dimension Code");
                }
                action("Size Runs")
                {
                    Caption = 'Size Runs';
                    Image = ShowMatrix;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Item Category Size Runs";
                    RunPageLink = "Item Category Code" = FIELD(Code);
                }
                action(Vendors)
                {
                    Caption = 'Vendors';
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
                        Caption = 'NOS &Correction Factor';
                        Image = ViewDetails;
                        Promoted = true;
                        PromotedCategory = Process;
                        RunObject = Page "NOS Correction Factor";
                        RunPageLink = Division = FIELD(Code);
                        RunPageView = SORTING(Division, "Main Waregroup", "Item Category Code", "Item No.");
                    }
                    action("NOS &Default Quantities")
                    {
                        Caption = 'NOS &Default Quantities';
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

