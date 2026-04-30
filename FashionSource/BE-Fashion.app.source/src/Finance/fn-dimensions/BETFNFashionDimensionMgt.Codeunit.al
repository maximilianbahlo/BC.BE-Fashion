codeunit 5079484 "BET FN Fashion Dimension Mgt."
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Default Dim" = rd,
                      tabledata "BET FN Fashion Dimensions" = ri,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "Item" = rm,
                      tabledata "Item Category" = r;

    // Global Variables----------------------------------------------------------------------------------------------------------------------------
    var
        BETFNFashionSetupGlobal: Record "BET FN Fashion Setup";
        GotFashionSetupGlobal: Boolean;
        FNDimValueGlobal: array[10] of Code[20];

    // General Functions----------------------------------------------------------------------------------------------------------------------------

    local procedure GetGlobalFashionDimensions()
    begin
        if not GotFashionSetupGlobal then begin
            BETFNFashionSetupGlobal.Get();
            FNDimValueGlobal[1] := BETFNFashionSetupGlobal.FDim1;
            FNDimValueGlobal[2] := BETFNFashionSetupGlobal.FDim2;
            FNDimValueGlobal[3] := BETFNFashionSetupGlobal.FDim3;
            FNDimValueGlobal[4] := BETFNFashionSetupGlobal.FDim4;
            FNDimValueGlobal[5] := BETFNFashionSetupGlobal.FDim5;
            FNDimValueGlobal[6] := BETFNFashionSetupGlobal.FDim6;
            FNDimValueGlobal[7] := BETFNFashionSetupGlobal.FDim7;
            FNDimValueGlobal[8] := BETFNFashionSetupGlobal.FDim8;
            FNDimValueGlobal[9] := BETFNFashionSetupGlobal.FDim9;
            FNDimValueGlobal[10] := BETFNFashionSetupGlobal.FDim10;

            GotFashionSetupGlobal := true;
        end;
    end;

    //Check Functions----------------------------------------------------------------------------------------------------------------------------

    procedure CheckFashionDimensionAssignedToFashionSetup(BETFNFashionSetup: Record "BET FN Fashion Setup")
    var
        TempBETFNFashionDimensions: Record "BET FN Fashion Dimensions" temporary;
        LabelErr: Label 'Fashion dimension %1 is already assigned in fashion setup.', Comment = '%1 is the fashion dimension code.';

    begin
        // Check if the fashion dimension is not multiple assigned in the fashion setup
        if BETFNFashionSetup.FDim1 <> '' then begin
            TempBETFNFashionDimensions.Code := BETFNFashionSetup.FDim1;
            TempBETFNFashionDimensions.Insert();
        end;
        if BETFNFashionSetup.FDim2 <> '' then begin
            if TempBETFNFashionDimensions.Get(BETFNFashionSetup.FDim2) then
                Error(LabelErr, BETFNFashionSetup.FDim2);
            TempBETFNFashionDimensions.Code := BETFNFashionSetup.FDim2;
            TempBETFNFashionDimensions.Insert();
        end;
        if BETFNFashionSetup.FDim3 <> '' then begin
            if TempBETFNFashionDimensions.Get(BETFNFashionSetup.FDim3) then
                Error(LabelErr, BETFNFashionSetup.FDim3);
            TempBETFNFashionDimensions.Code := BETFNFashionSetup.FDim3;
            TempBETFNFashionDimensions.Insert();
        end;
        if BETFNFashionSetup.FDim4 <> '' then begin
            if TempBETFNFashionDimensions.Get(BETFNFashionSetup.FDim4) then
                Error(LabelErr, BETFNFashionSetup.FDim4);
            TempBETFNFashionDimensions.Code := BETFNFashionSetup.FDim4;
            TempBETFNFashionDimensions.Insert();
        end;
        if BETFNFashionSetup.FDim5 <> '' then begin
            if TempBETFNFashionDimensions.Get(BETFNFashionSetup.FDim5) then
                Error(LabelErr, BETFNFashionSetup.FDim5);
            TempBETFNFashionDimensions.Code := BETFNFashionSetup.FDim5;
            TempBETFNFashionDimensions.Insert();
        end;
        if BETFNFashionSetup.FDim6 <> '' then begin
            if TempBETFNFashionDimensions.Get(BETFNFashionSetup.FDim6) then
                Error(LabelErr, BETFNFashionSetup.FDim6);
            TempBETFNFashionDimensions.Code := BETFNFashionSetup.FDim6;
            TempBETFNFashionDimensions.Insert();
        end;
        if BETFNFashionSetup.FDim7 <> '' then begin
            if TempBETFNFashionDimensions.Get(BETFNFashionSetup.FDim7) then
                Error(LabelErr, BETFNFashionSetup.FDim7);
            TempBETFNFashionDimensions.Code := BETFNFashionSetup.FDim7;
            TempBETFNFashionDimensions.Insert();
        end;
        if BETFNFashionSetup.FDim8 <> '' then begin
            if TempBETFNFashionDimensions.Get(BETFNFashionSetup.FDim8) then
                Error(LabelErr, BETFNFashionSetup.FDim8);
            TempBETFNFashionDimensions.Code := BETFNFashionSetup.FDim8;
            TempBETFNFashionDimensions.Insert();
        end;
        if BETFNFashionSetup.FDim9 <> '' then begin
            if TempBETFNFashionDimensions.Get(BETFNFashionSetup.FDim9) then
                Error(LabelErr, BETFNFashionSetup.FDim9);
            TempBETFNFashionDimensions.Code := BETFNFashionSetup.FDim9;
            TempBETFNFashionDimensions.Insert();
        end;
        if BETFNFashionSetup.FDim10 <> '' then
            if TempBETFNFashionDimensions.Get(BETFNFashionSetup.FDim10) then
                Error(LabelErr, BETFNFashionSetup.FDim10);
    end;

    procedure CheckFashionDimensionsDelete(BETFNFashionDimensions: Record "BET FN Fashion Dimensions")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        LabelErr: Label 'Not allowed to delete fashion dimension %1 because of assigned in %2.', Comment = '%1 is the fashion dimension code. %2 is the fashion setup table.';
    begin
        BETFNFashionSetup.Get();
        if (BETFNFashionSetup.FDim1 = BETFNFashionDimensions.Code) or
            (BETFNFashionSetup.FDim2 = BETFNFashionDimensions.Code) or
            (BETFNFashionSetup.FDim3 = BETFNFashionDimensions.Code) or
            (BETFNFashionSetup.FDim4 = BETFNFashionDimensions.Code) or
            (BETFNFashionSetup.FDim5 = BETFNFashionDimensions.Code) or
            (BETFNFashionSetup.FDim6 = BETFNFashionDimensions.Code) or
            (BETFNFashionSetup.FDim7 = BETFNFashionDimensions.Code) or
            (BETFNFashionSetup.FDim8 = BETFNFashionDimensions.Code) or
            (BETFNFashionSetup.FDim9 = BETFNFashionDimensions.Code) or
            (BETFNFashionSetup.FDim10 = BETFNFashionDimensions.Code) then
            Error(LabelErr, BETFNFashionDimensions.Code, BETFNFashionSetup.TableCaption());
    end;


    procedure CheckFashionDimensionChangeInFashionSetup(FashionSetupFieldNo: Integer; DimValue: Code[20]; xDimValue: Code[20])
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Item: Record Item;
        BETFNFashionDefaultDim: Record "BET FN Fashion Default Dim";
        IsHandled: Boolean;
        DefaultOrItemExistsErr: Label 'Change of assigend Fashion Dimension in Fashion Setup not allowed because of actuall using in Items or assigned default dimensions.';
        NotCheckForTestDBMsg: Label 'Non check the change of assigend Fashion Dimension in Fashion Setup because of test database.';

    begin
        OnBeforeCheckFashionDimensionChangeInFashionSetup(FashionSetupFieldNo, DimValue, xDimValue, IsHandled);
        if IsHandled then
            exit;

        if BETFNFashionSetup.IsTestDatabase(false) then begin
            Message(NotCheckForTestDBMsg);
            exit;
        end;

        if not (FashionSetupFieldNo in [BETFNFashionSetup.FieldNo(FDim1), BETFNFashionSetup.FieldNo(FDim2), BETFNFashionSetup.FieldNo(FDim3),
                            BETFNFashionSetup.FieldNo(FDim4), BETFNFashionSetup.FieldNo(FDim5), BETFNFashionSetup.FieldNo(FDim6),
                            BETFNFashionSetup.FieldNo(FDim7), BETFNFashionSetup.FieldNo(FDim8), BETFNFashionSetup.FieldNo(FDim9),
                            BETFNFashionSetup.FieldNo(FDim10)]) then
            exit;
        if xDimValue = '' then
            exit;

        if DimValue = xDimValue then
            exit;

        BETFNFashionSetup.Get();
        if BETFNFashionSetup."Manage FN Dim on Item Category" then begin
            Item.Reset();
            case FashionSetupFieldNo of
                BETFNFashionSetup.FieldNo(FDim1):
                    Item.SetFilter("BET FN FDim1", '<>%1', '');
                BETFNFashionSetup.FieldNo(FDim2):
                    Item.SetFilter("BET FN FDim2", '<>%1', '');
                BETFNFashionSetup.FieldNo(FDim3):
                    Item.SetFilter("BET FN FDim3", '<>%1', '');
                BETFNFashionSetup.FieldNo(FDim4):
                    Item.SetFilter("BET FN FDim4", '<>%1', '');
                BETFNFashionSetup.FieldNo(FDim5):
                    Item.SetFilter("BET FN FDim5", '<>%1', '');
                BETFNFashionSetup.FieldNo(FDim6):
                    Item.SetFilter("BET FN FDim6", '<>%1', '');
                BETFNFashionSetup.FieldNo(FDim7):
                    Item.SetFilter("BET FN FDim7", '<>%1', '');
                BETFNFashionSetup.FieldNo(FDim8):
                    Item.SetFilter("BET FN FDim8", '<>%1', '');
                BETFNFashionSetup.FieldNo(FDim9):
                    Item.SetFilter("BET FN FDim9", '<>%1', '');
                BETFNFashionSetup.FieldNo(FDim10):
                    Item.SetFilter("BET FN FDim10", '<>%1', '');
            end;
            if Item.IsEmpty() then
                exit;
        end else begin
            BETFNFashionDefaultDim.Reset();
            BETFNFashionDefaultDim.SetRange("Table ID", Database::"Item Category");
            BETFNFashionDefaultDim.SetRange("Dimension Code", xDimValue);
            if BETFNFashionDefaultDim.IsEmpty() then
                exit;
        end;
        Error(DefaultOrItemExistsErr);
    end;

    procedure BETFNFashionDefaultDimModifyDimensionCode(BETFNFashionDefaultDim: Record "BET FN Fashion Default Dim"; DimensionCode: Code[20]; xDimensionCode: Code[20])
    var
        xBETFNFashionDefaultDim: Record "BET FN Fashion Default Dim";
    begin
        if BETFNFashionDefaultDim."Table ID" <> Database::"Item Category" then
            exit;
        if BETFNFashionDefaultDim."No." = '' then
            exit;
        if (DimensionCode = xDimensionCode) or (xDimensionCode = '') then
            exit;

        xBETFNFashionDefaultDim := BETFNFashionDefaultDim;
        xBETFNFashionDefaultDim."Dimension Code" := xDimensionCode;
        BETFNFashionDefaultDimDelete(xBETFNFashionDefaultDim, '');
    end;

    procedure BETFNFashionDefaultDimModifyDimensionValueCode(BETFNFashionDefaultDim: Record "BET FN Fashion Default Dim"; DimensionValueCode: Code[20]; xDimensionValueCode: Code[20])
    var
        Item: Record Item;
        FashionSetup: Record "BET FN Fashion Setup";
        ConfirmManagement: Codeunit "Confirm Management";
        ChangeDimOnAllItemsLbl: Label 'Change fashion-dimension to %1 on all Items of this Item category?', Comment = '%1 is the fashion dimension code.';
        ErrorMsg: Label 'User Cancelled';

    begin
        if BETFNFashionDefaultDim."Table ID" <> Database::"Item Category" then
            exit;
        if BETFNFashionDefaultDim."No." = '' then
            exit;
        if (DimensionValueCode = xDimensionValueCode) or (DimensionValueCode = '') then
            exit;

        Item.Reset();
        Item.SetCurrentKey("Item Category Code");
        Item.SetRange("Item Category Code", BETFNFashionDefaultDim."No.");
        if Item.IsEmpty() then
            exit;

        if not ConfirmManagement.GetResponseOrDefault(StrSubstNo(ChangeDimOnAllItemsLbl, DimensionValueCode), true) then
            Error(ErrorMsg);
        FashionSetup.Get();

        if Item.FindSet(true) then
            repeat
                case BETFNFashionDefaultDim."Dimension Code" of
                    FashionSetup.FDim1:
                        Item.Validate("BET FN FDim1", DimensionValueCode);
                    FashionSetup.FDim2:
                        Item.Validate("BET FN FDim2", DimensionValueCode);
                    FashionSetup.FDim3:
                        Item.Validate("BET FN FDim3", DimensionValueCode);
                    FashionSetup.FDim4:
                        Item.Validate("BET FN FDim4", DimensionValueCode);
                    FashionSetup.FDim5:
                        Item.Validate("BET FN FDim5", DimensionValueCode);
                    FashionSetup.FDim6:
                        Item.Validate("BET FN FDim6", DimensionValueCode);
                    FashionSetup.FDim7:
                        Item.Validate("BET FN FDim7", DimensionValueCode);
                    FashionSetup.FDim8:
                        Item.Validate("BET FN FDim8", DimensionValueCode);
                    FashionSetup.FDim9:
                        Item.Validate("BET FN FDim9", DimensionValueCode);
                    FashionSetup.FDim10:
                        Item.Validate("BET FN FDim10", DimensionValueCode);
                end;
                Item.Modify(true);

            until Item.Next() = 0;
    end;

    procedure BETFNFashionDefaultDimDelete(BETFNFashionDefaultDim: Record "BET FN Fashion Default Dim"; DimensionValueCode: Code[20])
    var
        Item: Record Item;
        FashionSetup: Record "BET FN Fashion Setup";
        LabelErr: Label 'There is at least one Item which has the Item category %1 with fashion-dimension %2 in use. Therefore, deleting or changing is not permitted.', Comment = '%1 is the item category code. %2 is the fashion dimension code.';
    begin
        if BETFNFashionDefaultDim."Table ID" <> Database::"Item Category" then
            exit;
        if BETFNFashionDefaultDim."No." = '' then
            exit;
        if BETFNFashionDefaultDim."Dimension Code" = '' then
            exit;

        Item.Reset();
        Item.SetCurrentKey("Item Category Code");
        Item.SetRange("Item Category Code", BETFNFashionDefaultDim."No.");

        FashionSetup.Get();
        case BETFNFashionDefaultDim."Dimension Code" of
            FashionSetup.FDim1:
                Item.SetFilter("BET FN FDim1", '<>%1', DimensionValueCode);
            FashionSetup.FDim2:
                Item.SetFilter("BET FN FDim2", '<>%1', DimensionValueCode);
            FashionSetup.FDim3:
                Item.SetFilter("BET FN FDim3", '<>%1', DimensionValueCode);
            FashionSetup.FDim4:
                Item.SetFilter("BET FN FDim4", '<>%1', DimensionValueCode);
            FashionSetup.FDim5:
                Item.SetFilter("BET FN FDim5", '<>%1', DimensionValueCode);
            FashionSetup.FDim6:
                Item.SetFilter("BET FN FDim6", '<>%1', DimensionValueCode);
            FashionSetup.FDim7:
                Item.SetFilter("BET FN FDim7", '<>%1', DimensionValueCode);
            FashionSetup.FDim8:
                Item.SetFilter("BET FN FDim8", '<>%1', DimensionValueCode);
            FashionSetup.FDim9:
                Item.SetFilter("BET FN FDim9", '<>%1', DimensionValueCode);
            FashionSetup.FDim10:
                Item.SetFilter("BET FN FDim10", '<>%1', DimensionValueCode);
        end;
        if Item.IsEmpty() then
            exit;
        Error(LabelErr, Item."Item Category Code", BETFNFashionDefaultDim."No.");
    end;

    procedure CheckManageFashionDimensionsOnItemCategory(ManageDimensionsOnItemCategory: Boolean)
    var
        BETFNFashionDefaultDim: Record "BET FN Fashion Default Dim";
        ConfirmManagement: Codeunit "Confirm Management";
        ConfirmLabelMsg: Label 'If this setting is disabled, all "Allowed Fashion Dimensions" assignments on item categories will be removed. Do you want to continue?';
        UserCancelledErr: Label 'The setting was not disabled because you cancelled the confirmation.';
        ExistingAssignmentsErr: Label 'This setting cannot be disabled because "Allowed Fashion Dimensions" assignments exist on item categories.';
        ShowError: Boolean;
    begin
        if not ManageDimensionsOnItemCategory then begin
            BETFNFashionDefaultDim.Reset();
            BETFNFashionDefaultDim.SetRange("Table ID", Database::"Item Category");
            if not BETFNFashionDefaultDim.IsEmpty() then
                if GuiAllowed() then begin
                    if ConfirmManagement.GetResponse(ConfirmLabelMsg, false) then begin
                        BETFNFashionDefaultDim.DeleteAll(false);
                        ShowError := false;
                    end else
                        Error(UserCancelledErr);

                end else
                    ShowError := true;
            if ShowError then
                Error(ExistingAssignmentsErr);
        end;
    end;
    // Management and Processing Functions----------------------------------------------------------------------------------------------------------------------------
    procedure ManageFashionDimensionsOnItemCategory(): Boolean
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        exit(BETFNFashionSetup."Manage FN Dim on Item Category");
    end;

    procedure VisibleAndEditableFashionDimensionsOnItem(Item: Record Item; var EditableFashionDim: array[10] of Boolean; var VisibleFashionDim: array[10] of Boolean)
    var
        BETFNFashionDefaultDim: Record "BET FN Fashion Default Dim";
        i: Integer;
    begin
        GetGlobalFashionDimensions();
        for i := 1 to 10 do begin
            EditableFashionDim[i] := false;
            VisibleFashionDim[i] := false;

            if FNDimValueGlobal[i] <> '' then
                if BETFNFashionSetupGlobal."Manage FN Dim on Item Category" then begin
                    if BETFNFashionDefaultDim.Get(Database::"Item Category", Item."Item Category Code", FNDimValueGlobal[i]) then begin
                        EditableFashionDim[i] := BETFNFashionDefaultDim."Dimension Value Code" = '';
                        VisibleFashionDim[i] := true;
                    end else begin
                        EditableFashionDim[i] := false;
                        VisibleFashionDim[i] := false;
                    end;
                end else begin
                    EditableFashionDim[i] := true;
                    VisibleFashionDim[i] := true;
                end;
        end;
    end;

    procedure GetDefaultFashionDimensionValuesFromItemCategoryToItem(var Item: Record Item)
    var
        ItemCategory: Record "Item Category";
        BETFNFashionDefaultDim: Record "BET FN Fashion Default Dim";
    begin
        if not ItemCategory.Get(Item."Item Category Code") then
            exit;
        BETFNFashionDefaultDim.Reset();
        BETFNFashionDefaultDim.SetRange("Table ID", Database::"Item Category");
        BETFNFashionDefaultDim.SetRange("No.", ItemCategory.Code);
        BETFNFashionDefaultDim.SetFilter("Dimension Value Code", '<>%1', '');
        if BETFNFashionDefaultDim.FindSet() then begin
            GetGlobalFashionDimensions();
            repeat
                case true of
                    FNDimValueGlobal[1] = BETFNFashionDefaultDim."Dimension Code":
                        Item."BET FN FDim1" := BETFNFashionDefaultDim."Dimension Value Code";
                    FNDimValueGlobal[2] = BETFNFashionDefaultDim."Dimension Code":
                        Item."BET FN FDim2" := BETFNFashionDefaultDim."Dimension Value Code";
                    FNDimValueGlobal[3] = BETFNFashionDefaultDim."Dimension Code":
                        Item."BET FN FDim3" := BETFNFashionDefaultDim."Dimension Value Code";
                    FNDimValueGlobal[4] = BETFNFashionDefaultDim."Dimension Code":
                        Item."BET FN FDim4" := BETFNFashionDefaultDim."Dimension Value Code";
                    FNDimValueGlobal[5] = BETFNFashionDefaultDim."Dimension Code":
                        Item."BET FN FDim5" := BETFNFashionDefaultDim."Dimension Value Code";
                    FNDimValueGlobal[6] = BETFNFashionDefaultDim."Dimension Code":
                        Item."BET FN FDim6" := BETFNFashionDefaultDim."Dimension Value Code";
                    FNDimValueGlobal[7] = BETFNFashionDefaultDim."Dimension Code":
                        Item."BET FN FDim7" := BETFNFashionDefaultDim."Dimension Value Code";
                    FNDimValueGlobal[8] = BETFNFashionDefaultDim."Dimension Code":
                        Item."BET FN FDim8" := BETFNFashionDefaultDim."Dimension Value Code";
                    FNDimValueGlobal[9] = BETFNFashionDefaultDim."Dimension Code":
                        Item."BET FN FDim9" := BETFNFashionDefaultDim."Dimension Value Code";
                    FNDimValueGlobal[10] = BETFNFashionDefaultDim."Dimension Code":
                        Item."BET FN FDim10" := BETFNFashionDefaultDim."Dimension Value Code";
                end;
            until BETFNFashionDefaultDim.Next() = 0;
        end;
    end;


    // Events------------------------------------------------------------------------------------------------------------------------
    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckFashionDimensionChangeInFashionSetup(var FashionSetupFieldNo: Integer; var DimValue: Code[20]; var xDimValue: Code[20]; var IsHandled: Boolean)
    begin
    end;
}

