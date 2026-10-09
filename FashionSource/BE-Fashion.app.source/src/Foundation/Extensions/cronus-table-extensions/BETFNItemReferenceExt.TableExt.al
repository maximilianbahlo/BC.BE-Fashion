/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407860 "BET FN Item Reference Ext" extends "Item Reference"
{
    DrillDownPageId = "Item Reference List";
    fields
    {
        field(5079200; "BET FN Size Run tmp."; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run tmp.';
            ObsoleteState = Removed;
            ObsoleteReason = 'Replaced by field BET FN Size Run';
            ObsoleteTag = '26.3';
        }
        field(5079201; "BET FN Size tmp."; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size tmp.';
            ObsoleteState = Removed;
            ObsoleteReason = 'Replaced by field BET FN Size';
            ObsoleteTag = '26.3';
        }
        field(5079202; "BET FN Colour tmp."; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour tmp.';
            ObsoleteState = Removed;
            ObsoleteReason = 'Replaced by field BET FN Colour Code';
            ObsoleteTag = '26.3';
        }
        field(5079203; "BET FN Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = if ("Item No." = filter(<> '')) "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."))
            else
            if ("Item No." = filter(= '')) "BET FN Size Runs Total";
            ToolTip = 'Specifies the Size Run.';
            Editable = false;
            DataClassification = CustomerContent;
        }
        field(5079204; "BET FN Size"; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = if ("BET FN Size Run" = filter(<> '')) "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run"))
            else
            if ("BET FN Size Run" = filter(= '')) "BET FN Sizes Total".Code;
            ToolTip = 'Specifies the Size.';
            Editable = false;
            DataClassification = CustomerContent;
        }
        field(5079205; "BET FN Colour"; Code[35])
        {
            Caption = 'Colour';
            TableRelation = "BET FN Colour";
            ToolTip = 'Specifies the Colour.';
            Editable = false;
            DataClassification = CustomerContent;
        }

        field(5079206; "BET FN No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the No. Series for the Item Reference.';
        }

        modify("Reference Type No.")
        {
            TableRelation = if ("Reference Type" = const("Item Reference Type"::"BET FN Lot GTIN")) "BET FN Lot Header"."Lot Code" where("Item No." = field("Item No."));
        }

        modify("Item No.")
        {
            trigger OnAfterValidate()
            var
                BETFNItemFunctions: Codeunit "BET FN Item Functions";
            begin
                BETFNItemFunctions.SetColourAndSizeRunFromItem_FN(Rec);
            end;
        }

        modify("Variant Code")
        {
            trigger OnAfterValidate()
            var
                BETFNItemFunctions: Codeunit "BET FN Item Functions";
            begin
                BETFNItemFunctions.UpdateFromItemVariant_FN(Rec);
            end;
        }

        modify("Reference No.")
        {
            trigger OnAfterValidate()
            var
                IsHandled: Boolean;
                LengthInvalidErr: Label 'You have to enter 12 figures. Check digit will be added.';
            begin
                if not this.BETFNIsGTINOrLotGTINReference() then
                    exit;

                IsHandled := false;
                this.OnValidateReferenceNo_BETFN(Rec, xRec, IsHandled);

                if IsHandled then
                    exit;

                if (StrLen(Rec."Reference No.") <> 12) then
                    Error(LengthInvalidErr);
            end;
        }
    }
    trigger OnDelete()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
        RecordRefToCheck: RecordRef;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeOnDelete_BETFN(Rec, IsHandled);
        if IsHandled then
            exit;

        if not BETFNIsGTINOrLotGTINReference() then
            exit;

        RecordRefToCheck.GetTable(Rec);
        BETFNFashionCheckMgt.CheckDelete(RecordRefToCheck);
    end;

    trigger OnInsert()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        NoSeries: Codeunit "No. Series";
        IsHandled: Boolean;
    begin
        if not BETFNIsGTINOrLotGTINReference() then
            exit;

        this.OnInsertGTIN_BETFN(Rec, xRec, IsHandled);

        if IsHandled then
            exit;

        case Rec."Reference Type" of
            Rec."Reference Type"::"BET FN GTIN":
                Rec.TestField("Reference Type No.", '');

            Rec."Reference Type"::"BET FN Lot GTIN":
                Rec.TestField("Reference Type No.");
        end;

        if Rec."Reference No." = '' then begin
            BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
            BETFNFashionSetup.TestField("GTIN Codes");

            if NoSeries.AreRelated(BETFNFashionSetup."GTIN Codes", Rec."BET FN No. Series") then
                "BET FN No. Series" := xRec."BET FN No. Series"
            else
                "BET FN No. Series" := BETFNFashionSetup."GTIN Codes";

            Rec."Reference No." := NoSeries.GetNextNo("BET FN No. Series", WorkDate());
        end;

        if (Rec."Reference No." = '') or (StrLen(Rec."Reference No.") < 13) then
            this.BETFNCreateNewGTIN();

        if Rec."Reference No." <> '' then
            this.BETFNCheckSingleGTIN();
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    procedure BETFNIsGTINReference(): Boolean
    begin
        exit(Rec."Reference Type" = Rec."Reference Type"::"BET FN GTIN");
    end;

    procedure BETFNIsLotGTINReference(): Boolean
    begin
        exit(Rec."Reference Type" = Rec."Reference Type"::"BET FN Lot GTIN");
    end;

    procedure BETFNIsGTINOrLotGTINReference(): Boolean
    begin
        exit(Rec."Reference Type" in [Rec."Reference Type"::"BET FN GTIN", Rec."Reference Type"::"BET FN Lot GTIN"]);
    end;

    internal procedure BETFNCreateNewGTIN()
    var
        BETFNItemFunctions: Codeunit "BET FN Item Functions";
    begin
        this.BETFNCheckGTINOrLotGTINReference();
        BETFNItemFunctions.CreateNewGTIN_FN(Rec);
    end;

    local procedure BETFNCheckSingleGTIN()
    var
        BETFNItemFunctions: Codeunit "BET FN Item Functions";
    begin
        if not BETFNIsGTINOrLotGTINReference() then
            exit;

        BETFNItemFunctions.CheckSingleGTIN_FN(Rec);
    end;

    procedure BETFNCheckGTINOrLotGTINReference()
    var
        ReferenceTypeMustBeGTINErr: Label 'The %1 of the %2 must be %3 or %4.', Comment = '%1 table caption, %2 field caption, %3 GTIN, %4 Lot GTIN';
    begin
        if not this.BETFNIsGTINOrLotGTINReference() then
            Error(ReferenceTypeMustBeGTINErr, Rec.TableCaption(), Rec.FieldCaption("Reference Type"), Rec."Reference Type"::"BET FN GTIN", Rec."Reference Type"::"BET FN Lot GTIN");
    end;

    procedure BETFNGetGTIN(ItemNo: Code[20]; ItemVariantCode: Code[10]; var ItemReference: Record "Item Reference"): Boolean
    var
        BETFNItemFunctions: Codeunit "BET FN Item Functions";
        IsHandled: Boolean;
        Result: Boolean;
    begin
        IsHandled := false;
        Result := false;

        OnBeforeGetGTIN_BETFN(ItemNo, ItemVariantCode, ItemReference, Result, IsHandled);

        if IsHandled then
            exit(Result);

        exit(BETFNItemFunctions.GetGTIN_FN(ItemNo, ItemVariantCode, ItemReference));
    end;

    internal procedure BETFNAssistEdit(OldItemReference: Record "Item Reference"): Boolean
    var
        ItemReference: Record "Item Reference";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if not this.BETFNIsGTINOrLotGTINReference() then
            exit(false);

        ItemReference.Reset();
        ItemReference := Rec;

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        BETFNFashionSetup.TestField("GTIN Codes");

        if NoSeries.LookupRelatedNoSeries(BETFNFashionSetup."GTIN Codes", OldItemReference."BET FN No. Series", ItemReference."BET FN No. Series") then begin
            Rec := ItemReference;
            Rec."Reference No." := NoSeries.GetNextNo(BETFNFashionSetup."GTIN Codes");
            exit(true);
        end;

        exit(false);
    end;

    procedure BETFNSetGTINReferenceTypeFilter()
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        this.OnBeforeBETFNSetGTINReferenceTypeFilter_BETFN(Rec, IsHandled);

        if IsHandled then
            exit;

        Rec.SetFilter("Reference Type", '%1|%2', Rec."Reference Type"::"BET FN GTIN", Rec."Reference Type"::"BET FN Lot GTIN");
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInsertGTIN_BETFN(var ItemReference: Record "Item Reference"; var xItemReference: Record "Item Reference"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetGTIN_BETFN(ItemNo: Code[20]; ItemVariantCode: Code[10]; var ItemReference: Record "Item Reference"; var Result: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnValidateReferenceNo_BETFN(var ItemReference: Record "Item Reference"; var xItemReference: Record "Item Reference"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeBETFNSetGTINReferenceTypeFilter_BETFN(var ItemReference: Record "Item Reference"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOnDelete_BETFN(var ItemReference: Record "Item Reference"; var IsHandled: Boolean)
    begin
    end;
}
