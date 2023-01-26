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
    UsageCategory = Lists;
    Caption = 'Assigned Colours';
    DataCaptionFields = "Item No.", "Colour Code";
    PageType = List;
    SourceTable = "BET FN Colours Assigned";

    layout
    {
        area(content)
        {
            repeater(Control5079214)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Visible = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Statistic Colour Code"; Rec."Statistic Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Statistic Colour Code.';
                }
                field("Nos. Seasons"; Rec."Nos. Seasons")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of seasons.';
                    Visible = false;
                }
                field("Last Season"; Rec."Last Season")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Season.';
                    Visible = false;
                }
                field(NOS; Rec.NOS)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Item is a "Never Out of Stock"-Item.';
                }
                field("Restocking by"; Rec."Restocking by")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies how the item will be restocked.';
                }
                field("NOS Starting Date"; Rec."NOS Starting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the NOS Starting Date.';
                }
                field("NOS Ending Date"; Rec."NOS Ending Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the NOS Ending Date.';
                }
                field("RGB Value"; Rec."RGB Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RGB-Value.';
                    Visible = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
            }
            part("BET FN Fashion Doc Prevw Part"; "BET FN Fashion Doc Prevw Part")
            {
                ApplicationArea = All;
                SubPageLink = "Source Table" = const(5079216),
                              "Source SystemId" = field(SystemId),
                              "Default Picture" = const(true);
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Colour)
            {
                Caption = 'Colour';
                action(Season)
                {
                    ApplicationArea = All;
                    Caption = 'Season';
                    Tooltip = 'Season';
                    Image = Category;
                    RunObject = Page "BET FN Season Colours";
                    RunPageLink = "Item No." = FIELD("Item No."),
                                  "Colour Code" = FIELD("Colour Code");
                    RunPageView = SORTING("Item No.", "Colour Code", "Season Code");
                }
                action("Vendor Colours")
                {
                    ApplicationArea = All;
                    Caption = 'Vendor Colours';
                    Tooltip = 'Vendor Colours';
                    Image = Category;
                    RunObject = Page "BET FN Vendor Colours Assigned";
                    RunPageLink = "Item No." = FIELD("Item No."),
                                  "Colour Code" = FIELD("Colour Code");
                    RunPageView = SORTING("Item No.", "Colour Code", "Vendor No.", "Vendor Colour Code");
                }
                #region [inventory-valuation]
                action(InventoryValuation)
                {
                    ApplicationArea = All;
                    Caption = 'Inventory Valuation';
                    ToolTip = 'Inventory Valuation';
                    Image = ValueLedger;
                    RunObject = Page "BET FN Inventory Val. Ind. Lev";
                    RunPageLink = "Reference Type" = const("Item Colour"),
                                  "Source No. 1" = field("Item No."),
                                  "Source No. 2" = field("Colour Code");
                }
                #endregion [inventory-valuation]
            }
            action("&External Documents")
            {
                ApplicationArea = All;
                Caption = '&External Documents';
                Tooltip = '&External Documents';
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

