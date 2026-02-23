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
                Visible = MainWaregroupVisible;
            }
            field("BET FN Division"; Rec."BET FN Division")
            {
                ApplicationArea = All;
                Visible = DivisionVisible;
            }
            field("BET FN Def VAT Bus Post Gr Pr"; Rec."BET FN Def VAT Bus Post Gr Pr")
            {
                ApplicationArea = All;
            }
            field("BET FN Rtl Con Def Gen Prod PG"; Rec."BET FN Rtl Con Def Gen Prod PG")
            {
                ApplicationArea = All;
            }
            field("BET FN Rtl Con Def Inv Prod PG"; Rec."BET FN Rtl Con Def Inv Prod PG")
            {
                ApplicationArea = All;
            }
            field("BET FN Manage Dims"; Rec."BET FN Manage Dims")
            {
                ApplicationArea = All;
                Visible = ManageFashionDimensionsOnItemCategory;
            }
        }
    }

    actions
    {
        addlast(creation)
        {
            group("BET FN Item &Category")
            {
                Caption = 'Item Category';
                action("BET FN &Hierarchy")
                {
                    ApplicationArea = All;
                    Caption = 'Hierarchy';
                    ToolTip = 'Hierarchy';
                    Image = Hierarchy;

                    trigger OnAction()
                    var
                        BETFNItemCategoryTreeList2: Page "BET FN Item CategoryTree List2";
                    begin
                        BETFNItemCategoryTreeList2.SetExtRecord(Rec);
                        BETFNItemCategoryTreeList2.Run();
                    end;
                }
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
                    Caption = 'Allowed Fashion Dimensions';
                    ToolTip = 'Allowed Fashion Dimensions for items in this category';
                    Image = DimensionSets;
                    RunObject = page "BET FN Fashion Default Dims";
                    RunPageLink = "Table ID" = const(5722),
                                  "No." = field(Code);
                    RunPageView = sorting("Table ID", "No.", "Dimension Code");
                    Visible = ManageFashionDimensionsOnItemCategory;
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
                    RunPageLink = "Item Category Code" = field(Code);
                    RunPageView = sorting("Item Category Code", "Vendor No.");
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
                        // RunPageLink = "Entry No." = FIELD(Code);
                        // RunPageView = SORTING("Entry No.", "Item Ledger Entry No.");
                        ObsoleteState = Pending;
                        ObsoleteReason = '#47949 Pending removal - Not useful on item category (will be removed on version 30.4)';
                        ObsoleteTag = '27.4';
                        Visible = false;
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
#pragma warning disable AL0432
            actionref("BET FN NOS &Default Quantities_Promoted"; "BET FN NOS &Default Quantities")
#pragma warning restore AL0432
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#47949 Pending removal - Not useful on item category (will be removed on version 30.4)';
                ObsoleteTag = '27.4';
                Visible = false;
            }
            actionref("BET FN &Fashion Default Dimension_Promoted"; "BET FN &Properties")
            {
            }

        }
    }

    trigger OnOpenPage()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
        BETFNFashionDimensionMgt: Codeunit "BET FN Fashion Dimension Mgt.";
    begin
        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"Item Categories");
        DivisionVisible := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"Item Categories");
        ManageFashionDimensionsOnItemCategory := BETFNFashionDimensionMgt.ManageFashionDimensionsOnItemCategory();
    end;

    var
        DivisionVisible: Boolean;
        MainWaregroupVisible: Boolean;
        ManageFashionDimensionsOnItemCategory: Boolean;

}
