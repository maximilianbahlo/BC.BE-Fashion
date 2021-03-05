/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407553 "BET FN Free Text Attr Assgd"
{
    // [be-commerce]

    Caption = 'Free Text Attribute Assigned';
    DataCaptionFields = "Item No.", "Free Text Attribute Code";

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            NotBlank = true;
            TableRelation = Item."No.";

            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                if "Item No." <> '' then begin
                    Item_LT.Get("Item No.");
                    "Item No. 2" := Item_LT."No. 2";
                end else begin
                    "Item No. 2" := '';
                end;
            end;
        }
        field(2; "Webshop Channel Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Channel Code';
            TableRelation = "BET FN WS Channel".Code;
        }
        field(3; "Free Text Attribute Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Free Text Attribute Code';
            NotBlank = true;
            TableRelation = "BET FN Free Text Attribute".Code;

            trigger OnLookup()
            var
                FreeTextAttribute_LT: Record "BET FN Free Text Attribute";
                FreeTextAttributes_LP: Page "BET FN Free Text Attributes";
            begin
                FreeTextAttribute_LT.Reset();

                Clear(FreeTextAttributes_LP);
                FreeTextAttributes_LP.LookupMode := true;
                FreeTextAttributes_LP.SetTableView(FreeTextAttribute_LT);

                if FreeTextAttributes_LP.RunModal() = Action::LookupOK then begin
                    FreeTextAttributes_LP.GetRecord(FreeTextAttribute_LT);
                    Validate("Free Text Attribute Code", FreeTextAttribute_LT.Code);
                end;
            end;

            trigger OnValidate()
            var
                FreeTextAttribute_LT: Record "BET FN Free Text Attribute";
            begin
                TestField("Webshop Channel Code");
                if "Free Text Attribute Code" <> '' then begin
                    FreeTextAttribute_LT.Get("Free Text Attribute Code");
                    if "Sort Order" = 0 then begin
                        "Sort Order" := FreeTextAttribute_LT."Sort Order";
                    end;
                end;
            end;
        }
        field(5; "Sort Order"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Sort Order';
        }
        field(6; "Free Text Attribute Descr."; Text[100])
        {

            CalcFormula = Lookup("BET FN Table Translation".Text WHERE("Table ID" = CONST(5407552),
                                                                 Code = FIELD("Free Text Attribute Code"),
                                                                 "Language Code" = FIELD("Language Filter"),
                                                                 "Line Type" = CONST("Table ID")));
            Caption = 'Free Text Attribute Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7; "Free Text"; Text[250])
        {

            CalcFormula = Lookup("BET FN Table Translation".Text WHERE("Table ID" = CONST(5407553),
                                                                 Code = FIELD("Item No."),
                                                                 "Code 2" = FIELD("Webshop Channel Code"),
                                                                 "Code 3" = FIELD("Free Text Attribute Code"),
                                                                 "Language Code" = FIELD("Language Filter"),
                                                                 "Line Type" = CONST("Table ID"),
                                                                 "Field No." = CONST(7)));
            Caption = 'Free Text';
            Editable = false;
            FieldClass = FlowField;
        }
        field(8; "Language Filter"; Code[10])
        {

            Caption = 'Language Filter';
            FieldClass = FlowFilter;
            TableRelation = Language.Code;
            ValidateTableRelation = false;
        }
        field(9; "Item No. 2"; Code[20])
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
                if Page.RunModal(0, Item_LT) = Action::LookupOK then begin
                    Validate("Item No. 2", Item_LT."No. 2");
                end;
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
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then begin
                        Validate("Item No.", Item_LT."No.");
                    end else
                        Error(NoIsNotUniqueErr);
                end;
            end;
        }
    }

    keys
    {
        key(Key1; "Item No.", "Webshop Channel Code", "Free Text Attribute Code")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", "Sort Order")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
    begin
        WebshopTextMgt_LC.DeleteWebshopDescriptions(Database::"BET FN Free Text Attr Assgd",
                                                    "Item No.",
                                                    "Webshop Channel Code",
                                                    "Free Text Attribute Code",
                                                    '');

        WebshopMgt_GC.SetUpdateItem("Item No.", "Webshop Channel Code");
    end;

    trigger OnInsert()
    begin
        TestField("Item No.");
        TestField("Webshop Channel Code");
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
    procedure CopyFreeTextAttributeToItems(var FreeTextAttributeAssigned_PT: Record "BET FN Free Text Attr Assgd")
    var
        Item_LT: Record Item;
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
        WebshopItemList_LP: Page "BET FN WS Items";
        CopyPropertiesQst: Label 'Do you want to copy the properties (%2)  for the select items (%1)?\Continue.', Comment = '%1, %2';
        CancelledByUserErr: Label 'Canceled by User.';
        SuccessfullyCopiedMsg: Label 'Successful copied.';
    begin
        FreeTextAttributeAssigned_PT.FindSet();

        Item_LT.Reset();
        Item_LT.SetRange("BET FN WS Item", true);
        Item_LT.SetFilter("No.", '<>%1', FreeTextAttributeAssigned_PT."Item No.");

        Clear(WebshopItemList_LP);
        WebshopItemList_LP.SetTableView(Item_LT);
        WebshopItemList_LP.LookupMode(true);

        if WebshopItemList_LP.RunModal() = Action::LookupOK then begin
            WebshopItemList_LP.SetSelectionFilter(Item_LT);
            if not Confirm(CopyPropertiesQst, true, Item_LT.Count(), FreeTextAttributeAssigned_PT.Count()) then
                Error(CancelledByUserErr);

            Clear(WebshopMgt_LC);
            WebshopMgt_LC.CopyFreeTextAttributeAssignedToItems(Item_LT, FreeTextAttributeAssigned_PT);
            Message(SuccessfullyCopiedMsg);
        end;
    end;

    [Scope('OnPrem')]
    procedure CopyFreeTextAttributeToChannels(var FreeTextAttributeAssigned_PT: Record "BET FN Free Text Attr Assgd")
    var
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
        WebshopChannel_LP: Page "BET FN WS Channels";
        CopyPropertiesQst: Label 'Do you want to copy the properties (%2)  for the select Channels (%1)?\Continue.', Comment = '%1, %2';
        CancelledByUserErr: Label 'Canceled by User.';
        SuccessfullyCopiedMsg: Label 'Successful copied.';
        MoreThanOneChannelMarkedErr: Label 'Warning, more than one channel is marked.';
    begin
        FreeTextAttributeAssigned_PT.FindSet();

        // Prüfung das nur 1 Channel in Markierung ist!
        FreeTextAttributeAssigned_PT.SetFilter("Webshop Channel Code", '<>%1', FreeTextAttributeAssigned_PT."Webshop Channel Code");
        if not FreeTextAttributeAssigned_PT.IsEmpty() then
            Error(MoreThanOneChannelMarkedErr);
        FreeTextAttributeAssigned_PT.SetRange("Webshop Channel Code");

        WebshopChannel_LT.Reset();
        WebshopChannel_LT.SetFilter(Code, '<>%1', FreeTextAttributeAssigned_PT."Webshop Channel Code");

        Clear(WebshopChannel_LP);
        WebshopChannel_LP.SetTableView(WebshopChannel_LT);
        WebshopChannel_LP.LookupMode(true);

        if WebshopChannel_LP.RunModal() = Action::LookupOK then begin
            WebshopChannel_LP.SetSelectionFilter(WebshopChannel_LT);
            if not Confirm(CopyPropertiesQst, true, WebshopChannel_LT.Count(), FreeTextAttributeAssigned_PT.Count()) then
                Error(CancelledByUserErr);

            Clear(WebshopMgt_LC);
            WebshopMgt_LC.CopyFreeTextAttributeAssignedToChannel(WebshopChannel_LT, FreeTextAttributeAssigned_PT);
            Message(SuccessfullyCopiedMsg);
        end;
    end;
}

