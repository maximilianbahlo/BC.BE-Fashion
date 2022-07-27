/// <summary>
/// [distribution]
/// Modules: 
/// </summary>
table 5079310 "BET FN Distribution Line Purch"
{
    // BEDAV MTH 01.07.15 - Einbindung Filialklassen
    //                    - div. Optimierungen
    //                    - Erweiterung "Line Type" um ...,Shop Class Proposal,Blank
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV DAN 23.12.16 #802 Anpassung für Modul

    Caption = 'Distribution Line';
    DataCaptionFields = "Allocation Type", "Distribution No.";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Allocation Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Allocation Type';
            OptionCaption = 'Inventory,Purchase,Receipt';
            OptionMembers = Inventory,Purchase,Receipt;
        }
        field(2; "Distribution No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
        field(3; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
            OptionCaption = 'Size,Inventory,Distribute,Lot,Hold,Rest,Branch,Proposal,Shop Class Proposal,Blank,Lot Qty';
            OptionMembers = Size,Inventory,Distribute,Lot,Hold,Rest,Branch,Proposal,"Shop Class Proposal",Blank,"Lot Qty";
        }
        field(4; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(5; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(6; Ranking; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Ranking';
        }
        field(7; "Ranking %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Ranking %';
            Editable = false;
        }
        field(8; "Attached to"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to';
        }
        field(9; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(10; "Ranking Total"; Decimal)
        {

            CalcFormula = Sum("BET FN Distribution Line Purch".Ranking WHERE("Allocation Type" = FIELD("Allocation Type"),
                                                                          "Distribution No." = FIELD("Distribution No."),
                                                                          "Line Type" = FILTER(Branch),
                                                                          "Attached to" = FIELD("Attached to")));
            Caption = 'Ranking Total';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "Packing Units"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Packing Units';

            trigger OnValidate()
            var
                DistribLine_LT: Record "BET FN Distribution Line Purch";
                xDistribLine_LT: Record "BET FN Distribution Line Purch";
            begin
                DistribLine_LT.Reset();
                DistribLine_LT.SetRange("Allocation Type", "Allocation Type");
                DistribLine_LT.SetRange("Distribution No.", "Distribution No.");
                DistribLine_LT.SetRange("Line Type", DistribLine_LT."Line Type"::Lot);
                DistribLine_LT.SetRange("Attached to", "Attached to");
                if DistribLine_LT.Find('-') and (DistribLine_LT."Packing Units" = 0) then begin
                    DistribHeader_GT.Get("Allocation Type", "Distribution No.");

                    Clear(ItemDistributionMgt_GC);
                    ItemDistributionMgt_GC.DistributeLots(DistribHeader_GT);
                end;

                if "Line Type" = "Line Type"::Branch then begin
                    xDistribLine_LT := xRec;

                    Clear(ItemDistributionMgt_GC);
                    ItemDistributionMgt_GC.CalculateBranchLineLotQty(Rec);
                    // BEDAV MTH 01.07.15 ...
                    // CalculateRestLine(xDistribLine_LT,NewDistribLine_LT);
                    ItemDistributionMgt_GC.CalculateRestLine(xDistribLine_LT, Rec);
                    // ... BEDAV MTH 01.07.15
                end;
            end;
        }
        field(12; Category; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Category';
            OptionCaption = ' ,F,A,B,L,E,D';
            OptionMembers = " ",F,A,B,L,E,D;
        }
        field(13; "Qty. (Distributed)"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. (Distributed)';
        }
        field(14; "Direct Shipment"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Direct Shipment';
        }
        field(15; "Purchase Order Created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Order Created';
            Editable = false;
        }
        field(16; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            Editable = false;
            TableRelation = if ("Purchase Order Created" = CONST(true)) "Purchase Header"."No." WHERE("Document Type" = CONST(Order))
            else
            if ("Transfer Order Created" = CONST(true)) "Transfer Header"."No.";
        }
        field(17; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            Editable = false;
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(18; "Distribute from Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Distribute from Location Code';
            Editable = false;
            TableRelation = Location;
        }
        field(19; Stored; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Stored';
            Editable = false;
        }
        field(20; "Qty. Proposal"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Qty. Proposal';

            trigger OnValidate()
            var
                ProposalNoDoesNotExistErr: Label 'Proposal No. not exists.';
            begin

                Clear(ItemDistributionMgt_GC);
                if "Qty. Proposal" <> 0 then begin
                    if not CheckQtyProposal(Rec) then
                        Error(ProposalNoDoesNotExistErr);
                    Validate("Numbers Of Qty. Proposal", 1);
                end else
                    Validate("Numbers Of Qty. Proposal", 0);
            end;
        }
        field(21; "Numbers Of Qty. Proposal"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Numbers Of Qty. Proposal';

            trigger OnValidate()
            begin
                Clear(ItemDistributionMgt_GC);
                if "Line Type" = "Line Type"::Branch then
                    ItemDistributionMgt_GC.CalculateQtyProposal(Rec);
            end;
        }
        field(22; Sorting; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sorting';
        }
        field(23; "Minus Qty."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Minus Qty.';
        }
        field(24; "Shop Class Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Filialklassencode';
            TableRelation = if ("Line Type" = CONST(Branch)) "BET FN Shop Class Assgd"."Shop Class Code" WHERE("Location Code" = FIELD("Location Code"))
            else
            if ("Line Type" = CONST("Shop Class Proposal")) "BET FN Shop Classification".Code;
        }
        field(25; "Transfer Order Created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Order Created';
            Editable = false;
        }
        field(26; "Lot Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Code';
            TableRelation = "BET FN Lot Header"."Lot Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(27; "Lot Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Lot Quantity';
            DecimalPlaces = 0 : 2;
        }
        field(199; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned" WHERE("Item No." = FIELD("Item No."));
        }
        field(200; "Field 1"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 1';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 1" := ''
                    else begin
                        FormatValue("Field 1", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 1"));
            end;
        }
        field(201; "Field 2"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 2';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 2" := ''
                    else begin
                        FormatValue("Field 2", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 2"));
            end;
        }
        field(202; "Field 3"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 3';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 3" := ''
                    else begin
                        FormatValue("Field 3", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 3"));
            end;
        }
        field(203; "Field 4"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 4';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 4" := ''
                    else begin
                        FormatValue("Field 4", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 4"));
            end;
        }
        field(204; "Field 5"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 5';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 5" := ''
                    else begin
                        FormatValue("Field 5", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 5"));
            end;
        }
        field(205; "Field 6"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 6';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 6" := ''
                    else begin
                        FormatValue("Field 6", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 6"));
            end;
        }
        field(206; "Field 7"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 7';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 7" := ''
                    else begin
                        FormatValue("Field 7", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 7"));
            end;
        }
        field(207; "Field 8"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 8';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 8" := ''
                    else begin
                        FormatValue("Field 8", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 8"));
            end;
        }
        field(208; "Field 9"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 9';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 9" := ''
                    else begin
                        FormatValue("Field 9", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 9"));
            end;
        }
        field(209; "Field 10"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 10';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 10" := ''
                    else begin
                        FormatValue("Field 10", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 10"));
            end;
        }
        field(210; "Field 11"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 11';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 11" := ''
                    else begin
                        FormatValue("Field 11", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 11"));
            end;
        }
        field(211; "Field 12"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 12';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 12" := ''
                    else begin
                        FormatValue("Field 12", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 12"));
            end;
        }
        field(212; "Field 13"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 13';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 13" := ''
                    else begin
                        FormatValue("Field 13", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 13"));
            end;
        }
        field(213; "Field 14"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 14';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 14" := ''
                    else begin
                        FormatValue("Field 14", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 14"));
            end;
        }
        field(214; "Field 15"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 15';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 15" := ''
                    else begin
                        FormatValue("Field 15", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 15"));
            end;
        }
        field(215; "Field 16"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 16';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 16" := ''
                    else begin
                        FormatValue("Field 16", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 16"));
            end;
        }
        field(216; "Field 17"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 17';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 17" := ''
                    else begin
                        FormatValue("Field 17", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 17"));
            end;
        }
        field(217; "Field 18"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 18';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 18" := ''
                    else begin
                        FormatValue("Field 18", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 18"));
            end;
        }
        field(218; "Field 19"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 19';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 19" := ''
                    else begin
                        FormatValue("Field 19", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 19"));
            end;
        }
        field(219; "Field 20"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 20';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 20" := ''
                    else begin
                        FormatValue("Field 20", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 20"));
            end;
        }
        field(220; "Field 21"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 21';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 21" := ''
                    else begin
                        FormatValue("Field 21", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 21"));
            end;
        }
        field(221; "Field 22"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 22';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 22" := ''
                    else begin
                        FormatValue("Field 22", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 22"));
            end;
        }
        field(222; "Field 23"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 23';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 23" := ''
                    else begin
                        FormatValue("Field 23", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 23"));
            end;
        }
        field(223; "Field 24"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 24';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 24" := ''
                    else begin
                        FormatValue("Field 24", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 24"));
            end;
        }
        field(224; "Field 25"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 25';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 25" := ''
                    else begin
                        FormatValue("Field 25", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 25"));
            end;
        }
        field(225; "Field 26"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 26';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 26" := ''
                    else begin
                        FormatValue("Field 26", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 26"));
            end;
        }
        field(226; "Field 27"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 27';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 27" := ''
                    else begin
                        FormatValue("Field 27", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 27"));
            end;
        }
        field(227; "Field 28"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 28';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 28" := ''
                    else begin
                        FormatValue("Field 28", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 28"));
            end;
        }
        field(228; "Field 29"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 29';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 29" := ''
                    else begin
                        FormatValue("Field 29", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 29"));
            end;
        }
        field(229; "Field 30"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 30';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 30" := ''
                    else begin
                        FormatValue("Field 30", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 30"));
            end;
        }
        field(230; "Field 31"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 31';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 31" := ''
                    else begin
                        FormatValue("Field 31", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 31"));
            end;
        }
        field(231; "Field 32"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 32';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 32" := ''
                    else begin
                        FormatValue("Field 32", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 32"));
            end;
        }
        field(232; "Field 33"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 33';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 33" := ''
                    else begin
                        FormatValue("Field 33", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 33"));
            end;
        }
        field(233; "Field 34"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 34';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 34" := ''
                    else begin
                        FormatValue("Field 34", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 34"));
            end;
        }
        field(234; "Field 35"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 35';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 35" := ''
                    else begin
                        FormatValue("Field 35", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 35"));
            end;
        }
        field(235; "Field 36"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 36';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 36" := ''
                    else begin
                        FormatValue("Field 36", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 36"));
            end;
        }
        field(236; "Field 37"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 37';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 37" := ''
                    else begin
                        FormatValue("Field 37", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 37"));
            end;
        }
        field(237; "Field 38"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 38';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 38" := ''
                    else begin
                        FormatValue("Field 38", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 38"));
            end;
        }
        field(238; "Field 39"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 39';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 39" := ''
                    else begin
                        FormatValue("Field 39", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 39"));
            end;
        }
        field(239; "Field 40"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 40';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 40" := ''
                    else begin
                        FormatValue("Field 40", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 40"));
            end;
        }
    }

    keys
    {
        key(Key1; "Allocation Type", "Distribution No.", "Line Type", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Attached to")
        {
            SumIndexFields = Ranking;
        }
        key(Key3; "Allocation Type", "Distribution No.", "Line Type", Ranking, "Line No.", "Attached to")
        {
        }
        key(Key4; "Allocation Type", "Distribution No.", "Line No.", "Line Type")
        {
        }
        key(Key5; "Allocation Type", "Distribution No.", "Line Type", Ranking, Sorting, "Attached to")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        TestField(Stored, false);
    end;

    trigger OnModify()
    var
        InputNotPossibleErr: Label 'Input is here not possible.';
    begin
        TestField(Stored, false);

        DistribHeader_GT.Get("Allocation Type", "Distribution No.");
        DistribHeader_GT.TestField(Stored, false);

        if ("Line Type" <> "Line Type"::Branch) and
           ("Line Type" <> "Line Type"::Proposal) and
           ("Line Type" <> "Line Type"::"Shop Class Proposal") and
           ("Line Type" <> "Line Type"::Lot)
        then begin
            Error(InputNotPossibleErr);
        end;
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        DistribHeader_GT: Record "BET FN Distribution Hdr Purch";
        ItemDistributionMgt_GC: Codeunit "BET FN Item Distribution Mgt";

    local procedure CheckQtyProposal(DistributionLine_PT: Record "BET FN Distribution Line Purch"): Boolean
    var
        QtyPurposeLine_LT: Record "BET FN Distribution Line Purch";
    begin
        QtyPurposeLine_LT.Reset();
        QtyPurposeLine_LT.SetRange("Allocation Type", DistributionLine_PT."Allocation Type");
        QtyPurposeLine_LT.SetRange("Distribution No.", DistributionLine_PT."Distribution No.");
        QtyPurposeLine_LT.SetRange("Line Type", QtyPurposeLine_LT."Line Type"::Proposal);
        QtyPurposeLine_LT.SetRange("Attached to", DistributionLine_PT."Attached to");
        QtyPurposeLine_LT.SetRange("Qty. Proposal", DistributionLine_PT."Qty. Proposal");
        exit(not QtyPurposeLine_LT.IsEmpty());
    end;

    procedure FormatValue(var Value_P: Code[30]; IsQuantity_P: Boolean)
    var
        DecimalBuffer_L: Decimal;
    begin
        if not Evaluate(DecimalBuffer_L, Value_P) or (DecimalBuffer_L <= 0) then
            Value_P := ''
        else begin
            if IsQuantity_P then
                Value_P := Format(DecimalBuffer_L)
            else
                Value_P := Format(DecimalBuffer_L, 10, '<precision,2:2><Sign><Integer><Decimals>');

            if Value_P = '0' then
                Value_P := '';
        end;
    end;
}

