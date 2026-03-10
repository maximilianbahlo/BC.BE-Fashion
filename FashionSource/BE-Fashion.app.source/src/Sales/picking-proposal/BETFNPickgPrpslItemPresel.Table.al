/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
table 5232725 "BET FN Pickg Prpsl Item Presel"
{

    Caption = 'Picking Proposal Item Preselection';
    DrillDownPageId = "BET FN Pickg Prpsl Item Presel";
    LookupPageId = "BET FN Pickg Prpsl Item Presel";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Pickg Prpsl Item Presel" = r,
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "BET FN Sizes Assigned" = r,
                      tabledata "Item" = r,
                      tabledata "Item Variant" = r;

    fields
    {
        field(1; "Picking Proposal No."; Code[20])
        {
            Caption = 'Picking Proposal No.';
        }
        field(10; "Line No."; Integer)
        {
            Caption = 'Line No.';
            Editable = false;
        }
        field(20; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                if "Item No." <> '' then begin
                    Item_LT.Get("Item No.");
                    "Item No. 2" := Item_LT."No. 2";
                    Description := Item_LT.Description;
                    "Description 2" := Item_LT."Description 2";
                    if CurrFieldNo = FieldNo("Item No.") then
                        GetSingleFashionAttributes(Rec);
                end else begin
                    "Item No. 2" := '';
                    Description := '';
                    "Description 2" := '';
                    Validate("Variant Code", '');
                end;
            end;
        }
        field(21; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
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
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then begin
                        Validate("Item No.", Item_LT."No.");
                        if CurrFieldNo = FieldNo("Item No. 2") then
                            GetSingleFashionAttributes(Rec);
                    end else
                        Error(NoIsNotUniqueErr);
                end;
            end;
        }
        field(25; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(26; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
            ToolTip = 'Specifies the Description 2.';
        }
        field(30; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Variant Code.';
            trigger OnValidate()
            begin
                VerifyFashionAttributes(Rec, FieldNo("Variant Code"));
            end;
        }
        field(31; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
            trigger OnValidate()
            begin
                VerifyFashionAttributes(Rec, FieldNo("Size Run"));
            end;
        }
        field(32; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
            trigger OnValidate()
            begin
                VerifyFashionAttributes(Rec, FieldNo(Size));
            end;
        }
        field(33; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour Code.';
            trigger OnValidate()
            begin
                VerifyFashionAttributes(Rec, FieldNo("Colour Code"));
            end;
        }
        field(34; "Colour Description"; Text[50])
        {
            Caption = 'Colour Description';
            ToolTip = 'Specifies the Colour Description.';
        }
        field(60; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the Location Code.';
        }
        field(100; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Editable = false;
            ToolTip = 'Specifies the Source Type.';
        }
        field(101; "Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
            Editable = false;
            ToolTip = 'Specifies the Source Subtype.';
        }
        field(102; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Editable = false;
            ToolTip = 'Specifies the Source No.';
        }
        field(103; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
            Editable = false;
            ToolTip = 'Specifies the Source Line No.';
        }
        field(104; "Source Sub Line No."; Integer)
        {
            Caption = 'Source Sub Line No.';
            Editable = false;
        }
        field(200; "Created from User"; Code[50])
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
            ObsoleteTag = '27.4';
            Caption = 'Created from User';
            Editable = false;
            ToolTip = 'Specifies the creating user.';
        }
        field(201; "Created Date"; Date)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
            ObsoleteTag = '27.4';
            Caption = 'Created Date';
            Editable = false;
            ToolTip = 'Specifies the creation date.';
        }
        field(202; "Created Time"; Time)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
            ObsoleteTag = '27.4';
            Caption = 'Created Time';
            Editable = false;
            ToolTip = 'Specifies the Creation Time.';
        }
    }

    keys
    {
        key(Key1; "Picking Proposal No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";

    trigger OnInsert()
    begin
        TestField("Picking Proposal No.");
        TestField("Line No.");

#pragma warning disable AL0432
        "Created from User" := BETFNHelpersGeneral.ReturnUserId();
        "Created Date" := Today();
        "Created Time" := Time();
#pragma warning restore AL0432
    end;

    trigger OnModify()
    begin
        CheckLine(Rec);
    end;

    procedure VerifyFashionAttributes(var PickingProposalItemPresel_PT: Record "BET FN Pickg Prpsl Item Presel"; CalledByFieldNo_P: Integer)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        ItemVariant_LT: Record "Item Variant";
    begin
        if PickingProposalItemPresel_PT."Item No." = '' then
            exit;

        case true of
            CalledByFieldNo_P in [PickingProposalItemPresel_PT.FieldNo("Variant Code")]:
                if PickingProposalItemPresel_PT."Variant Code" <> '' then begin
                    ItemVariant_LT.Get(PickingProposalItemPresel_PT."Item No.", PickingProposalItemPresel_PT."Variant Code");
                    PickingProposalItemPresel_PT."Size Run" := ItemVariant_LT."BET FN Size Run";
                    PickingProposalItemPresel_PT.Size := ItemVariant_LT."BET FN Size";
                    PickingProposalItemPresel_PT."Colour Code" := ItemVariant_LT."BET FN Colour";
                    PickingProposalItemPresel_PT.Validate("Size Run");
                    PickingProposalItemPresel_PT.Validate(Size);
                    PickingProposalItemPresel_PT.Validate("Colour Code");
                end else begin
                    PickingProposalItemPresel_PT.Validate("Size Run", '');
                    PickingProposalItemPresel_PT.Validate(Size, '');
                    PickingProposalItemPresel_PT.Validate("Colour Code", '');
                end;
            (CalledByFieldNo_P = PickingProposalItemPresel_PT.FieldNo("Size Run")) or
            (CalledByFieldNo_P = PickingProposalItemPresel_PT.FieldNo(Size)) or
            (CalledByFieldNo_P = PickingProposalItemPresel_PT.FieldNo("Colour Code")):
                begin
                    if (PickingProposalItemPresel_PT."Size Run" <> '') and (PickingProposalItemPresel_PT.Size <> '') and (PickingProposalItemPresel_PT."Colour Code" <> '') then begin
                        GetItemVariant(ItemVariant_LT, PickingProposalItemPresel_PT."Item No.", PickingProposalItemPresel_PT."Size Run", PickingProposalItemPresel_PT.Size,
                          PickingProposalItemPresel_PT."Colour Code", true);
                        if ItemVariant_LT.Code <> PickingProposalItemPresel_PT."Variant Code" then
                            PickingProposalItemPresel_PT.Validate("Variant Code", ItemVariant_LT.Code);
                    end else
                        if PickingProposalItemPresel_PT."Variant Code" <> '' then
                            PickingProposalItemPresel_PT.Validate("Variant Code", '');

                    if CalledByFieldNo_P = PickingProposalItemPresel_PT.FieldNo("Colour Code") then
                        if PickingProposalItemPresel_PT."Colour Code" <> '' then begin
                            ColoursAssigned_LT.Get(PickingProposalItemPresel_PT."Item No.", PickingProposalItemPresel_PT."Colour Code");
                            PickingProposalItemPresel_PT."Colour Description" := ColoursAssigned_LT."Colour Description";
                        end else
                            PickingProposalItemPresel_PT."Colour Description" := '';
                end;
        end;
    end;

    procedure GetItemVariant(var ItemVariant_PT: Record "Item Variant"; ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColourCode_P: Code[35]; ThrowError_P: Boolean): Boolean
    var
        ThereAreMultipleVariantsErr: Label 'There are multiple variants for %1 %2, %3 %4, %5 %6, %7 %8.', Comment = '%1, %2, %3, %4, %5, %6, %7, %8';
    begin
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
        end else
            if ItemVariant_PT.FindFirst() and (ItemVariant_PT.Next() = 0) then
                exit(true)
            else
                exit(false);
    end;

    procedure GetSingleFashionAttributes(var PickingProposalItemPresel_PT: Record "BET FN Pickg Prpsl Item Presel")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        ItemVariant_LT: Record "Item Variant";
    begin
        if PickingProposalItemPresel_PT."Item No." = '' then
            exit;

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", PickingProposalItemPresel_PT."Item No.");
        if ItemVariant_LT.Find('-') and (ItemVariant_LT.Next() = 0) then
            PickingProposalItemPresel_PT.Validate("Variant Code", ItemVariant_LT.Code)
        else begin
            ColoursAssigned_LT.Reset();
            ColoursAssigned_LT.SetRange("Item No.", PickingProposalItemPresel_PT."Item No.");
            if ColoursAssigned_LT.Find('-') and (ColoursAssigned_LT.Next() = 0) then
                PickingProposalItemPresel_PT.Validate("Colour Code", ColoursAssigned_LT."Colour Code");

            SizeRunsAssigned_LT.Reset();
            SizeRunsAssigned_LT.SetRange("Item No.", PickingProposalItemPresel_PT."Item No.");
            if SizeRunsAssigned_LT.Find('-') and (SizeRunsAssigned_LT.Next() = 0) then begin
                PickingProposalItemPresel_PT.Validate("Size Run", SizeRunsAssigned_LT."Size Run");

                SizesAssigned_LT.Reset();
                SizesAssigned_LT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                if SizesAssigned_LT.Find('-') and (SizesAssigned_LT.Next() = 0) then
                    PickingProposalItemPresel_PT.Validate(Size, SizesAssigned_LT.Size);
            end;
        end;
    end;

    procedure CheckLine(PickingProposalItemPresel_PT: Record "BET FN Pickg Prpsl Item Presel")
    var
        PickingProposalItemPresel_LT: Record "BET FN Pickg Prpsl Item Presel";
        ItemWithVariantAlreadyExistsErr: Label 'Item %1 with variant %2 and location %3 exists in picking proposal item preselection %4.', Comment = '%1, %2, %3, %4';
    begin
        // Artikelvariante Lagerort darf nur einmal pro Beleg vorkommen, wenn anschließender Zuteilung über Query
        PickingProposalItemPresel_LT.Reset();
        PickingProposalItemPresel_LT.SetRange("Picking Proposal No.", PickingProposalItemPresel_PT."Picking Proposal No.");
        PickingProposalItemPresel_LT.SetFilter("Line No.", '<>%1', PickingProposalItemPresel_PT."Line No.");
        PickingProposalItemPresel_LT.SetRange("Item No.", PickingProposalItemPresel_PT."Item No.");
        PickingProposalItemPresel_LT.SetRange("Variant Code", PickingProposalItemPresel_PT."Variant Code");
        PickingProposalItemPresel_LT.SetRange("Location Code", PickingProposalItemPresel_PT."Location Code");
        if not PickingProposalItemPresel_LT.IsEmpty() then
            Error(ItemWithVariantAlreadyExistsErr, PickingProposalItemPresel_PT."Item No.", PickingProposalItemPresel_PT."Variant Code", PickingProposalItemPresel_PT."Location Code", PickingProposalItemPresel_PT."Picking Proposal No.");
    end;
}

