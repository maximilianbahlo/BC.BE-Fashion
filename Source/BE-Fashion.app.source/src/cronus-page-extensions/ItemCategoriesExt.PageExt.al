/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407708 "Item Categories Ext" extends "Item Categories"
{
    layout
    {
        addlast(Control1)
        {
            field("Main Waregroup"; "Main Waregroup")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Main Waregroup.';
            }
            field(Division; Division)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Division.';
            }
            field("Def. VAT Bus. PostingGr.(Pr.)"; "Def. VAT Bus. PostingGr.(Pr.)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the default VAT Business Posting Group (Price).';
            }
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

    actions
    {
        addlast(creation)
        {
            group("Item &Category")
            {
                Caption = 'Item &Category';
                action("&Hierarchy")
                {
                    ApplicationArea = All;
                    Caption = '&Hierarchy';
                    Tooltip = '&Hierarchy';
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
                    RunPageLink = "Item Category Code" = FIELD(Code);
                    RunPageView = SORTING("Item Category Code", "Vendor No.");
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
                        // RunPageLink = "Entry No." = FIELD(Code);
                        // RunPageView = SORTING("Entry No.", "Item Ledger Entry No.");
                    }
                }
            }
        }
    }
}
