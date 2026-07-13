namespace BeTerna.Fashion.Inventory.ItemFastEntry.Document;

using BeTerna.Fashion.Inventory.ItemFastEntry;
using Microsoft.Inventory.Item;
using Microsoft.Purchases.Vendor;

table 5079431 "Item Fast Entry Colour"
{
    DataClassification = CustomerContent;
    TableType = Temporary;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Caption = 'Item Fast Entry Colour';
    Access = Public;

    fields
    {
        field(1; "Primary Key"; Integer)
        {
            Caption = 'Primary Key';
            Editable = false;
            ToolTip = 'Specifies the unique identifier for the fast entry item.';
        }

        field(2; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            ToolTip = 'Specifies the colour code for the fast entry item.';
            TableRelation = "BET FN Colour".Code;
            NotBlank = true;
            trigger OnValidate()
            var
                ItemFastEntryColourFacade: Codeunit "Item Fast Entry Colour Facade";
            begin
                ItemFastEntryColourFacade.ValidateColourCode(Rec, xRec, CurrFieldNo);
            end;
        }

        field(3; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            ToolTip = 'Specifies the size run for the fast entry item.';
            TableRelation = if ("Use Of Master Data" = const("Extended Master Data")) "BET FN Item Category Size Run"."Size Run" where("Item Category Code" = field("Item Category Code"))
            else
            if ("Use Of Master Data" = const("Master Data")) "BET FN Size Runs Total".Code;
            NotBlank = true;
        }

        field(10; "Size Run Sorting Key"; Integer)
        {
            Caption = 'Size Run Sorting Key';
            ToolTip = 'Specifies the size run sorting key for the fast entry item.';
            MinValue = 0;
        }

        field(11; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            ToolTip = 'Specifies the item category code for the fast entry item.';
            TableRelation = if ("Use Of Master Data" = const("Extended Master Data")) "BET FN Item Category Vendor"."Item Category Code" where("Vendor No." = field("Vendor No."))
            else
            if ("Use Of Master Data" = const("Master Data")) "Item Category".Code;
        }

        field(12; "Size from"; Code[10])
        {
            Caption = 'Size from';
            ToolTip = 'Specifies the starting size in the size run.';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            trigger OnValidate()
            var
                ItemFastEntryColourFacade: Codeunit "Item Fast Entry Colour Facade";
            begin
                ItemFastEntryColourFacade.ValidateSizeFrom(Rec, xRec, CurrFieldNo, this.TempItemFastEntryVariant);
            end;
        }

        field(13; "Sequence Size from"; Integer)
        {
            Caption = 'Sequence Size from';
            ToolTip = 'Specifies the sequence starting size in the size run.';
            Editable = false;
        }

        field(14; "Size to"; Code[10])
        {
            Caption = 'Size to';
            ToolTip = 'Specifies the ending size in the size run.';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));

            trigger OnValidate()
            var
                ItemFastEntryColourFacade: Codeunit "Item Fast Entry Colour Facade";
            begin
                ItemFastEntryColourFacade.ValidateSizeTo(Rec, xRec, CurrFieldNo, this.TempItemFastEntryVariant);
            end;
        }

        field(15; "Sequence Size to"; Integer)
        {
            Caption = 'Sequence Size to';
            ToolTip = 'Specifies the sequence ending size in the size run.';
            Editable = false;
        }

        field(16; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            ToolTip = 'Specifies the vendor number for the fast entry item.';
            TableRelation = Vendor."No.";
            Editable = false;
        }

        field(17; "Vendor Colour Code"; Code[35])
        {
            Caption = 'Vendor Colour Code';
            ToolTip = 'Specifies the vendor colour code for the fast entry item.';
            TableRelation = "BET FN Vendor Colour"."Vendor Colour Code" where("Vendor No." = field("Vendor No."));
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                ItemFastEntryColourFacade: Codeunit "Item Fast Entry Colour Facade";
            begin
                ItemFastEntryColourFacade.ValidateVendorColourCode(Rec, xRec, CurrFieldNo);
            end;

        }
        field(18; "Vendor Colour Description"; Text[50])
        {
            Caption = 'Vendor Colour Description';
            ToolTip = 'Specifies the vendor colour description for the fast entry item.';

            trigger OnValidate()
            var
                ItemFastEntryColourFacade: Codeunit "Item Fast Entry Colour Facade";
            begin
                ItemFastEntryColourFacade.ValidateVendorColourDescription(Rec, xRec, CurrFieldNo);
            end;
        }

        field(19; "Colour Description"; Text[50])
        {
            Caption = 'Colour Description';
            ToolTip = 'Specifies the colour description for the fast entry item.';
            Editable = false;
        }
        field(20; "Use Of Master Data"; Enum "Use Of Master Data")
        {
            Caption = 'Use of Master Data';
            ToolTip = 'Specifies the master data mode used for this fast entry colour.';
        }

    }

    keys
    {
        key(Key1; "Primary Key", "Colour Code", "Size Run")
        {
            Clustered = true;
        }

        key(Key2; "Primary Key", "Colour Code", "Size Run Sorting Key")
        {
        }
    }

    var
        TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary;

    trigger OnInsert()
    var
        ItemFastEntryColourFacade: Codeunit "Item Fast Entry Colour Facade";
    begin
        ItemFastEntryColourFacade.OnInsert(Rec);
    end;

    trigger OnRename()
    var
        RenameIsNotAllowedErr: Label 'Renaming this record is not allowed.';
    begin
        Error(RenameIsNotAllowedErr);
    end;

    trigger OnDelete()
    var
        ItemFastEntryColourFacade: Codeunit "Item Fast Entry Colour Facade";
    begin
        ItemFastEntryColourFacade.OnDelete(Rec, TempItemFastEntryVariant);
    end;

    procedure FindNextSizeRunSortingKey(): Integer
    var
        TempItemFastEntryColour: Record "Item Fast Entry Colour" temporary;
    begin
        TempItemFastEntryColour.Copy(Rec, true);

        TempItemFastEntryColour.Reset();
        TempItemFastEntryColour.SetCurrentKey("Primary Key", "Colour Code", "Size Run Sorting Key");
        TempItemFastEntryColour.SetRange("Primary Key", Rec."Primary Key");
        TempItemFastEntryColour.SetRange("Colour Code", Rec."Colour Code");
        TempItemFastEntryColour.SetFilter("Size Run", '<>%1', TempItemFastEntryColour."Size Run");

        if TempItemFastEntryColour.FindLast() then
            exit(TempItemFastEntryColour."Size Run Sorting Key" + 10);

        exit(10);
    end;

    [Obsolete('Use SetItemFastEntryVariantsEx instead.', '28.2')]
    procedure SetItemFastEntryVariants(TempItemFastEntryVariant2: Record "Item Fast Entry Variant" temporary)
    begin
        this.TempItemFastEntryVariant.Copy(TempItemFastEntryVariant2, true);
    end;

    procedure SetItemFastEntryVariantsEx(var TempItemFastEntryVariant2: Record "Item Fast Entry Variant" temporary)
    begin
        this.TempItemFastEntryVariant.Copy(TempItemFastEntryVariant2, true);
    end;

    [Obsolete('Use GetItemFastEntryVariantsEx instead.', '28.2')]
    procedure GetItemFastEntryVariants(TempItemFastEntryVariant2: Record "Item Fast Entry Variant" temporary)
    begin
        TempItemFastEntryVariant2.Copy(this.TempItemFastEntryVariant, true);
    end;

    procedure GetItemFastEntryVariantsEx(var TempItemFastEntryVariant2: Record "Item Fast Entry Variant" temporary)
    begin
        TempItemFastEntryVariant2.Copy(this.TempItemFastEntryVariant, true);
    end;

}