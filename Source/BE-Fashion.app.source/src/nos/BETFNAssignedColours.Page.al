/// <summary>
/// [nos]
/// Modules:  [inventory-valuation]
/// </summary>
page 5079216 "BET FN Assigned Colours"
{
    // USC 14.10.2015 - Feld "House Colour" entfernt.
    //                - Feld "Statistic Colour Code" eingebaut.
    // DAN 16.04.2018 - Funktion für externe Dokumente.
    // SKe 30.08.2021 - #15219 set default factboxes to visible.

    ApplicationArea = All;
    Caption = 'Assigned Colours';
    DataCaptionFields = "Item No.", "Colour Code";
    PageType = List;
    SourceTable = "BET FN Colours Assigned";
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            repeater(Control5079214)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                    Visible = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ToolTip = 'Specifies the Colour Code.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                }
                field("Statistic Colour Code"; Rec."Statistic Colour Code")
                {
                    ToolTip = 'Specifies the Statistic Colour Code.';
                }
                field("Nos. Seasons"; Rec."Nos. Seasons")
                {
                    ToolTip = 'Specifies the number of seasons.';
                    Visible = false;
                }
                field("Last Season"; Rec."Last Season")
                {
                    ToolTip = 'Specifies the Last Season.';
                    Visible = false;
                }
                field(NOS; Rec.NOS)
                {
                    ToolTip = 'Specifies if the Item is a "Never Out of Stock"-Item.';
                }
                field("Restocking by"; Rec."Restocking by")
                {
                    ToolTip = 'Specifies how the item will be restocked.';
                }
                field("NOS Starting Date"; Rec."NOS Starting Date")
                {
                    ToolTip = 'Specifies the NOS Starting Date.';
                }
                field("NOS Ending Date"; Rec."NOS Ending Date")
                {
                    ToolTip = 'Specifies the NOS Ending Date.';
                }
                field("RGB Value"; Rec."RGB Value")
                {
                    ToolTip = 'Specifies the RGB-Value.';
                    Visible = false;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079201; Links)
            {
            }
            systempart(Control5079200; Notes)
            {
            }
            part("BET FN Fashion Doc Prevw Part"; "BET FN Fashion Doc Prevw Part")
            {
                SubPageLink = "Source Table" = const(5079216),
                              "Source SystemId" = field(SystemId),
                              "Default Picture" = const(true);
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Colour)
            {
                Caption = 'Colour';
                action(Season)
                {
                    Caption = 'Season';
                    ToolTip = 'Season';
                    Image = Category;
                    RunObject = page "BET FN Season Colours";
                    RunPageLink = "Item No." = field("Item No."),
                                  "Colour Code" = field("Colour Code");
                    RunPageView = sorting("Item No.", "Colour Code", "Season Code");
                }
                action("Vendor Colours")
                {
                    Caption = 'Vendor Colours';
                    ToolTip = 'Vendor Colours';
                    Image = Category;
                    RunObject = page "BET FN Vendor Colours Assigned";
                    RunPageLink = "Item No." = field("Item No."),
                                  "Colour Code" = field("Colour Code");
                    RunPageView = sorting("Item No.", "Colour Code", "Vendor No.", "Vendor Colour Code");
                }
                #region [inventory-valuation]
                action(InventoryValuation)
                {
                    Caption = 'Inventory Valuation';
                    ToolTip = 'Inventory Valuation';
                    Image = ValueLedger;
                    RunObject = page "BET FN Inventory Val. Ind. Lev";
                    RunPageLink = "Reference Type" = const("Item Colour"),
                                  "Source No. 1" = field("Item No."),
                                  "Source No. 2" = field("Colour Code");
                }
                #endregion [inventory-valuation]
            }
            action("&External Documents")
            {
                Caption = 'External Documents';
                ToolTip = 'External Documents';
                Image = ExternalDocument;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    // [fashion-documents] ...
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
                    // ...[fashion-documents]
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&External Documents_Promoted"; "&External Documents")
                {
                }
            }
        }
    }
}

