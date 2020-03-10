pageextension 5407708 "Item Categories Ext" extends "Item Categories"
{
    layout
    {
        addlast(Control1)
        {
            field("Main Waregroup"; "Main Waregroup")
            {
            }
            field(Division; Division)
            {
            }
            field("Def. VAT Bus. PostingGr.(Pr.)"; "Def. VAT Bus. PostingGr.(Pr.)")
            {
            }
            field("Retail Con. Def. Gen. P. P. G"; "Retail Con. Def. Gen. P. P. G")
            {
            }
            field("Retail Con. Def. Inv. Post. G."; "Retail Con. Def. Inv. Post. G.")
            {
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
                    RunPageLink = "Item Category Code" = FIELD(Code);
                    RunPageView = SORTING("Item Category Code", "Vendor No.");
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
                        RunPageLink = Division = FIELD(Division);
                        RunPageView = SORTING(Division, "Main Waregroup", "Item Category Code", "Item No.");
                    }
                    action("NOS &Default Quantities")
                    {
                        Caption = 'NOS &Default Quantities';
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
