/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407550 "BET FN Dynamic Attribute Assgd"
{
    // [be-commerce]

    Caption = 'Dynamic Attribute Assigned';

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
            begin
                if "Item No." <> '' then begin
                    Item_LT.Get("Item No.");
                    "Item No. 2" := Item_LT."No. 2";
                end else begin
                    "Item No. 2" := '';
                end;
            end;
        }
        field(2; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(3; "Webshop Channel Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Channel Code';
            TableRelation = "BET FN WS Channel".Code;
        }
        field(4; "Dynamic Attribute Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Dynamic Attribute Code';
            NotBlank = true;
            TableRelation = "BET FN Dynamic Attribute";

            trigger OnLookup()
            var
                Item_LT: Record Item;
                DynamicAttribute_LT: Record "BET FN Dynamic Attribute";
                DynamicAttributes_LP: Page "BET FN Dynamic Attributes";
            begin
                Item_LT.Get("Item No.");

                DynamicAttribute_LT.Reset();
                Clear(DynamicAttributes_LP);
                DynamicAttributes_LP.LookupMode := true;
                DynamicAttributes_LP.SetTableView(DynamicAttribute_LT);

                if DynamicAttributes_LP.RunModal() = Action::LookupOK then begin
                    DynamicAttributes_LP.GetRecord(DynamicAttribute_LT);
                    "Dynamic Attribute Code" := DynamicAttribute_LT.Code;
                end;
            end;

            trigger OnValidate()
            var
                DynamicAttribute_LT: Record "BET FN Dynamic Attribute";
            begin
                TestField("Webshop Channel Code");
                if "Dynamic Attribute Code" <> '' then begin
                    DynamicAttribute_LT.Get("Dynamic Attribute Code");
                end;
            end;
        }
        field(5; "Dynamic Attribute Value Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Dynamic Attribute Value Code';
            NotBlank = true;
            TableRelation = "BET FN Dynamic Attribute Value".Code WHERE("Dynamic Attribute Code" = FIELD("Dynamic Attribute Code"));
        }
        field(6; Description; Text[50])
        {

            CalcFormula = Lookup("BET FN Table Translation".Text WHERE("Table ID" = CONST(5407549),
                                                                 Code = FIELD("Dynamic Attribute Code"),
                                                                 "Code 2" = FIELD("Dynamic Attribute Value Code"),
                                                                 "Line Type" = CONST("Table ID"),
                                                                 "Field No." = CONST(3)));
            Caption = 'Description';
            Description = 'FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7; "Dyn. Attribute Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Table Translation".Text WHERE("Table ID" = CONST(5407548),
                                                                 Code = FIELD("Dynamic Attribute Code"),
                                                                 "Line Type" = CONST("Table ID"),
                                                                 "Field No." = CONST(2)));
            Caption = 'Dyn. Attribute Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(8; "Item No. 2"; Code[20])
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
        key(Key1; "Item No.", "Variant Code", "Webshop Channel Code", "Dynamic Attribute Code", "Dynamic Attribute Value Code")
        {
            Clustered = true;
        }
        key(Key2; "Webshop Channel Code", "Dynamic Attribute Code", "Dynamic Attribute Value Code")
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
        TestField("Webshop Channel Code");
        WebshopMgt_GC.SetUpdateItem("Item No.", "Webshop Channel Code");
    end;

    trigger OnModify()
    begin
        WebshopMgt_GC.SetUpdateItem("Item No.", "Webshop Channel Code");
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Renaming is not allowed';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        WebshopMgt_GC: Codeunit "BET FN WS Mgt";

    [Scope('OnPrem')]
    procedure CopyDynamicAttributesToItems(var DynamicAttributeAssigned_PT: Record "BET FN Dynamic Attribute Assgd")
    var
        Item_LT: Record Item;
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
        WebshopItemList_LP: Page "BET FN WS Items";
        CopyPropertiesQst: Label 'Do you want to copy the properties (%2)  for the select items (%1)?\Continue.', Comment = '%1, %2';
        CancelledByUserErr: Label 'Canceled by User.';
        SuccessfullyCopiedMsg: Label 'Successfully copied.';
    begin
        DynamicAttributeAssigned_PT.FindSet();

        Item_LT.Reset();
        Item_LT.SetRange("BET FN WS Item", true);
        Item_LT.SetFilter("No.", '<>%1', DynamicAttributeAssigned_PT."Item No.");

        Clear(WebshopItemList_LP);
        WebshopItemList_LP.SetTableView(Item_LT);
        WebshopItemList_LP.LookupMode(true);

        if WebshopItemList_LP.RunModal() = Action::LookupOK then begin
            WebshopItemList_LP.SetSelectionFilter(Item_LT);
            if not Confirm(CopyPropertiesQst, true, Item_LT.Count(), DynamicAttributeAssigned_PT.Count()) then
                Error(CancelledByUserErr);

            Clear(WebshopMgt_LC);
            WebshopMgt_LC.CopyDynamicAttributeAssignedToItems(Item_LT, DynamicAttributeAssigned_PT);
            Message(SuccessfullyCopiedMsg);
        end;
    end;

    [Scope('OnPrem')]
    procedure CopyDynamicAttributesToChannels(var DynamicAttributeAssigned_PT: Record "BET FN Dynamic Attribute Assgd")
    var
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
        WebshopChannel_LP: Page "BET FN WS Channels";
        CopyPropertiesQst: Label 'Do you want to copy the properties (%2)  for the Channels (%1)?\Continue.', Comment = '%1, %2';
        CancelledByUserErr: Label 'Canceled by User.';
        SuccessfullyCopiedMsg: Label 'Successfully copied.';
        MoreThanOneChannelMarkedErr: Label 'Warning, more than one channel is marked.';
    begin
        DynamicAttributeAssigned_PT.FindSet();

        // Prüfung das nur 1 Channel in Markierung ist!
        DynamicAttributeAssigned_PT.SetFilter("Webshop Channel Code", '<>%1', DynamicAttributeAssigned_PT."Webshop Channel Code");
        if not DynamicAttributeAssigned_PT.IsEmpty() then
            Error(MoreThanOneChannelMarkedErr);
        DynamicAttributeAssigned_PT.SetRange("Webshop Channel Code");

        WebshopChannel_LT.Reset();
        WebshopChannel_LT.SetFilter(Code, '<>%1', DynamicAttributeAssigned_PT."Webshop Channel Code");

        Clear(WebshopChannel_LP);
        WebshopChannel_LP.SetTableView(WebshopChannel_LT);
        WebshopChannel_LP.LookupMode(true);

        if WebshopChannel_LP.RunModal() = Action::LookupOK then begin
            WebshopChannel_LP.SetSelectionFilter(WebshopChannel_LT);
            if not Confirm(CopyPropertiesQst, true, WebshopChannel_LT.Count(), DynamicAttributeAssigned_PT.Count()) then
                Error(CancelledByUserErr);

            Clear(WebshopMgt_LC);
            WebshopMgt_LC.CopyDynamicAttributeAssignedToChannel(WebshopChannel_LT, DynamicAttributeAssigned_PT);
            Message(SuccessfullyCopiedMsg);
        end;
    end;
}

