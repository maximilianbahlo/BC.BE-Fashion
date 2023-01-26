/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407708 "BET FN Item Categories Ext" extends "Item Categories"
{
    layout
    {
        addlast(Control1)
        {
            field("BET FN Main Waregroup"; Rec."BET FN Main Waregroup")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Main Waregroup.';
                Visible = MainWaregroupVisible;
            }
            field("BET FN Division"; Rec."BET FN Division")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Division.';
                Visible = DivisionVisible;
            }
            field("BET FN Def VAT Bus Post Gr Pr"; Rec."BET FN Def VAT Bus Post Gr Pr")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the default VAT Business Posting Group (Price).';
            }
            field("BET FN Rtl Con Def Gen Prod PG"; Rec."BET FN Rtl Con Def Gen Prod PG")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the default General Product Posting Group for Retail Consignment.';
            }
            field("BET FN Rtl Con Def Inv Prod PG"; Rec."BET FN Rtl Con Def Inv Prod PG")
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
            group("BET FN Item &Category")
            {
                Caption = 'Item &Category';
                action("BET FN &Hierarchy")
                {
                    ApplicationArea = All;
                    Caption = '&Hierarchy';
                    Tooltip = '&Hierarchy';
                    Image = Hierarchy;

                    trigger OnAction()
                    var
                        ItemCategoryTreeList_LP: Page "BET FN Item Category Tree List";
                    begin
                        ItemCategoryTreeList_LP.SetExtRecord(Rec);
                        ItemCategoryTreeList_LP.Run();
                    end;
                }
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
                    RunObject = Page "BET FN Item Category Size Runs";
                    RunPageLink = "Item Category Code" = FIELD(Code);
                }
                action("BET FN Vendors")
                {
                    ApplicationArea = All;
                    Caption = 'Vendors';
                    Tooltip = 'Vendors';
                    Image = Shipment;
                    RunObject = Page "BET FN Item Category Vendor";
                    RunPageLink = "Item Category Code" = FIELD(Code);
                    RunPageView = SORTING("Item Category Code", "Vendor No.");
                }
                group("BET FN NOS")
                {
                    Caption = 'NOS';
                    Image = View;
                    action("BET FN NOS &Correction Factor")
                    {
                        ApplicationArea = All;
                        Caption = 'NOS &Correction Factor';
                        Tooltip = 'NOS &Correction Factor';
                        Image = ViewDetails;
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
                        RunObject = Page "BET FN NOS Sales Ent To Rplnsh";
                        // RunPageLink = "Entry No." = FIELD(Code);
                        // RunPageView = SORTING("Entry No.", "Item Ledger Entry No.");
                    }
                }
            }
        }
        addfirst(Category_Process)
        {
            actionref("BET FN &Hierarchy_Promoted"; "BET FN &Hierarchy")
            {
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
        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"Item Categories");
        DivisionVisible := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"Item Categories");
    end;

    var
        MainWaregroupVisible: Boolean;
        DivisionVisible: Boolean;
}
