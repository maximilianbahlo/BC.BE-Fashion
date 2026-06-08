/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079206 "BET FN Size Runs Assigned"
{
    //                       Key Item No.,Size Run Group Sequence angelegt
    // 
    //                       Wenn der Artikelkategorie Größengänge zugeordnet sind, dann diese verwenden, andernfalls alle Größengänge anzeigen

    Caption = 'Size Runs Assigned';
    DataCaptionFields = "Item No.", "Size Run";
    DrillDownPageId = "BET FN Assigned Size Runs";
    LookupPageId = "BET FN Assigned Size Runs";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Item Category Size Run" = r,
        tabledata "BET FN Size Runs Total" = r,
        tabledata "Item" = r,
        tabledata "Item Category" = r;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(2; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            NotBlank = true;
            TableRelation = "BET FN Size Runs Total";
            ToolTip = 'Specifies the Size Run.';
            trigger OnLookup()
            begin
                ValidateSizeRun(Rec, true);
            end;

            trigger OnValidate()
            begin
                ValidateSizeRun(Rec, false);
            end;
        }
        field(3; Description; Text[30])
        {
            Caption = 'Description';
        }
        field(4; "Size Run Group"; Code[10])
        {

            CalcFormula = lookup("BET FN Size Runs Total"."Size Run Group" where(Code = field("Size Run")));
            Caption = 'Size Run Group';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Size Run Group of the selected Size Run. Size Runs in the same group share the same size structure and can be checked and processed together.';
        }
        field(5; "Size Run Group Sequence"; Integer)
        {
            Caption = 'Size Run Group Sequence';
            MinValue = 0;
            ToolTip = 'Specifies the order in which the assigned Size Run is processed or shown within the item and its Size Run Group.';
        }
    }

    keys
    {
        key(Key1; "Size Run", "Item No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", "Size Run")
        {
            MaintainSiftIndex = false;
        }
        key(Key3; "Item No.", "Size Run Group Sequence")
        {
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        FashCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
        RecRefToCheck_LTR: RecordRef;
    begin
        RecRefToCheck_LTR.GetTable(Rec);
        FashCheckMgt_LC.CheckDelete(RecRefToCheck_LTR);
    end;

    trigger OnInsert()
    var
        Item_LT: Record Item;
        SizeRunAllocationErr: Label 'It is not allowed to allocate a Size Run to a Default Item.';
    begin
        Item_LT.Get("Item No.");
        if Item_LT."BET FN Ident Nos Type Enum" = Item_LT."BET FN Ident Nos Type Enum"::Default then
            Error(SizeRunAllocationErr);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    /// <summary>
    /// Validates or looks up a Size Run for the assigned item based on the configured master data usage mode.
    /// </summary>
    /// <param name="BETFNSizeRunsAssigned">The Size Runs Assigned record to validate or update.</param>
    /// <param name="OnlyLookup">If true, opens lookup logic only; otherwise validates and sets description.</param>
    procedure ValidateSizeRun(var BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned"; OnlyLookup: Boolean)
    var
        ItemCategorySizeRun: Record "BET FN Item Category Size Run";
        SizeRunsTotal: Record "BET FN Size Runs Total";
        InventorySetup: Record "Inventory Setup";
        Item: Record Item;
        ItemCategory: Record "Item Category";
        SizeRunDoesNotExistErr: Label 'Size Run %1 not existing.', Comment = '%1';
        SizeRunNotFoundErr: Label 'Size Run %1 not found.', Comment = '%1';
    begin
        InventorySetup.Get();
        case InventorySetup."BET FN Use Of Master Data" of
            InventorySetup."BET FN Use Of Master Data"::"Extended Master Data":
                if Item.Get(BETFNSizeRunsAssigned."Item No.") then
                    if ItemCategory.Get(Item."Item Category Code") then
                        if OnlyLookup then begin
                            ItemCategorySizeRun.Reset();
                            ItemCategorySizeRun.FilterGroup(2);
                            ItemCategorySizeRun.SetRange("Item Category Code", ItemCategory.Code);
                            ItemCategorySizeRun.FilterGroup(0);
                            if Page.RunModal(0, ItemCategorySizeRun) = Action::LookupOK then
                                BETFNSizeRunsAssigned.Validate("Size Run", ItemCategorySizeRun."Size Run");
                        end else begin
                            if not ItemCategorySizeRun.Get(ItemCategory.Code, BETFNSizeRunsAssigned."Size Run") then
                                Error(SizeRunNotFoundErr, BETFNSizeRunsAssigned."Size Run");

                            SizeRunsTotal.Get(ItemCategorySizeRun."Size Run");
                            BETFNSizeRunsAssigned.Description := SizeRunsTotal.Description;
                        end;
            InventorySetup."BET FN Use Of Master Data"::"Master Data":
                if OnlyLookup then begin
                    SizeRunsTotal.Reset();
                    if Page.RunModal(0, SizeRunsTotal) = Action::LookupOK then
                        BETFNSizeRunsAssigned.Validate("Size Run", SizeRunsTotal.Code);
                end else begin
                    if not SizeRunsTotal.Get(BETFNSizeRunsAssigned."Size Run") then
                        Error(SizeRunDoesNotExistErr, BETFNSizeRunsAssigned."Size Run");

                    BETFNSizeRunsAssigned.Description := SizeRunsTotal.Description;
                end;
            else
                OnValidateSizeRun_OnCaseElse(BETFNSizeRunsAssigned, OnlyLookup);
        end;
    end;


    /// <summary>
    /// Provides an extension point for custom Size Run validation behavior when no standard case applies.
    /// </summary>
    /// <param name="BETFNSizeRunsAssigned">The Size Runs Assigned record passed to subscribers for custom handling.</param>
    /// <param name="OnlyLookup">Indicates whether the call originates from lookup-only behavior.</param>
    [IntegrationEvent(false, false)]
    internal procedure OnValidateSizeRun_OnCaseElse(var BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned"; OnlyLookup: Boolean)
    begin

    end;

}

