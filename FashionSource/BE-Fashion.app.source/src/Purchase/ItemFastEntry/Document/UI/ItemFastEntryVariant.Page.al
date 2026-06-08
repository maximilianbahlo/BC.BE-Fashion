namespace BeTerna.Fashion.Inventory.ItemFastEntry.Document;

using BeTerna.Fashion.Inventory.ItemFastEntry;
using Microsoft.Inventory.Setup;
using System.Utilities;

page 5079416 "Item Fast Entry Variant"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "Item Fast Entry Variant";
    SourceTableTemporary = true;
    Caption = 'Item Fast Entry Variant';
    DataCaptionFields = "Colour Code", "Size Run";
    Extensible = true;
    InsertAllowed = false;
    DeleteAllowed = false;
    SourceTableView = sorting("Primary Key", "Colour Code", "Size Run", "Sequence Size") order(ascending);

    layout
    {
        area(Content)
        {
            repeater(Repeater)
            {
                field(Size; Rec.Size)
                {
                }
                field("Create Variant"; Rec."Create Variant")
                {
                }
                field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)")
                {
                    Enabled = ((Rec."Retail Consignment Type" = Rec."Retail Consignment Type"::" ") or (Rec."Retail Consignment Margin %" = 0));
                }
                field("Gross Sales Price (LCY)"; Rec."Gross Sales Price (LCY)")
                {
                }
                field("Label Price (LCY)"; Rec."Label Price (LCY)")
                {
                }
                field("Calculation %"; Rec."Calculation %")
                {
                    Enabled = ((Rec."Retail Consignment Type" = Rec."Retail Consignment Type"::" ") or (Rec."Retail Consignment Margin %" = 0));
                }
                field("Gross Sales Profit %"; Rec."Gross Sales Profit %")
                {
                }
                field(GTIN; Rec.GTIN)
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(SwitchCreateVariant)
            {
                Caption = 'Switch Create Variant';
                ToolTip = 'Switch the Create Variant field for all selected variants.';
                Image = SwitchCompanies;

                trigger OnAction()
                var
                    TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary;
                    ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
                    ConfirmManagement: Codeunit "Confirm Management";
                    SwitchVariantsQst: Label 'Switch the Create Variant flag for %1 records?', Comment = '%1 is the number of selected records.';
                begin
                    TempItemFastEntryVariant.Copy(Rec, true);

                    CurrPage.SetSelectionFilter(TempItemFastEntryVariant);

                    if not ConfirmManagement.GetResponse(StrSubstNo(SwitchVariantsQst, TempItemFastEntryVariant.Count()), false) then
                        Error('');

                    ItemFastEntryMgt.SwitchCreateVariant(TempItemFastEntryVariant);
                end;
            }

            action(CreateInternalGTIN)
            {
                Caption = 'Create Internal GTINs';
                ToolTip = 'Create internal GTINs for all variants.';
                Image = BarCode;
                Enabled = Rec."Ident Number Type" = Rec."Ident Number Type"::GTIN;

                trigger OnAction()
                var
                    ItFEGTINFacade: Codeunit "Item Fast Entry GTIN Facade";
                    ConfirmManagement: Codeunit "Confirm Management";
                    CreateInternalGTINsQst: Label 'Create internal GTINs for all variants that don''t have a GTIN?';
                begin
                    Rec.TestField("Ident Number Type", Rec."Ident Number Type"::GTIN);

                    if ConfirmManagement.GetResponse(CreateInternalGTINsQst, false) then
                        ItFEGTINFacade.CreateInternalGTINsForItemFastEntryColourSizeRun(Rec);
                end;
            }
        }

        area(Promoted)
        {
            actionref(SwitchCreateVariant_Promoted; SwitchCreateVariant)
            {
            }

            actionref(CreateInternalGTIN_Promoted; CreateInternalGTIN)
            {
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        InventorySetup: Record "Inventory Setup";
    begin
        InventorySetup.Get();
        Rec."Use Of Master Data" := InventorySetup."BET FN Use Of Master Data";
    end;

    procedure SetData(var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary)
    begin
        Rec.Copy(TempItemFastEntryVariant, true);
    end;

    procedure GetData(var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary)
    begin
        TempItemFastEntryVariant.Copy(Rec, true);
    end;
}