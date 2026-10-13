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
    Extensible = true;
    Permissions = tabledata "BET FN Colours Assigned" = r;

    layout
    {
        area(Content)
        {
            repeater(Control5079214)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    Visible = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                }
                field("Colour Description"; Rec."Colour Description")
                {
                }
                field("Statistic Colour Code"; Rec."Statistic Colour Code")
                {
                }
                field("Nos. Seasons"; Rec."Nos. Seasons")
                {
                    Visible = false;
                }
                field("Last Season"; Rec."Last Season")
                {
                    Visible = false;
                }
                field(NOS; Rec.NOS)
                {
                }
                field("Active for Replenishment"; Rec."Active For Replenishment")
                {
                }
                field("Restocking by"; Rec."Restocking by")
                {
                }
                field("NOS Starting Date"; Rec."NOS Starting Date")
                {
                }
                field("NOS Ending Date"; Rec."NOS Ending Date")
                {
                }
                field("Comparison Colour Code"; Rec."Comparison Colour Code")
                {
                }
                field(Picture; Rec.Picture)
                {
                    ToolTip = 'Specifies the Picture.';
                }
                field("RGB Value"; Rec."RGB Value")
                {
                    Visible = false;
                }
                field("RGB Hex Value"; Rec."RGB Hex Value")
                {
                    ToolTip = 'Specifies the RGB Hex Value.';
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
                    // [fashion-documents]
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
                end;
            }
        }
        area(Processing)
        {
            group("&Functions")
            {
                Caption = 'Functions';
                action("&Delete Colour Picture")
                {
                    Caption = 'Delete Colour Picture';
                    ToolTip = 'Delete Colour Picture';
                    Image = Delete;

                    trigger OnAction()
                    var
                        ConfirmManagement: Codeunit "Confirm Management";
                        DeletePictureQst: Label 'Do you want to delete the picture of item %1, assigned colour %2?', Comment = '%1 = Item No., %2 = Colour Code';
                    begin
                        if Rec.Picture.HasValue() then
                            if ConfirmManagement.GetResponse(StrSubstNo(DeletePictureQst, Rec."Item No.", Rec."Colour Code"), false) then begin
                                Clear(Rec.Picture);
                                CurrPage.SaveRecord();
                            end;
                    end;
                }
            }
            group("Validate Colour Picture")
            {
                Caption = 'Validate Colour Pictures';
                action("Run Validate Colour Pictures")
                {
                    AccessByPermission = tabledata "BET FN Colours Assigned" = m;
                    Caption = 'Run Validate Colour Pictures';
                    ToolTip = 'Run Validate Colour Pictures';
                    Image = UpdateDescription;

                    trigger OnAction()
                    var
                        BETFNColourFunctionsFN: Codeunit "BET FN Colour Functions FN";
                        ValidateColourPictureQst: Label 'Do you want to validate the colour pictures? The validation might take time.';
                    begin
                        if Confirm(ValidateColourPictureQst) then
                            BETFNColourFunctionsFN.ValidateColourPictureInColourAssigned();
                    end;
                }
            }
            group("Correct RGB Values")
            {
                Caption = 'Correct RGB Values';
                action("Run Correct Single RGB Values")
                {
                    Caption = 'Run Correct Single RGB Values';
                    Image = UpdateDescription;
                    ToolTip = 'Recalculate single RGB Values from "RGB Value" field for selected colours';
                    Visible = false;

                    trigger OnAction()
                    var
                        ColoursAssigned: Record "BET FN Colours Assigned";
                        BETFNColourFunctionsFN: Codeunit "BET FN Colour Functions FN";
                    begin
                        CurrPage.SetSelectionFilter(ColoursAssigned);
                        BETFNColourFunctionsFN.CorrectRGBValueOnColourAssigned(ColoursAssigned);
                    end;
                }
                action("Run Correct RGB Values")
                {
                    Caption = 'Run Correct RGB Value';
                    Image = UpdateDescription;
                    ToolTip = 'Recalculate RGB Value from Single RGB Values for selected colours';
                    Visible = false;

                    trigger OnAction()
                    var
                        ColoursAssigned: Record "BET FN Colours Assigned";
                        BETFNColourFunctionsFN: Codeunit "BET FN Colour Functions FN";
                    begin
                        CurrPage.SetSelectionFilter(ColoursAssigned);
                        BETFNColourFunctionsFN.CorrectSingleRGBValueOnColourAssigned(ColoursAssigned);
                    end;
                }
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

