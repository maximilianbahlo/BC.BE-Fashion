namespace BeTerna.Fashion.Inventory.Lot.Document;

using Microsoft.Inventory.Item;
using Microsoft.Purchases.Document;
using Microsoft.Inventory.Location;
using Microsoft.Sales.Document;
using Microsoft.Foundation.NoSeries;
using BeTerna.Fashion.Inventory.Lot;
using Microsoft.Inventory.Item.Catalog;

table 5079211 "BET FN Lot Header"
{
    // Fashion EKM
    // 
    //                    - Feld 6: "Lot Description"

    Caption = 'Lot Header';
    DataCaptionFields = "Item No.", "Lot Code";
    DrillDownPageId = "Item Lot List";
    LookupPageId = "Item Lot List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Lot Detail Line" = rd,
                      tabledata "BET FN Lot Header" = rm,
                      tabledata "BET FN Lot Line" = r,
#pragma warning disable AL0432
                      tabledata "BET FN EAN" = r,
#pragma warning restore AL0432
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "Item" = r,
                      tabledata "Item Reference" = ri,
                      tabledata "Purchase Line" = r,
                      tabledata "Sales Line" = r;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            NotBlank = true;
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(2; "Lot Code"; Code[10])
        {
            Caption = 'Lot Code';
            NotBlank = true;
            ToolTip = 'Specifies the Lot Code.';
            trigger OnValidate()
            var
                BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
            begin
                if (Rec."Item No." <> '') and (Rec."Lot Code" <> '') then begin
                    BETFNSizeRunsAssigned.SetRange("Item No.", "Item No.");
                    if BETFNSizeRunsAssigned.Find('-') and (BETFNSizeRunsAssigned.Count() = 1) then begin
                        Rec."Size Run" := BETFNSizeRunsAssigned."Size Run";
                        Rec."Size Run Type" := "Lot Size Run Type"::"Size Run";
                        Rec."Size Run Type Code" := BETFNSizeRunsAssigned."Size Run";
                    end;
                    Validate("Size Run");
                end;
            end;
        }
        field(3; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
            trigger OnValidate()
            begin
                CheckLotDetailLines(Rec);
            end;
        }
        field(4; "Packing Units"; Integer)
        {
            Caption = 'Packing Units';
            InitValue = 1;
        }
        field(5; "Lot Type"; Option)
        {
            Caption = 'Lot Type';
            OptionCaption = 'Single Colour,Multi Colour';
            OptionMembers = "Single Colour","Multi Colour";
            ToolTip = 'Specifies the Lot Type.';
        }
        field(6; "Lot Description"; Text[50])
        {
            Caption = 'Lot Description';
            ToolTip = 'Specifies the Lot Description.';
        }
        field(7; "Size Run Group"; Code[10])
        {
            Caption = 'Size Run Group';
            TableRelation = "BET FN Size Run Group";
            ToolTip = 'Specifies the Size Run Group.';
            trigger OnValidate()
            begin
                CheckLotDetailLines(Rec);
            end;
        }
        field(8; "Source Type"; Integer)
        {
            Caption = 'Source Type';
        }
        field(9; "Source No."; Code[20])
        {
            Caption = 'Source No.';
        }
        field(10; "Quantity per Lot"; Decimal)
        {

            CalcFormula = sum("BET FN Lot Line"."Qty. per Lot Colour" where("Item No." = field("Item No."),
                                                                      "Lot Code" = field("Lot Code"),
                                                                      "Line Type" = const(Colour)));
            Caption = 'Quantity per Lot';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "No. of Colours"; Integer)
        {

            CalcFormula = sum("BET FN Lot Detail Line"."Colour Counter" where("Item No." = field("Item No."),
                                                                        "Lot Code" = field("Lot Code")));
            Caption = 'Nos. of colours';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Colours.';
        }
        field(12; "Total Quantity (Base)"; Decimal)
        {

            CalcFormula = sum("BET FN Lot Detail Line".Quantity where("Item No." = field("Item No."),
                                                                "Lot Code" = field("Lot Code")));
            Caption = 'Total Quantity (Base)';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total Quantity (Base).';
        }
        field(13; "Total Amount"; Decimal)
        {

            CalcFormula = sum("BET FN Lot Line"."Sales Amount (Colour,Base)" where("Item No." = field("Item No."),
                                                                             "Lot Code" = field("Lot Code"),
                                                                             "Line Type" = const(Colour)));
            Caption = 'Total Amount';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total Amount.';
        }
        field(14; "No. of Lots"; Integer)
        {

            CalcFormula = count("BET FN Lot Header" where("Item No." = field("Item No."),
                                                    "Lot Code" = filter(<> '')));
            Caption = 'Nos. of Lots';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Lots.';
        }
        field(15; "Colour Filter"; Code[35])
        {

            Caption = 'Colour Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Colour";
        }
        field(16; "Created From Order No."; Code[20])
        {
            Caption = 'Created From Order No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
        }
        field(17; "Size Filter"; Code[10])
        {

            Caption = 'Size Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
        }
        field(18; "Date Filter"; Date)
        {

            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(19; "Location Filter"; Code[10])
        {

            Caption = 'Location Filter';
            FieldClass = FlowFilter;
            TableRelation = Location;
        }
        field(20; "EAN-Code"; Code[20])
        {
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN";
            ToolTip = 'Specifies the EAN Code.';
            ObsoleteState = Pending;
            ObsoleteReason = '#38558 replaced by GTIN Code. Switch to the new field immediately.';
            ObsoleteTag = '26.3';
            trigger OnValidate()
            var
                BETFNEAN: Record "BET FN EAN";
            begin
                if "EAN-Code" <> '' then begin
                    BETFNEAN.Get("EAN-Code");
                    BETFNEAN.TestField("EAN Type", BETFNEAN."EAN Type"::Lot);
                end;
            end;
        }
        field(22; "GTIN Code"; Code[50])
        {
            Caption = 'GTIN', Locked = true;
            TableRelation = "Item Reference"."Reference No." where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ToolTip = 'Specifies the GTIN Code.';
            trigger OnValidate()
            var
                ItemReference: Record "Item Reference";
            begin
                if Rec."GTIN Code" <> '' then begin
                    ItemReference.Reset();
                    ItemReference.BETFNSetGTINReferenceTypeFilter();
                    ItemReference.SetRange("Reference No.", Rec."GTIN Code");
                    ItemReference.FindFirst();  // must exist

                    ItemReference.TestField("Reference Type", ItemReference."Reference Type"::"BET FN Lot GTIN");
                end;
            end;
        }
        field(21; "Shop Class Code"; Code[10])
        {
            Caption = 'Shop Class Code';
            TableRelation = "BET FN Shop Classification";
            ToolTip = 'Specifies the Shop Class Code.';
        }
        field(23; "Size Run Type"; Enum "Lot Size Run Type")
        {
            Caption = 'Size Run Type';
            ToolTip = 'Specifies the size run type.';

            trigger OnValidate()
            var
                ItemLotHelper: Codeunit "Item Lot Helper";
            begin
                if (xRec."Size Run Type" <> Rec."Size Run Type") and (Rec."Size Run Type Code" <> '') then begin
                    ItemLotHelper.CheckLotDetailLinesExist(Rec);
                    Rec.Validate("Size Run Type Code", '');
                end;
            end;
        }
        field(24; "Size Run Type Code"; Code[10])
        {
            Caption = 'Size Run Type Code';
            ToolTip = 'Specifies the size run type code.';
            TableRelation = if ("Size Run Type" = const("Size Run Group")) "BET FN Size Run Group"
            else
            if ("Size Run Type" = const("Size Run")) "BET FN Size Runs Assigned" where("Item No." = field("Item No."));

            trigger OnValidate()
            var
                ItemLotHelper: Codeunit "Item Lot Helper";
            begin
                Rec.TestField("Item No.");
                ItemLotHelper.CheckLotDetailLinesExist(Rec);
                ItemLotHelper.CheckSizeRunTypeCode(Rec);
                if ("Lot Code" <> '') and ("Item No." <> '') then
                    case "Size Run Type" of
                        "Lot Size Run Type"::"Size Run Group":
                            Rec.Validate("Size Run Group", Rec."Size Run Type Code");
                        "Lot Size Run Type"::"Size Run":
                            Rec.Validate("Size Run", Rec."Size Run Type Code");
                    end;
            end;
        }
        field(25; "Item Lot Type"; Enum "Item Lot Type")
        {
            Caption = 'Lot Type';
            ToolTip = 'Specifies the Lot Type.';
        }
        field(26; "No. of Item Lot Colours"; Integer)
        {
            Caption = 'No. of Colours';
            ToolTip = 'Specifies the no. of colours.';
        }
        field(100; "Lot Quantity"; Decimal)
        {
            Caption = 'Lot Quantity';
            ToolTip = 'Specifies the total quantity of the lot.';
            FieldClass = FlowField;
            CalcFormula = sum("BET FN Lot Detail Line".Quantity where("Item No." = field("Item No."),
                                                                "Lot Code" = field("Lot Code")));
            Editable = false;
            DecimalPlaces = 0 : 5;
        }


    }

    keys
    {
        key(Key1; "Item No.", "Lot Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        BETFNLotDetailLine: Record "BET FN Lot Detail Line";
    begin
        BETFNLotDetailLine.Reset();
        BETFNLotDetailLine.SetRange("Item No.", "Item No.");
        BETFNLotDetailLine.SetRange("Lot Code", "Lot Code");
        if not BETFNLotDetailLine.IsEmpty() then
            BETFNLotDetailLine.DeleteAll(true);
    end;

    trigger OnInsert()
    var
        BETFNLotHeader: Record "BET FN Lot Header";
        LotCode: Code[10];
    begin
        if "Lot Code" = '' then begin
            BETFNLotHeader.SetRange("Item No.", "Item No.");
            if BETFNLotHeader.FindLast() then
                LotCode := BETFNLotHeader."Lot Code"
            else
                LotCode := '000';
            LotCode := IncStr(LotCode);
            Validate("Lot Code", LotCode);
        end;
    end;

    trigger OnModify()
    var
        PurchLine: Record "Purchase Line";
        SalesLine: Record "Sales Line";
        IsHandled: Boolean;
        LotNoChangeNotAllowedErr: Label 'Change Lot No. %1 is not allowed because Orders exists for item %2', Comment = '%1 %2';
    begin
        PurchLine.SetRange(Type, PurchLine.Type::Item);
        PurchLine.SetRange("No.", "Item No.");
        PurchLine.SetRange("BET FN Lot Code", "Lot Code");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.SetRange("No.", "Item No.");
        SalesLine.SetRange("BET FN Lot Code", "Lot Code");
        OnBeforeModifyLotHeader(Rec, xRec, IsHandled);
        if not IsHandled then
            if not PurchLine.IsEmpty() or not SalesLine.IsEmpty() then
                Error(LotNoChangeNotAllowedErr, "Lot Code", "Item No.");
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename does not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    procedure ClearNoField(var Rec_PT: Record "BET FN Lot Line")
    begin
        Rec_PT."Field 1" := '';
        Rec_PT."Field 2" := '';
        Rec_PT."Field 3" := '';
        Rec_PT."Field 4" := '';
        Rec_PT."Field 5" := '';
        Rec_PT."Field 6" := '';
        Rec_PT."Field 7" := '';
        Rec_PT."Field 8" := '';
        Rec_PT."Field 9" := '';
        Rec_PT."Field 10" := '';
        Rec_PT."Field 11" := '';
        Rec_PT."Field 12" := '';
        Rec_PT."Field 13" := '';
        Rec_PT."Field 14" := '';
        Rec_PT."Field 15" := '';
        Rec_PT."Field 16" := '';
        Rec_PT."Field 17" := '';
        Rec_PT."Field 18" := '';
        Rec_PT."Field 19" := '';
        Rec_PT."Field 20" := '';
    end;

    procedure DescriptionCreate(LotHead_PT: Record "BET FN Lot Header") LotDescription: Text[200]
    var
        BETFNLotLine: Record "BET FN Lot Line";
        ColoursTxt: Label ' Colours (';
        InTxt: Label ' in ';
        LotTxt: Label '-th Lot';
    begin
        LotDescription := '';
        if (LotHead_PT."Item No." <> '') and (LotHead_PT."Lot Code" <> '') then begin
            LotHead_PT.CalcFields(LotHead_PT."Quantity per Lot", LotHead_PT."No. of Colours");
            if LotHead_PT."Packing Units" > 1 then
                LotDescription := CopyStr(Format(LotHead_PT."Packing Units") + ' x ', 1, 200);
            LotDescription := CopyStr(LotDescription + Format(LotHead_PT."Quantity per Lot") + LotTxt, 1, 200);
            BETFNLotLine.SetRange("Item No.", LotHead_PT."Item No.");
            BETFNLotLine.SetRange("Lot Code", LotHead_PT."Lot Code");
            BETFNLotLine.SetRange("Line Type", BETFNLotLine."Line Type"::Colour);

            if LotHead_PT."No. of Colours" = 1 then begin
                if BETFNLotLine.Find('-') then
                    LotDescription := CopyStr(LotDescription + InTxt + DelChr(BETFNLotLine.Text, '>', ' '), 1, 200);
            end else
                if BETFNLotLine.Find('-') then begin
                    LotDescription := CopyStr(LotDescription + InTxt + Format(LotHead_PT."No. of Colours") + ColoursTxt, 1, 200);
                    repeat
                        LotDescription := CopyStr(LotDescription + DelChr(BETFNLotLine.Text, '>', ' ') + '/', 1, 200);
                    until BETFNLotLine.Next() = 0;
                    LotDescription := DelChr(LotDescription, '>', '/');
                    LotDescription := CopyStr(LotDescription + ')', 1, 200);
                end;
        end;
    end;

    procedure TestOfIncluding(LotHead_PT: Record "BET FN Lot Header"; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColCode_P: Code[10]) Found: Boolean
    var
        BETFNLotLine: Record "BET FN Lot Line";
        Size: array[20] of Code[10];
        Qty: array[20] of Decimal;
        i: Integer;
        SizeCounter: Integer;
    begin
        Found := true;

        if LotHead_PT."Size Run" <> SizeRunCode_P then
            Found := false
        else begin
            BETFNLotLine.SetRange(BETFNLotLine."Item No.", LotHead_PT."Item No.");
            BETFNLotLine.SetRange(BETFNLotLine."Lot Code", LotHead_PT."Lot Code");
            BETFNLotLine.SetRange(BETFNLotLine."Line Type", BETFNLotLine."Line Type"::Size);
            if not BETFNLotLine.Find('-') then
                Found := false
            else begin
                Clear(Size);
                Size[1] := BETFNLotLine."Field 1";
                Size[2] := BETFNLotLine."Field 2";
                Size[3] := BETFNLotLine."Field 3";
                Size[4] := BETFNLotLine."Field 4";
                Size[5] := BETFNLotLine."Field 5";
                Size[6] := BETFNLotLine."Field 6";
                Size[7] := BETFNLotLine."Field 7";
                Size[8] := BETFNLotLine."Field 8";
                Size[9] := BETFNLotLine."Field 9";
                Size[10] := BETFNLotLine."Field 10";
                Size[11] := BETFNLotLine."Field 11";
                Size[12] := BETFNLotLine."Field 12";
                Size[13] := BETFNLotLine."Field 13";
                Size[14] := BETFNLotLine."Field 14";
                Size[15] := BETFNLotLine."Field 15";
                Size[16] := BETFNLotLine."Field 16";
                Size[17] := BETFNLotLine."Field 17";
                Size[18] := BETFNLotLine."Field 18";
                Size[19] := BETFNLotLine."Field 19";
                Size[20] := BETFNLotLine."Field 20";
                SizeCounter := 0;
                for i := 1 to 20 do
                    if Size[i] = SizeCode_P then
                        SizeCounter := i;

                if SizeCounter = 0 then
                    exit(false);

                BETFNLotLine.SetRange("Line Type", BETFNLotLine."Line Type"::Colour);
                BETFNLotLine.SetRange(Colour, ColCode_P);
                if not BETFNLotLine.FindFirst() then
                    Found := false
                else begin
                    Clear(Qty);
                    if not Evaluate(Qty[1], BETFNLotLine."Field 1") then
                        Qty[1] := 0;
                    if not Evaluate(Qty[2], BETFNLotLine."Field 2") then
                        Qty[2] := 0;
                    if not Evaluate(Qty[3], BETFNLotLine."Field 3") then
                        Qty[3] := 0;
                    if not Evaluate(Qty[4], BETFNLotLine."Field 4") then
                        Qty[4] := 0;
                    if not Evaluate(Qty[5], BETFNLotLine."Field 5") then
                        Qty[5] := 0;
                    if not Evaluate(Qty[6], BETFNLotLine."Field 6") then
                        Qty[6] := 0;
                    if not Evaluate(Qty[7], BETFNLotLine."Field 7") then
                        Qty[7] := 0;
                    if not Evaluate(Qty[8], BETFNLotLine."Field 8") then
                        Qty[8] := 0;
                    if not Evaluate(Qty[9], BETFNLotLine."Field 9") then
                        Qty[9] := 0;
                    if not Evaluate(Qty[10], BETFNLotLine."Field 10") then
                        Qty[10] := 0;
                    if not Evaluate(Qty[11], BETFNLotLine."Field 11") then
                        Qty[11] := 0;
                    if not Evaluate(Qty[12], BETFNLotLine."Field 12") then
                        Qty[12] := 0;
                    if not Evaluate(Qty[13], BETFNLotLine."Field 13") then
                        Qty[13] := 0;
                    if not Evaluate(Qty[14], BETFNLotLine."Field 14") then
                        Qty[14] := 0;
                    if not Evaluate(Qty[15], BETFNLotLine."Field 15") then
                        Qty[15] := 0;
                    if not Evaluate(Qty[16], BETFNLotLine."Field 16") then
                        Qty[16] := 0;
                    if not Evaluate(Qty[17], BETFNLotLine."Field 17") then
                        Qty[17] := 0;
                    if not Evaluate(Qty[18], BETFNLotLine."Field 18") then
                        Qty[18] := 0;
                    if not Evaluate(Qty[19], BETFNLotLine."Field 19") then
                        Qty[19] := 0;
                    if not Evaluate(Qty[20], BETFNLotLine."Field 20") then
                        Qty[20] := 0;
                    if Qty[SizeCounter] = 0 then
                        Found := false;
                end;
            end;
        end;
    end;

    [Obsolete('#38558 replaced by CreateGTINCard. Switch to the new procedure immediately.', '26.3')]
    procedure CreateEANCard(LotHead_PT: Record "BET FN Lot Header")
    var
#pragma warning disable AL0432    
        BETFNEAN2: Record "BET FN EAN";
        BETFNEAN: Record "BET FN EAN";
#pragma warning restore AL0432
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNLotDetailLine: Record "BET FN Lot Detail Line";
        Item: Record Item;
        BETFNCreateVrntsAndMore: Codeunit "BET FN Create Vrnts And More";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        EANLodeLengthErr: Label 'EAN Code length has to be equal than 12 characters without checksum';
    begin
        Item.Get(LotHead_PT."Item No.");
        BETFNFashionSetup.Get();
        if BETFNFashionSetup."EAN Codes" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", BETFNFashionSetup.FieldNo("EAN Codes"));
        BETFNEAN2.Reset();
        BETFNEAN2.SetCurrentKey("Item No.");
        BETFNEAN2.SetRange("Item No.", LotHead_PT."Item No.");
        BETFNEAN2.SetRange("EAN Type", BETFNEAN2."EAN Type"::Lot);
        BETFNEAN2.SetRange("Size Run", LotHead_PT."Size Run");
        BETFNEAN2.SetRange("Lot Code", LotHead_PT."Lot Code");
        if BETFNEAN2.IsEmpty() then begin
            BETFNEAN.Init();
            BETFNEAN.Code := NoSeries.GetNextNo(BETFNFashionSetup."EAN Codes", WorkDate(), true);
            if StrLen(BETFNEAN.Code) > 12 then
                Error(EANLodeLengthErr);
#pragma warning disable AL0432                
            BETFNEAN.Code := BETFNCreateVrntsAndMore.CreateNewEAN(CopyStr(BETFNEAN.Code, 1, 12));
#pragma warning restore AL0432
            BETFNEAN."Size Run" := LotHead_PT."Size Run";
            BETFNEAN."EAN Type" := BETFNEAN."EAN Type"::Lot;

            BETFNEAN."Lot Code" := LotHead_PT."Lot Code";

            LotHead_PT.CalcFields(LotHead_PT."No. of Colours");
            if LotHead_PT."No. of Colours" = 1 then begin
                BETFNLotDetailLine.Reset();
                BETFNLotDetailLine.SetRange("Item No.", LotHead_PT."Item No.");
                BETFNLotDetailLine.SetRange("Lot Code", LotHead_PT."Lot Code");
                BETFNLotDetailLine.FindFirst();
                BETFNEAN."Colour Code" := BETFNLotDetailLine.Colour;
            end;
            BETFNEAN."Item No." := Item."No.";
            BETFNEAN."Vendor No." := Item."Vendor No.";
            BETFNEAN."Vendor Item No. 50" := Item."Vendor Item No.";

            BETFNEAN.Description := Item.Description;
            BETFNEAN.Season := Item."BET FN Season";
            BETFNEAN."Item Category Code" := Item."Item Category Code";
            BETFNEAN."Label Type" := Item."BET FN Label Type";
            BETFNEAN."No. Series" := BETFNFashionSetup."EAN Codes";

            BETFNEAN.Description := Item.Description;
            BETFNEAN.Season := Item."BET FN Season";

            BETFNEAN.Insert();
            "EAN-Code" := BETFNEAN.Code;
            Modify();
        end;
    end;

    procedure CreateGTINCard()
    var
        ItemReference2: Record "Item Reference";
        ItemReference: Record "Item Reference";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNLotDetailLine: Record "BET FN Lot Detail Line";
        Item: Record Item;
        BETFNCreateVrntsAndMore: Codeunit "BET FN Create Vrnts And More";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        EANLodeLengthErr: Label 'EAN Code length has to be equal than 12 characters without checksum';
    begin
        Item.Get(Rec."Item No.");

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        if BETFNFashionSetup."GTIN Codes" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", BETFNFashionSetup.FieldNo("GTIN Codes"));

        ItemReference2.Reset();
        ItemReference2.SetCurrentKey("Item No.");
        ItemReference2.SetRange("Item No.", Rec."Item No.");
        ItemReference2.SetRange("Reference Type", ItemReference2."Reference Type"::"BET FN Lot GTIN");
        ItemReference2.SetRange("BET FN Size Run", Rec."Size Run");
        ItemReference2.SetRange("Reference Type No.", Rec."Lot Code");

        if ItemReference2.IsEmpty() then begin
            ItemReference.Init();
            ItemReference."Reference No." := NoSeries.GetNextNo(BETFNFashionSetup."GTIN Codes", WorkDate(), true);

            if StrLen(ItemReference."Reference No.") > 12 then
                Error(EANLodeLengthErr);

            ItemReference."Reference No." := BETFNCreateVrntsAndMore.CreateNewGTIN(CopyStr(ItemReference."Reference No.", 1, 12));
            ItemReference."BET FN Size Run" := Rec."Size Run";
            ItemReference."Reference Type" := ItemReference."Reference Type"::"BET FN Lot GTIN";
            ItemReference."Reference Type No." := Rec."Lot Code";

            Rec.CalcFields("No. of Colours");

            if Rec."No. of Colours" = 1 then begin
                BETFNLotDetailLine.Reset();
                BETFNLotDetailLine.SetRange("Item No.", Rec."Item No.");
                BETFNLotDetailLine.SetRange("Lot Code", Rec."Lot Code");
                BETFNLotDetailLine.FindFirst();

                ItemReference."BET FN Colour" := BETFNLotDetailLine.Colour;
            end;

            ItemReference."Item No." := Item."No.";
            ItemReference.Description := Item.Description;
            ItemReference."BET FN No. Series" := BETFNFashionSetup."GTIN Codes";
            ItemReference.Insert();

            Rec."GTIN Code" := ItemReference."Reference No.";
            Rec.Modify();
        end;
    end;

    procedure ShortDescriptionCreate(ItemNo_P: Code[20]; LotCode_P: Code[10]) LotDescription: Text[200]
    var
        BETFNLotHeader: Record "BET FN Lot Header";
        BETFNLotLine2: Record "BET FN Lot Line";
        BETFNLotLine: Record "BET FN Lot Line";
        xColour: Code[35];
        LotTxt: Label '-th Lot';
        ColoursDescription: Text[200];
    begin
        LotDescription := '';
        if (LotCode_P = '') or (ItemNo_P = '') then
            exit;

        xColour := '';

        if BETFNLotHeader.Get(ItemNo_P, LotCode_P) then begin
            BETFNLotHeader.CalcFields(BETFNLotHeader."Quantity per Lot");
            if BETFNLotHeader."Packing Units" > 1 then
                LotDescription := CopyStr(Format(BETFNLotHeader."Packing Units") + ' x ', 1, 200);
            LotDescription := CopyStr(LotDescription + Format(BETFNLotHeader."Quantity per Lot") + LotTxt, 1, 200);

            if BETFNLotLine.FindFirst() then begin
                BETFNLotLine2.Reset();
                BETFNLotLine2.SetRange("Item No.", BETFNLotHeader."Item No.");
                BETFNLotLine2.SetRange("Lot Code", BETFNLotHeader."Lot Code");
                BETFNLotLine2.SetRange("Line Type", BETFNLotLine2."Line Type"::Colour);
                BETFNLotLine2.SetFilter(Colour, '<>%1', BETFNLotLine.Colour);
                if BETFNLotLine2.IsEmpty() then
                    LotDescription := CopyStr(LotDescription + DelChr(BETFNLotLine.Text, '>', ' '), 1, 200)
                else begin
                    BETFNLotLine2.SetRange(Colour);
                    BETFNLotLine2.SetCurrentKey("Item No.", "Line Type", "Lot Code", Colour);
                    if BETFNLotLine2.Find('-') then begin
                        repeat
                            if BETFNLotLine2.Colour <> xColour then begin
                                ColoursDescription := CopyStr(ColoursDescription + DelChr(BETFNLotLine2.Text, '>', ' ') + '/', 1, MaxStrLen(ColoursDescription));
                                xColour := BETFNLotLine2.Colour;
                            end
                        until BETFNLotLine2.Next() = 0;

                        ColoursDescription := DelChr(ColoursDescription, '>', '/');
                        LotDescription := CopyStr(LotDescription + ' ' + ColoursDescription, 1, 200);
                    end;
                end;
            end;
        end;

        LotDescription := CopyStr(LotDescription, 1, 23);  // Anzeige in Caption auf max 30 Zeichen begrenzt
    end;

    local procedure CheckLotDetailLines(LotHeader_PT: Record "BET FN Lot Header")
    var
        BETFNLotDetailLine: Record "BET FN Lot Detail Line";
        SizeRangeDeletionErr: Label 'You can not delete the size range. Ther are still lot lines.';
    begin
        if (LotHeader_PT."Size Run" = '') and (LotHeader_PT."Size Run Group" = '') then begin
            BETFNLotDetailLine.Reset();
            BETFNLotDetailLine.SetRange("Item No.", LotHeader_PT."Item No.");
            BETFNLotDetailLine.SetRange("Lot Code", LotHeader_PT."Lot Code");
            if not BETFNLotDetailLine.IsEmpty() then
                Error(SizeRangeDeletionErr);
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyLotHeader(Rec: Record "BET FN Lot Header"; xRec: Record "BET FN Lot Header"; var IsHandled: Boolean)
    begin
    end;
}

