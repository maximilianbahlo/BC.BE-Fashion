/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407554 "BET FN Cross Selling Item"
{
    // [be-commerce]
    // BEDAV USC 20.10.15 + 29.10.15 Anpassungen an neues Farbdatenmodell

    Caption = 'Cross Selling Item';

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            NotBlank = true;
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
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(10; "Webshop Channel Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Channel Code';
            NotBlank = true;
            TableRelation = "BET FN WS Channel".Code;
        }
        field(11; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            OptionCaption = 'Item,Colour,Size,Item Variant';
            OptionMembers = Item,Colour,Size,"Item Variant";
        }
        field(12; "Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 20.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            begin
                VerifyFashionAttributes(Rec, FieldNo("Colour Code"));
            end;
        }
        field(13; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            begin
                VerifyFashionAttributes(Rec, FieldNo("Size Run"));
            end;
        }
        field(14; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));

            trigger OnValidate()
            begin
                VerifyFashionAttributes(Rec, FieldNo(Size));
            end;
        }
        field(15; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            begin
                VerifyFashionAttributes(Rec, FieldNo("Variant Code"));
            end;
        }
        field(16; "Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Description = 'BEDAV USC 20.10.15 Text30 => Text50';
            Editable = false;
        }
        field(17; "Item No. 2"; Code[20])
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
        field(20; "Cross Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Cross Item No.';
            TableRelation = Item."No.";

            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                if "Cross Item No." <> '' then begin
                    Item_LT.Get("Cross Item No.");
                    "Cross Item No. 2" := Item_LT."No. 2";
                end else begin
                    "Cross Item No. 2" := '';
                end;
            end;
        }
        field(21; "Cross Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Cross Colour Code';
            Description = 'BEDAV USC 20.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Cross Item No."));

            trigger OnValidate()
            begin
                VerifyFashionAttributes(Rec, FieldNo("Cross Colour Code"));
            end;
        }
        field(22; "Cross Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cross Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Cross Item No."));

            trigger OnValidate()
            begin
                VerifyFashionAttributes(Rec, FieldNo("Cross Size Run"));
            end;
        }
        field(23; "Cross Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cross Size';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Cross Size Run"));

            trigger OnValidate()
            begin
                VerifyFashionAttributes(Rec, FieldNo("Cross Size"));
            end;
        }
        field(24; "Cross Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cross Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Cross Item No."));

            trigger OnValidate()
            begin
                VerifyFashionAttributes(Rec, FieldNo("Cross Variant Code"));
            end;
        }
        field(25; "Cross Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Cross Item No. 2';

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
                if "Cross Item No. 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "Cross Item No. 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then begin
                        Validate("Cross Item No.", Item_LT."No.");
                    end else
                        Error(NoIsNotUniqueErr);
                end;
            end;
        }
        field(1000; "Cross Item Description"; Text[100])
        {

            CalcFormula = Lookup(Item.Description WHERE("No." = FIELD("Cross Item No.")));
            Caption = 'Cross Item Description';
            Description = 'Flow';
            Editable = false;
            FieldClass = FlowField;
        }
        field(1001; "Cross Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Cross Colour Description';
            Description = 'BEDAV USC 20.10.15 Text30 => Text50';
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Item No.", "Line No.")
        {
            Clustered = true;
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
    procedure VerifyFashionAttributes(var CrossSellingItem_PT: Record "BET FN Cross Selling Item"; CalledByFieldNo_P: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
    begin
        case true of
            CalledByFieldNo_P in [CrossSellingItem_PT.FieldNo("Variant Code")]:
                begin
                    if CrossSellingItem_PT."Variant Code" <> '' then begin
                        ItemVariant_LT.Get(CrossSellingItem_PT."Item No.", CrossSellingItem_PT."Variant Code");
                        CrossSellingItem_PT."Size Run" := ItemVariant_LT."BET FN Size Run";
                        CrossSellingItem_PT.Size := ItemVariant_LT."BET FN Size";
                        CrossSellingItem_PT."Colour Code" := ItemVariant_LT."BET FN Colour";
                        //SalesLine_PT.Validate("Size Run");
                        //SalesLine_PT.Validate(Size);
                        //SalesLine_PT.Validate(Colour);
                    end else begin
                        CrossSellingItem_PT.Validate("Size Run", '');
                        CrossSellingItem_PT.Validate(Size, '');
                        CrossSellingItem_PT.Validate("Colour Code", '');
                    end;
                end;
            (CalledByFieldNo_P = CrossSellingItem_PT.FieldNo("Size Run")) or
            (CalledByFieldNo_P = CrossSellingItem_PT.FieldNo(Size)) or
            (CalledByFieldNo_P = CrossSellingItem_PT.FieldNo("Colour Code")):
                begin
                    if (CrossSellingItem_PT."Size Run" <> '') and (CrossSellingItem_PT.Size <> '') and (CrossSellingItem_PT."Colour Code" <> '') then begin
                        GetItemVariant(ItemVariant_LT, CrossSellingItem_PT."Item No.", CrossSellingItem_PT."Size Run", CrossSellingItem_PT.Size,
                          CrossSellingItem_PT."Colour Code", true);
                        if ItemVariant_LT.Code <> CrossSellingItem_PT."Variant Code" then
                            CrossSellingItem_PT.Validate("Variant Code", ItemVariant_LT.Code);
                    end else
                        if CrossSellingItem_PT."Variant Code" <> '' then
                            CrossSellingItem_PT.Validate("Variant Code", '');

                    if CalledByFieldNo_P = CrossSellingItem_PT.FieldNo("Colour Code") then begin
                        if CrossSellingItem_PT."Colour Code" <> '' then begin
                            ColoursAssigned_LT.Get(CrossSellingItem_PT."Item No.", CrossSellingItem_PT."Colour Code");
                            CrossSellingItem_PT."Colour Description" := ColoursAssigned_LT."Colour Description";
                        end else begin
                            CrossSellingItem_PT."Colour Description" := '';
                        end;
                    end;
                end;

            // Cross ...
            CalledByFieldNo_P in [CrossSellingItem_PT.FieldNo("Cross Variant Code")]:
                begin
                    if CrossSellingItem_PT."Cross Variant Code" <> '' then begin
                        ItemVariant_LT.Get(CrossSellingItem_PT."Cross Item No.", CrossSellingItem_PT."Cross Variant Code");
                        CrossSellingItem_PT."Cross Size Run" := ItemVariant_LT."BET FN Size Run";
                        CrossSellingItem_PT."Cross Size" := ItemVariant_LT."BET FN Size";
                        CrossSellingItem_PT."Cross Colour Code" := ItemVariant_LT."BET FN Colour";
                        //CrossSellingItem_PT.Validate("Cross Size Run");
                        //CrossSellingItem_PT.Validate("Cross Size");
                        //CrossSellingItem_PT.Validate("Cross Colour Code");
                    end else begin
                        CrossSellingItem_PT.Validate("Cross Size Run", '');
                        CrossSellingItem_PT.Validate("Cross Size", '');
                        CrossSellingItem_PT.Validate("Cross Colour Code", '');
                    end;
                end;
            (CalledByFieldNo_P = CrossSellingItem_PT.FieldNo("Cross Size Run")) or
            (CalledByFieldNo_P = CrossSellingItem_PT.FieldNo("Cross Size")) or
            (CalledByFieldNo_P = CrossSellingItem_PT.FieldNo("Cross Colour Code")):
                begin
                    if (CrossSellingItem_PT."Cross Size Run" <> '') and (CrossSellingItem_PT."Cross Size" <> '') and (CrossSellingItem_PT."Cross Colour Code" <> '') then begin
                        GetItemVariant(ItemVariant_LT, CrossSellingItem_PT."Cross Item No.", CrossSellingItem_PT."Cross Size Run", CrossSellingItem_PT."Cross Size",
                          CrossSellingItem_PT."Cross Colour Code", true);
                        if ItemVariant_LT.Code <> CrossSellingItem_PT."Cross Variant Code" then
                            CrossSellingItem_PT.Validate("Cross Variant Code", ItemVariant_LT.Code);
                    end else
                        if CrossSellingItem_PT."Cross Variant Code" <> '' then
                            CrossSellingItem_PT.Validate("Cross Variant Code", '');

                    if CalledByFieldNo_P = CrossSellingItem_PT.FieldNo("Cross Colour Code") then begin
                        if CrossSellingItem_PT."Cross Colour Code" <> '' then begin
                            ColoursAssigned_LT.Get(CrossSellingItem_PT."Cross Item No.", CrossSellingItem_PT."Cross Colour Code");
                            CrossSellingItem_PT."Cross Colour Description" := ColoursAssigned_LT."Colour Description";
                        end else begin
                            CrossSellingItem_PT."Cross Colour Description" := '';
                        end;
                    end;
                end;
        // ... Cross
        end;
    end;

    [Scope('OnPrem')]
    procedure GetItemVariant(var ItemVariant_PT: Record "Item Variant"; ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColourCode_P: Code[35]; ThrowError_P: Boolean): Boolean
    var
        ThereAreMultipleVariantsErr: Label 'There are multiple variants for %1 %2, %3 %4, %5 %6, %7 %8.', Comment = '%1, %2, %3, %4, %5, %6, %7, %8';
    begin
        // BEDAV USC 29.10.15 ColourCode_P Code 10=>Code35
        ItemVariant_PT.Reset();
        ItemVariant_PT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        ItemVariant_PT.SetRange("Item No.", ItemNo_P);
        ItemVariant_PT.SetRange("BET FN Size Run", SizeRunCode_P);
        ItemVariant_PT.SetRange("BET FN Size", SizeCode_P);
        ItemVariant_PT.SetRange("BET FN Colour", ColourCode_P);
        if ThrowError_P then begin
            ItemVariant_PT.FindFirst();
            if ItemVariant_PT.Next() <> 0 then
                Error(ThereAreMultipleVariantsErr, ItemVariant_PT.FieldCaption("Item No."), ItemVariant_PT."Item No.",
                  ItemVariant_PT.FieldCaption("BET FN Size Run"), ItemVariant_PT."BET FN Size Run",
                  ItemVariant_PT.FieldCaption("BET FN Size"), ItemVariant_PT."BET FN Size",
                  ItemVariant_PT.FieldCaption("BET FN Colour"), ItemVariant_PT."BET FN Colour");
        end else begin
            if ItemVariant_PT.FindFirst() and (ItemVariant_PT.Next() = 0) then
                exit(true)
            else
                exit(false);
        end;
    end;

    [Scope('OnPrem')]
    procedure CopyDynamicAttributesToItems(var CrossSellingItem_PT: Record "BET FN Cross Selling Item")
    var
        Item_LT: Record Item;
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
        WebshopItemList_LP: Page "BET FN WS Items";
        CopyPropertiesQst: Label 'Do you want to copy the properties (%2)  for the select items (%1)?\Continue.', Comment = '%1, %2';
        CancelledByUserErr: Label 'Canceled by User.';
        SuccessfullyCopiedMsg: Label 'Successful copied.';
        CanOnlyCopyFromItemTypeErr: Label 'Warning, it can only assignments are copied from the item type.';
    begin
        CrossSellingItem_PT.FindSet();

        // Prüfung das nur vom Typ Artikel kopiert werden kann!
        CrossSellingItem_PT.SetFilter(Type, '<>%1', CrossSellingItem_PT.Type::Item);
        if not CrossSellingItem_PT.IsEmpty() then
            Error(CanOnlyCopyFromItemTypeErr);
        CrossSellingItem_PT.SetRange(Type);

        Item_LT.Reset();
        Item_LT.SetRange("BET FN WS Item", true);
        Item_LT.SetFilter("No.", '<>%1', CrossSellingItem_PT."Item No.");

        Clear(WebshopItemList_LP);
        WebshopItemList_LP.SetTableView(Item_LT);
        WebshopItemList_LP.LookupMode(true);

        if WebshopItemList_LP.RunModal() = Action::LookupOK then begin
            WebshopItemList_LP.SetSelectionFilter(Item_LT);
            if not Confirm(CopyPropertiesQst, true, Item_LT.Count(), CrossSellingItem_PT.Count()) then
                Error(CancelledByUserErr);

            Clear(WebshopMgt_LC);
            WebshopMgt_LC.CopyCrossSellingItemToItems(Item_LT, CrossSellingItem_PT);
            Message(SuccessfullyCopiedMsg);
        end;
    end;

    [Scope('OnPrem')]
    procedure CopyDynamicAttributesToChannel(var CrossSellingItem_PT: Record "BET FN Cross Selling Item")
    var
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
        WebshopChannel_LP: Page "BET FN WS Channels";
        CopyPropertiesQst: Label 'Do you want to copy the properties (%2)  for the select Channels (%1)?\Continue.', Comment = '%1, %2';
        CancelledByUserErr: Label 'Canceled by User.';
        SuccessfullyCopiedMsg: Label 'Successful copied.';
        MoreThanOneChannelMarkedErr: Label 'Warning, more than one channels are marked.';
    begin
        CrossSellingItem_PT.FindSet();

        // Prüfung das nur 1 Channel in Markierung ist!
        CrossSellingItem_PT.SetFilter("Webshop Channel Code", '<>%1', CrossSellingItem_PT."Webshop Channel Code");
        if not CrossSellingItem_PT.IsEmpty() then
            Error(MoreThanOneChannelMarkedErr);
        CrossSellingItem_PT.SetRange("Webshop Channel Code");

        WebshopChannel_LT.Reset();
        WebshopChannel_LT.SetFilter(Code, '<>%1', CrossSellingItem_PT."Webshop Channel Code");

        Clear(WebshopChannel_LP);
        WebshopChannel_LP.SetTableView(WebshopChannel_LT);
        WebshopChannel_LP.LookupMode(true);

        if WebshopChannel_LP.RunModal() = Action::LookupOK then begin
            WebshopChannel_LP.SetSelectionFilter(WebshopChannel_LT);
            if not Confirm(CopyPropertiesQst, true, WebshopChannel_LT.Count(), CrossSellingItem_PT.Count()) then
                Error(CancelledByUserErr);

            Clear(WebshopMgt_LC);
            WebshopMgt_LC.CopyCrossSellingItemToChannel(WebshopChannel_LT, CrossSellingItem_PT);
            Message(SuccessfullyCopiedMsg);
        end;
    end;
}

