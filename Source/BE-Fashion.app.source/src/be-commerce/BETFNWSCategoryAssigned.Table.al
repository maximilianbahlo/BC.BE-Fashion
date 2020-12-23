/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407547 "BET FN WS Category Assigned"
{
    // [be-commerce]
    // BEDAV SF 16.02.16 FF Description angepasst--> Field No.
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code

    Caption = 'Webshop Category Assigned';
    DrillDownPageID = "BET FN WS Category Assigned";
    LookupPageID = "BET FN WS Category Assigned";

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                ItemCategory_LT: Record "Item Category";
                MainWaregroup_LT: Record "BET FN Main Waregroup";
            begin
                if "Item No." <> '' then begin
                    Item_LT.Get("Item No.");
                    "Item Category" := Item_LT."Item Category Code";
                    "Main Waregroup" := Item_LT."BET FN Main Waregroup";
                    "Item No. 2" := Item_LT."No. 2";
                    if ItemCategory_LT.Get(Item_LT."Item Category Code") then
                        "Item Category Description" := ItemCategory_LT.Description
                    else
                        "Item Category Description" := '';

                    if MainWaregroup_LT.Get(Item_LT."BET FN Main Waregroup") then
                        "Main Waregroup Description" := MainWaregroup_LT.Description
                    else
                        "Main Waregroup Description" := '';
                end else
                    "Item No. 2" := '';
            end;
        }
        field(2; "Webshop Channel Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Channel Code';
            TableRelation = "BET FN WS Channel".Code;
        }
        field(3; "Webshop Category Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Category Code';
            NotBlank = true;
            TableRelation = "BET FN WS Category".Code;

            trigger OnLookup()
            var
                WebshopCategory_LT: Record "BET FN WS Category";
                WebshopCategories_LP: Page "BET FN WS Categories";
            begin
                WebshopCategory_LT.Reset();

                Clear(WebshopCategories_LP);
                WebshopCategories_LP.SetTableView(WebshopCategory_LT);

                WebshopCategories_LP.LookupMode := true;

                if WebshopCategories_LP.RunModal() <> Action::LookupOK then
                    exit;

                WebshopCategories_LP.GetRecord(WebshopCategory_LT);

                "Webshop Channel Code" := WebshopCategory_LT."Webshop Channel Code";
                Validate("Webshop Category Code", WebshopCategory_LT.Code);
            end;

            trigger OnValidate()
            var
                WebshopCategory_LT: Record "BET FN WS Category";
            begin
                "Webshop Category Path" := '';
                TestField("Webshop Channel Code");
                WebshopCategory_LT.Get("Webshop Channel Code", "Webshop Category Code");
                "Webshop Category Path" := WebshopCategory_LT.Path;
                CheckExistsMainCategory(Rec);
            end;
        }
        field(6; "Main Category"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Main Category';

            trigger OnValidate()
            var
                WebshopCategoryAssigned_LT: Record "BET FN WS Category Assigned";
            begin
                if "Main Category" then begin
                    WebshopCategoryAssigned_LT.Reset();
                    WebshopCategoryAssigned_LT.SetRange("Item No.", "Item No.");
                    WebshopCategoryAssigned_LT.SetFilter("Webshop Category Code", '<>%1', "Webshop Category Code");
                    WebshopCategoryAssigned_LT.SetRange("Webshop Channel Code", "Webshop Channel Code");
                    WebshopCategoryAssigned_LT.SetRange("Main Category", true);
                    if WebshopCategoryAssigned_LT.FindFirst() then
                        WebshopCategoryAssigned_LT.TestField("Main Category", false);
                end;
            end;
        }
        field(7; "Item Description"; Text[100])
        {

            CalcFormula = Lookup(Item.Description WHERE("No." = FIELD("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(20; "Webshop Category Path"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Path';
            Editable = false;
        }
        field(21; "Item Category"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(22; "Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main WareGroup';
            TableRelation = "BET FN Main Waregroup";
        }
        field(23; "Item Category Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Description';
        }
        field(24; "Main Waregroup Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup Description';
        }
        field(27; Description; Text[50])
        {

            CalcFormula = Lookup("BET FN Table Translation".Text WHERE("Table ID" = CONST(5407546),
                                                                 Code = FIELD("Webshop Channel Code"),
                                                                 "Code 2" = FIELD("Webshop Category Code"),
                                                                 "Line Type" = CONST("Table ID")));
            Caption = 'Description';
            Description = 'Flow';
            Editable = false;
            FieldClass = FlowField;
        }
        field(28; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                Item_LT.Reset();
                if "Item No." <> '' then
                    Item_LT.Get("Item No.");

                if Page.RunModal(0, Item_LT) = Action::LookupOK then
                    Validate("Item No. 2", Item_LT."No. 2");
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                if "Item No. 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "Item No. 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                        Validate("Item No.", Item_LT."No.")
                    else
                        Error(NoIsNotUniqueErr);
                end;
            end;
        }
    }

    keys
    {
        key(Key1; "Item No.", "Webshop Channel Code", "Webshop Category Code")
        {
            Clustered = true;
        }
        key(Key2; "Webshop Channel Code", "Webshop Category Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        WebshopMgt_GC.SetUpdateItem("Item No.", "Webshop Channel Code");
    end;

    trigger OnInsert()
    begin
        TestField("Item No.");
        WebshopMgt_GC.SetUpdateItem("Item No.", "Webshop Channel Code");
    end;

    trigger OnModify()
    begin
        WebshopMgt_GC.SetUpdateItem("Item No.", "Webshop Channel Code");
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Renaming is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        WebshopMgt_GC: Codeunit "BET FN WS Mgt";

    [Scope('OnPrem')]
    procedure CreateDefaultStoreCategories(var WebshopCategoryAssigned_PT: Record "BET FN WS Category Assigned"; Mode_P: Option New,Move,Delete,Main)
    var
        WebshopCategoryAssigned_LT: Record "BET FN WS Category Assigned";
        WebshopCategory_LT: Record "BET FN WS Category";
        DeletingEntriesQst: Label 'Deleting %1 entries. Continue?', Comment = '%1';
        SettingEntriesQst: Label 'Setting %1 for %2 entries. Continue?', Comment = '%1, %2';
    begin
        if WebshopCategoryAssigned_PT.IsEmpty() then
            exit;

        case true of
            Mode_P in [Mode_P::New, Mode_P::Move]:
                if Page.RunModal(0, WebshopCategory_LT) <> Action::LookupOK then
                    exit;
            Mode_P = Mode_P::Delete:
                if not Confirm(DeletingEntriesQst, false, WebshopCategoryAssigned_PT.Count()) then
                    exit;
            Mode_P = Mode_P::Main:
                if not Confirm(SettingEntriesQst, false, WebshopCategoryAssigned_PT.FieldCaption("Main Category"), WebshopCategoryAssigned_PT.Count()) then
                    exit;
        end;

        if WebshopCategoryAssigned_PT.FindSet(true, false) then
            repeat
                if Mode_P in [Mode_P::New, Mode_P::Move] then begin
                    WebshopCategoryAssigned_LT.Init();
                    WebshopCategoryAssigned_LT.Validate("Item No.", WebshopCategoryAssigned_PT."Item No.");
                    WebshopCategoryAssigned_LT."Webshop Channel Code" := WebshopCategory_LT."Webshop Channel Code";
                    WebshopCategoryAssigned_LT.Validate("Webshop Category Code", WebshopCategory_LT.Code);

                    if Mode_P = Mode_P::Move then begin
                        WebshopCategoryAssigned_LT."Main Category" := WebshopCategoryAssigned_PT."Main Category";

                        if WebshopCategoryAssigned_LT."Main Category" then
                            WebshopCategory_LT.TestField(Active);
                    end;

                    if WebshopCategoryAssigned_LT.Insert(true) then;
                end;

                case Mode_P of
                    Mode_P::Move:
                        WebshopCategoryAssigned_PT.Delete(true);
                    Mode_P::Delete:
                        begin
                            WebshopCategoryAssigned_PT.TestField("Main Category", false);
                            WebshopCategoryAssigned_PT.Delete(true);
                        end;
                    Mode_P::Main:
                        begin
                            WebshopCategoryAssigned_PT."Main Category" := true;
                            WebshopCategoryAssigned_PT.Modify(true);

                            WebshopCategoryAssigned_LT.Reset();
                            WebshopCategoryAssigned_LT.SetRange("Item No.", WebshopCategoryAssigned_PT."Item No.");
                            WebshopCategoryAssigned_LT.SetRange("Webshop Channel Code", WebshopCategoryAssigned_PT."Webshop Channel Code");
                            WebshopCategoryAssigned_LT.SetFilter("Webshop Category Code", '<>%1', WebshopCategoryAssigned_PT."Webshop Category Code");
                            WebshopCategoryAssigned_LT.ModifyAll("Main Category", false, true);
                        end;
                end;
            until WebshopCategoryAssigned_PT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CopyCategeorieToItems(var WebshopCategoryAssigned_PT: Record "BET FN WS Category Assigned")
    var
        Item_LT: Record Item;
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
        WebshopItemList_LP: Page "BET FN WS Item List";
        CopyPropertiesQst: Label 'Do you want to copy the properties (%2)  for the select items (%1)?\Continue.', Comment = '%1, %2';
        CancelledByUserErr: Label 'Canceled by User.';
        SuccessfullyCopiedMsg: Label 'Successful copied.';
    begin
        WebshopCategoryAssigned_PT.FindSet();

        Item_LT.Reset();
        Item_LT.SetRange("BET FN WS Item", true);
        Item_LT.SetFilter("No.", '<>%1', WebshopCategoryAssigned_PT."Item No.");

        Clear(WebshopItemList_LP);
        WebshopItemList_LP.SetTableView(Item_LT);
        WebshopItemList_LP.LookupMode(true);

        if WebshopItemList_LP.RunModal() = Action::LookupOK then begin
            WebshopItemList_LP.SetSelectionFilter(Item_LT);
            if not Confirm(CopyPropertiesQst, true, Item_LT.Count(), WebshopCategoryAssigned_PT.Count()) then
                Error(CancelledByUserErr);

            Clear(WebshopMgt_LC);
            WebshopMgt_LC.CopyWebshopCategoriesAssignedToItems(Item_LT, WebshopCategoryAssigned_PT);
            Message(SuccessfullyCopiedMsg);
        end;
    end;

    local procedure CheckExistsMainCategory(var WebshopCategoryAssigned_PT: Record "BET FN WS Category Assigned")
    var
        WebshopCategoryAssigned_LT: Record "BET FN WS Category Assigned";
    begin
        WebshopCategoryAssigned_LT.Reset();
        WebshopCategoryAssigned_LT.SetRange("Webshop Channel Code", WebshopCategoryAssigned_PT."Webshop Channel Code");
        WebshopCategoryAssigned_LT.SetRange("Item No.", WebshopCategoryAssigned_PT."Item No.");
        WebshopCategoryAssigned_LT.SetRange("Main Category", true);
        if WebshopCategoryAssigned_LT.IsEmpty() then
            WebshopCategoryAssigned_PT."Main Category" := true;
    end;
}

