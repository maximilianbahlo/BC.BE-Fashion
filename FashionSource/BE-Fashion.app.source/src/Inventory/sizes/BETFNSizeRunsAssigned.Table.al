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
    /// ValidateSizeRun.
    /// </summary>
    /// <param name="SizeRunsAssigned_PT">VAR Record "BET FN Size Runs Assigned".</param>
    /// <param name="OnlyLookup_P">Boolean.</param>
    procedure ValidateSizeRun(var SizeRunsAssigned_PT: Record "BET FN Size Runs Assigned"; OnlyLookup_P: Boolean)
    var
        ItemCategorySizeRun_LT: Record "BET FN Item Category Size Run";
        SizeRunsTotal_LT: Record "BET FN Size Runs Total";
        Item_LT: Record Item;
        ItemCategory_LT: Record "Item Category";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        ShowItemCategorySizeRunsAssigned_L: Boolean;
        SizeRunDoesNotExistErr: Label 'Size Run %1 not existing.', Comment = '%1';
        SizeRunNotFoundErr: Label 'Size Run %1 not found.', Comment = '%1';
    begin
        ShowItemCategorySizeRunsAssigned_L := false;

        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Use Master Data Directly" then
            if Item_LT.Get(SizeRunsAssigned_PT."Item No.") then
                if ItemCategory_LT.Get(Item_LT."Item Category Code") then begin
                    ItemCategorySizeRun_LT.Reset();
                    ItemCategorySizeRun_LT.SetRange("Item Category Code", ItemCategory_LT.Code);
                    ShowItemCategorySizeRunsAssigned_L := not ItemCategorySizeRun_LT.IsEmpty();
                end;
        if ShowItemCategorySizeRunsAssigned_L then begin
            if OnlyLookup_P then begin
                ItemCategorySizeRun_LT.Reset();
                ItemCategorySizeRun_LT.FilterGroup(2);
                ItemCategorySizeRun_LT.SetRange("Item Category Code", ItemCategory_LT.Code);
                ItemCategorySizeRun_LT.FilterGroup(0);
                if Page.RunModal(0, ItemCategorySizeRun_LT) = Action::LookupOK then
                    SizeRunsAssigned_PT.Validate("Size Run", ItemCategorySizeRun_LT."Size Run");
            end else begin
                if not ItemCategorySizeRun_LT.Get(ItemCategory_LT.Code, SizeRunsAssigned_PT."Size Run") then
                    Error(SizeRunNotFoundErr, SizeRunsAssigned_PT."Size Run");

                SizeRunsTotal_LT.Get(ItemCategorySizeRun_LT."Size Run");
                SizeRunsAssigned_PT.Description := SizeRunsTotal_LT.Description;
            end;
        end else
            if OnlyLookup_P then begin
                SizeRunsTotal_LT.Reset();
                if Page.RunModal(0, SizeRunsTotal_LT) = Action::LookupOK then
                    SizeRunsAssigned_PT.Validate("Size Run", SizeRunsTotal_LT.Code);
            end else begin
                if not SizeRunsTotal_LT.Get(SizeRunsAssigned_PT."Size Run") then
                    Error(SizeRunDoesNotExistErr, SizeRunsAssigned_PT."Size Run");

                SizeRunsAssigned_PT.Description := SizeRunsTotal_LT.Description;
            end;
    end;
}

