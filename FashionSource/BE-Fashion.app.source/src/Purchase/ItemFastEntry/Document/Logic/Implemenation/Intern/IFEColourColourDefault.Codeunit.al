namespace BeTerna.Fashion.Inventory.ItemFastEntry.Document;

using System.Utilities;

codeunit 5079385 "IFE Colour Colour Default"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Colour" = r,
        tabledata "BET FN Vendor Colour" = r,
        tabledata "BET FN Sizes Assigned" = r;

    var
        ThereAreAlreadyVariantsQst: Label 'There are already variants created for this size run. Do you want to continue? (All existing variants will be deleted if you continue)';

    procedure ValidateColourCode(var Rec: Record "Item Fast Entry Colour"; var xRec: Record "Item Fast Entry Colour"; CurrFieldNo: Integer)
    var
        BETFNColour: Record "BET FN Colour";
        TempItemFastEntryColour: Record "Item Fast Entry Colour" temporary;
    begin
        if xRec."Colour Code" = Rec."Colour Code" then
            exit;

        if Rec."Colour Code" = '' then
            Rec."Colour Description" := ''
        else begin
            BETFNColour.Reset();
            BETFNColour.SetRange(Code, Rec."Colour Code");
            BETFNColour.SetLoadFields(Description);
            BETFNColour.FindFirst();    // must exist

            Rec."Colour Description" := BETFNColour.Description;

            TempItemFastEntryColour.Copy(Rec, true);

            TempItemFastEntryColour.Reset();
            TempItemFastEntryColour.SetRange("Primary Key", Rec."Primary Key");
            TempItemFastEntryColour.SetRange("Colour Code", Rec."Colour Code");
            TempItemFastEntryColour.SetFilter("Size Run", '<>%1', Rec."Size Run");
            TempItemFastEntryColour.SetFilter("Vendor Colour Code", '<>%1', '');

            if TempItemFastEntryColour.FindFirst() then begin
                Rec."Vendor Colour Code" := TempItemFastEntryColour."Vendor Colour Code";
                Rec."Vendor Colour Description" := TempItemFastEntryColour."Vendor Colour Description";
            end else begin
                Rec."Vendor Colour Code" := '';
                Rec."Vendor Colour Description" := '';
            end;
        end;
    end;

    procedure ValidateSizeFrom(var Rec: Record "Item Fast Entry Colour"; var xRec: Record "Item Fast Entry Colour"; CurrFieldNo: Integer; var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary)
    var
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        TempItemFastEntryVariant2: Record "Item Fast Entry Variant" temporary;
        ConfirmManagement: Codeunit "Confirm Management";
        SequenceSizeFromMustBeLessThanSequenceSizeToErr: Label 'The starting size must be less than the ending size.';
    begin
        if Rec."Size from" = xRec."Size from" then
            exit;

        TempItemFastEntryVariant2.Copy(TempItemFastEntryVariant, true);

        TempItemFastEntryVariant2.Reset();
        TempItemFastEntryVariant2.SetRange("Primary Key", Rec."Primary Key");
        TempItemFastEntryVariant2.SetRange("Colour Code", Rec."Colour Code");
        TempItemFastEntryVariant2.SetRange("Size Run", Rec."Size Run");

        if not TempItemFastEntryVariant2.IsEmpty() then
            if ConfirmManagement.GetResponseOrDefault(ThereAreAlreadyVariantsQst, true) then
                TempItemFastEntryVariant2.DeleteAll()
            else
                Error('');  // abort

        if Rec."Size from" = '' then
            Rec."Sequence Size from" := 0
        else begin
            Rec.TestField("Size Run");

            BETFNSizesAssigned.Reset();
            BETFNSizesAssigned.SetRange("Size Run", Rec."Size Run");
            BETFNSizesAssigned.SetRange(Size, Rec."Size from");
            BETFNSizesAssigned.SetLoadFields(Sequence);
            BETFNSizesAssigned.FindFirst();

            Rec."Sequence Size from" := BETFNSizesAssigned.Sequence;
        end;

        if (Rec."Sequence Size to" > 0) and (Rec."Sequence Size from" > Rec."Sequence Size to") then
            Error(SequenceSizeFromMustBeLessThanSequenceSizeToErr);
    end;

    procedure ValidateSizeTo(var Rec: Record "Item Fast Entry Colour"; var xRec: Record "Item Fast Entry Colour"; CurrFieldNo: Integer; var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary)
    var
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        TempItemFastEntryVariant2: Record "Item Fast Entry Variant" temporary;
        ConfirmManagement: Codeunit "Confirm Management";
        SequenceSizeToMustBeLessThanSequenceSizeFromErr: Label 'The ending size must be greater than the starting size.';
    begin
        if Rec."Size to" = xRec."Size to" then
            exit;

        TempItemFastEntryVariant2.Copy(TempItemFastEntryVariant, true);

        TempItemFastEntryVariant2.Reset();
        TempItemFastEntryVariant2.SetRange("Primary Key", Rec."Primary Key");
        TempItemFastEntryVariant2.SetRange("Colour Code", Rec."Colour Code");
        TempItemFastEntryVariant2.SetRange("Size Run", Rec."Size Run");

        if not TempItemFastEntryVariant2.IsEmpty() then
            if ConfirmManagement.GetResponseOrDefault(ThereAreAlreadyVariantsQst, true) then
                TempItemFastEntryVariant2.DeleteAll()
            else
                Error('');  // abort

        if Rec."Size to" = '' then
            Rec."Sequence Size to" := 0
        else begin
            Rec.TestField("Size Run");

            BETFNSizesAssigned.Reset();
            BETFNSizesAssigned.SetRange("Size Run", Rec."Size Run");
            BETFNSizesAssigned.SetRange(Size, Rec."Size to");
            BETFNSizesAssigned.SetLoadFields(Sequence);
            BETFNSizesAssigned.FindFirst();

            Rec."Sequence Size to" := BETFNSizesAssigned.Sequence;
        end;

        if (Rec."Sequence Size to" > 0) and (Rec."Sequence Size from" > Rec."Sequence Size to") then
            Error(SequenceSizeToMustBeLessThanSequenceSizeFromErr);
    end;

    procedure ValidateVendorColourCode(var Rec: Record "Item Fast Entry Colour"; var xRec: Record "Item Fast Entry Colour"; CurrFieldNo: Integer)
    var
        BETFNVendorColour: Record "BET FN Vendor Colour";
    begin
        if Rec."Vendor Colour Code" = xRec."Vendor Colour Code" then
            exit;

        if Rec."Vendor Colour Code" = '' then
            Rec.Validate("Vendor Colour Description", '')
        else begin
            Rec.TestField("Vendor No.");

            BETFNVendorColour.Reset();
            BETFNVendorColour.SetRange("Vendor No.", Rec."Vendor No.");
            BETFNVendorColour.SetRange("Vendor Colour Code", Rec."Vendor Colour Code");
            BETFNVendorColour.SetLoadFields("Vendor Colour Description 2");

            if BETFNVendorColour.FindFirst() then
                Rec.Validate("Vendor Colour Description", BETFNVendorColour."Vendor Colour Description 2")
            else
                Rec.Validate("Vendor Colour Description", '');
        end;
    end;

    procedure ValidateVendorColourDescription(var Rec: Record "Item Fast Entry Colour"; var xRec: Record "Item Fast Entry Colour"; CurrFieldNo: Integer)
    var
        BETFNVendorColour: Record "BET FN Vendor Colour";
        ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
        VendorColourDescriptionMustNoBeChangedErr: Label 'The vendor colour code %1 does already exist. The description must not be changed.', Comment = '%1 vendor colour code';
    begin
        if Rec."Vendor Colour Description" = xRec."Vendor Colour Description" then
            exit;

        if (Rec."Vendor Colour Code" <> '') and (CurrFieldNo = Rec.FieldNo("Vendor Colour Description")) then begin
            Rec.TestField("Vendor No.");

            BETFNVendorColour.Reset();
            BETFNVendorColour.SetRange("Vendor No.", Rec."Vendor No.");
            BETFNVendorColour.SetRange("Vendor Colour Code", Rec."Vendor Colour Code");

            if not BETFNVendorColour.IsEmpty() then
                Error(VendorColourDescriptionMustNoBeChangedErr, Rec."Vendor Colour Code");
        end;

        ItemFastEntryMgt.CopyVendorColourToColours(Rec);
    end;

    procedure OnInsert(var Rec: Record "Item Fast Entry Colour")
    begin
        Rec.TestField("Colour Code");
        Rec.TestField("Size Run");

        Rec."Size Run Sorting Key" := Rec.FindNextSizeRunSortingKey();
    end;

    procedure OnDelete(var Rec: Record "Item Fast Entry Colour"; var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary)
    var
        TempItemFastEntryVariant2: Record "Item Fast Entry Variant" temporary;
    begin
        TempItemFastEntryVariant2.Copy(TempItemFastEntryVariant, true);

        TempItemFastEntryVariant2.Reset();
        TempItemFastEntryVariant2.SetRange("Primary Key", Rec."Primary Key");
        TempItemFastEntryVariant2.SetRange("Colour Code", Rec."Colour Code");
        TempItemFastEntryVariant2.SetRange("Size Run", Rec."Size Run");
        TempItemFastEntryVariant2.DeleteAll();
    end;
}