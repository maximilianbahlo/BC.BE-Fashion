namespace BeTerna.Fashion.Inventory.ItemFastEntry.Document;

using Microsoft.Inventory.Setup;
using Microsoft.Purchases.Vendor;

page 5079396 "Item Fast Entry Colour Part"
{
    PageType = ListPart;
    SourceTable = "Item Fast Entry Colour";
    Extensible = true;
    Caption = 'BET FN Item Fast Entry Colour Part';
    SourceTableTemporary = true;
    SourceTableView = sorting("Primary Key", "Colour Code", "Size Run Sorting Key") order(ascending);
    Permissions = tabledata Vendor = r;

    layout
    {
        area(Content)
        {
            repeater(Repeater)
            {
                FreezeColumn = "Size to";

                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;

                    trigger OnValidate()
                    var
                        Vendor: Record Vendor;
                    begin
                        TempItemFastEntryItem.Find('=');   // must exist
                        Rec."Primary Key" := TempItemFastEntryItem."Primary Key";
                        Rec."Item Category Code" := TempItemFastEntryItem."Item Category Code";
                        Rec."Vendor No." := TempItemFastEntryItem."Vendor No.";

                        Rec.TestField("Vendor No.");
                        Vendor.Get(Rec."Vendor No.");   // must exist
                        this.VendorColourEnabled := Vendor."BET FN Use Vendor Colours";

                        if not this.DataEntered then
                            this.DataEntered := Rec."Colour Code" <> xRec."Colour Code";

                        UpdatePage();
                    end;
                }

                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        if not this.DataEntered then
                            this.DataEntered := Rec."Size Run" <> xRec."Size Run";

                        UpdatePage();
                    end;
                }

                field("Size Run Sorting Key"; Rec."Size Run Sorting Key")
                {
                    ApplicationArea = All;
                    QuickEntry = false;
                }

                field("Size from"; Rec."Size from")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        this.VariantCount := this.GetVariantCount();
                    end;
                }

                field("Size to"; Rec."Size to")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        this.VariantCount := this.GetVariantCount();
                    end;
                }

                field(VariantCount; VariantCount)
                {
                    Caption = 'Variant Count';
                    ToolTip = 'Specifies the number of variants for the colour/size run combination.';
                    Editable = false;
                    DrillDown = true;
                    ApplicationArea = All;

                    trigger OnDrillDown()
                    var
                        ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
                    begin
                        CurrPage.SaveRecord();
                        TempItemFastEntryItem.Find('=');   // must exist

                        ItemFastEntryMgt.OpenItemFastEntryVariantPage(this.TempItemFastEntryItem, Rec, this.TempItemFastEntryVariant);

                        CurrPage.Update(false);
                    end;
                }

                field("Vendor Colour Code"; Rec."Vendor Colour Code")
                {
                    ApplicationArea = All;
                    Enabled = this.VendorColourEnabled;
                    ShowMandatory = this.VendorColourEnabled;
                }

                field("Vendor Colour Description"; Rec."Vendor Colour Description")
                {
                    ApplicationArea = All;
                    Enabled = this.VendorColourEnabled;
                    ShowMandatory = this.VendorColourEnabled;
                }

                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(CopyColour)
            {
                Caption = 'Copy Colour';
                ToolTip = 'Copies the current colour to a new colour, including all variants.';
                ApplicationArea = All;
                Image = Copy;

                trigger OnAction()
                var
                    ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
                begin
                    Rec.TestField("Colour Code");
                    Rec.TestField("Size Run");
                    Rec.TestField("Size from");
                    Rec.TestField("Size to");

                    if ItemFastEntryMgt.CopyItemFastEntryColour(Rec, this.TempItemFastEntryVariant) then
                        this.DataEntered := true;
                end;
            }
        }
    }

    protected var
        TempItemFastEntryItem: Record "Item Fast Entry Item" temporary;
        TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary;
        DataEntered: Boolean;
        VendorColourEnabled: Boolean;
        VariantCount: Integer;

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        InventorySetup: Record "Inventory Setup";
    begin
        this.VariantCount := 0;

        InventorySetup.Get();
        Rec."Use Of Master Data" := InventorySetup."BET FN Use Of Master Data";
    end;

    trigger OnOpenPage()
    begin
        this.DataEntered := false;
        this.VendorColourEnabled := false;
        this.VariantCount := 0;
    end;

    trigger OnAfterGetRecord()
    begin
        this.VariantCount := this.GetVariantCount();
    end;

    internal procedure SetItemFastEntryItem(var ItemFastEntryItem2: Record "Item Fast Entry Item" temporary)
    begin
        TempItemFastEntryItem.Copy(ItemFastEntryItem2, true);

        TempItemFastEntryItem.Reset();
        TempItemFastEntryItem.FindFirst(); // must exist

        TempItemFastEntryVariant.Reset();
        TempItemFastEntryVariant.DeleteAll();

        Rec.SetItemFastEntryVariantsEx(this.TempItemFastEntryVariant);
    end;

    internal procedure LinesExist(): Boolean
    var
        TempItemFastEntryColour: Record "Item Fast Entry Colour" temporary;
    begin
        TempItemFastEntryColour.Copy(Rec, true);

        TempItemFastEntryColour.Reset();
        exit(not TempItemFastEntryColour.IsEmpty());
    end;

    internal procedure ResetPage(DataEntered2: Boolean)
    begin
        this.DataEntered := false;
        this.VendorColourEnabled := false;

        Rec.Reset();
        Rec.DeleteAll();

        TempItemFastEntryVariant.Reset();
        TempItemFastEntryVariant.DeleteAll();
    end;

    internal procedure GetDataEntered(): Boolean
    begin
        exit(this.DataEntered);
    end;

    internal procedure CreateItem(): Code[20]
    var
        ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
    begin
        this.TempItemFastEntryItem.Find('=');   // must exist

        exit(ItemFastEntryMgt.CreateItem(TempItemFastEntryItem, Rec, TempItemFastEntryVariant));
    end;

    procedure ClearPage()
    begin
        Rec.Reset();
        Rec.DeleteAll();

        this.TempItemFastEntryVariant.Reset();
        this.TempItemFastEntryVariant.DeleteAll();

        this.DataEntered := false;
    end;

    local procedure GetVariantCount(): Integer
    var
        TempItemFastEntryVariant2: Record "Item Fast Entry Variant" temporary;
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
    begin
        if (Rec."Size Run" = '') or (Rec."Sequence Size from" = 0) or (Rec."Sequence Size to" = 0) then
            exit(0);

        TempItemFastEntryVariant2.Copy(TempItemFastEntryVariant, true);

        TempItemFastEntryVariant2.Reset();
        TempItemFastEntryVariant2.SetRange("Primary Key", Rec."Primary Key");
        TempItemFastEntryVariant2.SetRange("Colour Code", Rec."Colour Code");
        TempItemFastEntryVariant2.SetRange("Size Run", Rec."Size Run");

        if not TempItemFastEntryVariant2.IsEmpty() then begin
            // show only the count of variants that will be created
            TempItemFastEntryVariant2.SetRange("Create Variant", true);
            exit(TempItemFastEntryVariant2.Count());
        end;

        BETFNSizesAssigned.Reset();
        BETFNSizesAssigned.SetRange("Size Run", Rec."Size Run");
        BETFNSizesAssigned.SetRange("Sequence", Rec."Sequence Size from", Rec."Sequence Size to");

        exit(BETFNSizesAssigned.Count());
    end;

    local procedure UpdatePage()
    begin
        if (Rec."Colour Code" = '') or (Rec."Size Run" = '') then
            exit;

        CurrPage.Update();  // update main page
    end;
}