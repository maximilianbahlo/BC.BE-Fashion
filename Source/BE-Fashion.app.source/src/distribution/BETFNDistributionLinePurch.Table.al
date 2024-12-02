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
            Caption = 'Allocation Type';
            OptionCaption = 'Inventory,Purchase,Receipt';
            OptionMembers = Inventory,Purchase,Receipt;
            ToolTip = 'Specifies the Allocation Type.';
        }
        field(2; "Distribution No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the Distribution No.';
        }
        field(3; "Line Type"; Option)
        {
            Caption = 'Line Type';
            OptionCaption = 'Size,Inventory,Distribute,Lot,Hold,Rest,Branch,Proposal,Shop Class Proposal,Blank,Lot Qty';
            OptionMembers = Size,Inventory,Distribute,Lot,Hold,Rest,Branch,Proposal,"Shop Class Proposal",Blank,"Lot Qty";
            ToolTip = 'Specifies the Line Type.';
        }
        field(4; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the Line No.';
        }
        field(5; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
        }
        field(6; Ranking; Decimal)
        {
            BlankZero = true;
            Caption = 'Ranking';
            ToolTip = 'Specifies the Ranking.';
        }
        field(7; "Ranking %"; Decimal)
        {
            BlankZero = true;
            Caption = 'Ranking %';
            Editable = false;
            ToolTip = 'Specifies the Ranking %.';
        }
        field(8; "Attached to"; Integer)
        {
            Caption = 'Attached to';
            ToolTip = 'Specifies the attachment target.';
        }
        field(9; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(10; "Ranking Total"; Decimal)
        {

            CalcFormula = sum("BET FN Distribution Line Purch".Ranking where("Allocation Type" = field("Allocation Type"),
                                                                          "Distribution No." = field("Distribution No."),
                                                                          "Line Type" = filter(Branch),
                                                                          "Attached to" = field("Attached to")));
            Caption = 'Ranking Total';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Ranking Total.';
        }
        field(11; "Packing Units"; Integer)
        {
            BlankZero = true;
            Caption = 'Packing Units';
            ToolTip = 'Specifies the Packing Units.';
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
                if DistribLine_LT.FindFirst() and (DistribLine_LT."Packing Units" = 0) then begin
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
            Caption = 'Category';
            OptionCaption = ' ,F,A,B,L,E,D';
            OptionMembers = " ",F,A,B,L,E,D;
        }
        field(13; "Qty. (Distributed)"; Boolean)
        {
            Caption = 'Qty. (Distributed)';
        }
        field(14; "Direct Shipment"; Boolean)
        {
            Caption = 'Direct Shipment';
            ToolTip = 'Specifies if a direct shipment is used.';
        }
        field(15; "Purchase Order Created"; Boolean)
        {
            Caption = 'Purchase Order Created';
            Editable = false;
            ToolTip = 'Specifies if a purchase order was created.';
        }
        field(16; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            Editable = false;
            TableRelation = if ("Purchase Order Created" = const(true)) "Purchase Header"."No." where("Document Type" = const(Order))
            else
            if ("Transfer Order Created" = const(true)) "Transfer Header"."No.";
            ToolTip = 'Specifies the Document No.';
        }
        field(17; Colour; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            Editable = false;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(18; "Distribute from Location Code"; Code[10])
        {
            Caption = 'Distribute from Location Code';
            Editable = false;
            TableRelation = Location;
        }
        field(19; Stored; Boolean)
        {
            Caption = 'Stored';
            Editable = false;
            ToolTip = 'Specifies if Stored.';
        }
        field(20; "Qty. Proposal"; Integer)
        {
            BlankZero = true;
            Caption = 'Qty. Proposal';
            ToolTip = 'Specifies the quantity proposal.';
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
            BlankZero = true;
            Caption = 'Numbers Of Qty. Proposal';
            ToolTip = 'Specifies the Numbers Of quantity proposals.';
            trigger OnValidate()
            begin
                Clear(ItemDistributionMgt_GC);
                if "Line Type" = "Line Type"::Branch then
                    ItemDistributionMgt_GC.CalculateQtyProposal(Rec);
            end;
        }
        field(22; Sorting; Integer)
        {
            Caption = 'Sorting';
        }
        field(23; "Minus Qty."; Boolean)
        {
            Caption = 'Minus Qty.';
        }
        field(24; "Shop Class Code"; Code[10])
        {
            Caption = 'Filialklassencode';
            TableRelation = if ("Line Type" = const(Branch)) "BET FN Shop Class Assgd"."Shop Class Code" where("Location Code" = field("Location Code"))
            else
            if ("Line Type" = const("Shop Class Proposal")) "BET FN Shop Classification".Code;
            ToolTip = 'Specifies the Shop Class Code.';
        }
        field(25; "Transfer Order Created"; Boolean)
        {
            Caption = 'Transfer Order Created';
            Editable = false;
            ToolTip = 'Specifies the a transfer order was created.';
        }
        field(26; "Lot Code"; Code[10])
        {
            Caption = 'Lot Code';
            TableRelation = "BET FN Lot Header"."Lot Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Lot Code.';
        }
        field(27; "Lot Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Lot Quantity';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the Lot Quantity.';
        }
        field(199; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(200; "Field 1"; Code[10])
        {
            Caption = 'Size 1';
            ToolTip = 'Specifies the Field 1.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 1" := ''
                    else begin
                        FormatValue2("Field 1", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 1"));
            end;
        }
        field(201; "Field 2"; Code[10])
        {
            Caption = 'Size 2';
            ToolTip = 'Specifies the Field 2.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 2" := ''
                    else begin
                        FormatValue2("Field 2", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 2"));
            end;
        }
        field(202; "Field 3"; Code[10])
        {
            Caption = 'Size 3';
            ToolTip = 'Specifies the Field 3.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 3" := ''
                    else begin
                        FormatValue2("Field 3", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 3"));
            end;
        }
        field(203; "Field 4"; Code[10])
        {
            Caption = 'Size 4';
            ToolTip = 'Specifies the Field 4.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 4" := ''
                    else begin
                        FormatValue2("Field 4", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 4"));
            end;
        }
        field(204; "Field 5"; Code[10])
        {
            Caption = 'Size 5';
            ToolTip = 'Specifies the Field 5.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 5" := ''
                    else begin
                        FormatValue2("Field 5", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 5"));
            end;
        }
        field(205; "Field 6"; Code[10])
        {
            Caption = 'Size 6';
            ToolTip = 'Specifies the Field 6.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 6" := ''
                    else begin
                        FormatValue2("Field 6", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 6"));
            end;
        }
        field(206; "Field 7"; Code[10])
        {
            Caption = 'Size 7';
            ToolTip = 'Specifies the Field 7.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 7" := ''
                    else begin
                        FormatValue2("Field 7", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 7"));
            end;
        }
        field(207; "Field 8"; Code[10])
        {
            Caption = 'Size 8';
            ToolTip = 'Specifies the Field 8.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 8" := ''
                    else begin
                        FormatValue2("Field 8", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 8"));
            end;
        }
        field(208; "Field 9"; Code[10])
        {
            Caption = 'Size 9';
            ToolTip = 'Specifies the Field 9.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 9" := ''
                    else begin
                        FormatValue2("Field 9", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 9"));
            end;
        }
        field(209; "Field 10"; Code[10])
        {
            Caption = 'Size 10';
            ToolTip = 'Specifies the Field 10.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 10" := ''
                    else begin
                        FormatValue2("Field 10", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 10"));
            end;
        }
        field(210; "Field 11"; Code[10])
        {
            Caption = 'Size 11';
            ToolTip = 'Specifies the Field 11.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 11" := ''
                    else begin
                        FormatValue2("Field 11", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 11"));
            end;
        }
        field(211; "Field 12"; Code[10])
        {
            Caption = 'Size 12';
            ToolTip = 'Specifies the Field 12.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 12" := ''
                    else begin
                        FormatValue2("Field 12", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 12"));
            end;
        }
        field(212; "Field 13"; Code[10])
        {
            Caption = 'Size 13';
            ToolTip = 'Specifies the Field 13.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 13" := ''
                    else begin
                        FormatValue2("Field 13", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 13"));
            end;
        }
        field(213; "Field 14"; Code[10])
        {
            Caption = 'Size 14';
            ToolTip = 'Specifies the Field 14.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 14" := ''
                    else begin
                        FormatValue2("Field 14", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 14"));
            end;
        }
        field(214; "Field 15"; Code[10])
        {
            Caption = 'Size 15';
            ToolTip = 'Specifies the Field 15.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 15" := ''
                    else begin
                        FormatValue2("Field 15", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 15"));
            end;
        }
        field(215; "Field 16"; Code[10])
        {
            Caption = 'Size 16';
            ToolTip = 'Specifies the Field 16.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 16" := ''
                    else begin
                        FormatValue2("Field 16", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 16"));
            end;
        }
        field(216; "Field 17"; Code[10])
        {
            Caption = 'Size 17';
            ToolTip = 'Specifies the Field 17.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 17" := ''
                    else begin
                        FormatValue2("Field 17", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 17"));
            end;
        }
        field(217; "Field 18"; Code[10])
        {
            Caption = 'Size 18';
            ToolTip = 'Specifies the Field 18.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 18" := ''
                    else begin
                        FormatValue2("Field 18", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 18"));
            end;
        }
        field(218; "Field 19"; Code[10])
        {
            Caption = 'Size 19';
            ToolTip = 'Specifies the Field 19.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 19" := ''
                    else begin
                        FormatValue2("Field 19", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 19"));
            end;
        }
        field(219; "Field 20"; Code[10])
        {
            Caption = 'Size 20';
            ToolTip = 'Specifies the Field 20.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 20" := ''
                    else begin
                        FormatValue2("Field 20", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 20"));
            end;
        }
        field(220; "Field 21"; Code[10])
        {
            Caption = 'Size 21';
            ToolTip = 'Specifies the Field 21.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 21" := ''
                    else begin
                        FormatValue2("Field 21", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 21"));
            end;
        }
        field(221; "Field 22"; Code[10])
        {
            Caption = 'Size 22';
            ToolTip = 'Specifies the Field 22.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 22" := ''
                    else begin
                        FormatValue2("Field 22", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 22"));
            end;
        }
        field(222; "Field 23"; Code[10])
        {
            Caption = 'Size 23';
            ToolTip = 'Specifies the Field 23.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 23" := ''
                    else begin
                        FormatValue2("Field 23", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 23"));
            end;
        }
        field(223; "Field 24"; Code[10])
        {
            Caption = 'Size 24';
            ToolTip = 'Specifies the Field 24.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 24" := ''
                    else begin
                        FormatValue2("Field 24", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 24"));
            end;
        }
        field(224; "Field 25"; Code[10])
        {
            Caption = 'Size 25';
            ToolTip = 'Specifies the Field 25.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 25" := ''
                    else begin
                        FormatValue2("Field 25", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 25"));
            end;
        }
        field(225; "Field 26"; Code[10])
        {
            Caption = 'Size 26';
            ToolTip = 'Specifies the Field 26.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 26" := ''
                    else begin
                        FormatValue2("Field 26", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 26"));
            end;
        }
        field(226; "Field 27"; Code[10])
        {
            Caption = 'Size 27';
            ToolTip = 'Specifies the Field 27.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 27" := ''
                    else begin
                        FormatValue2("Field 27", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 27"));
            end;
        }
        field(227; "Field 28"; Code[10])
        {
            Caption = 'Size 28';
            ToolTip = 'Specifies the Field 28.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 28" := ''
                    else begin
                        FormatValue2("Field 28", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 28"));
            end;
        }
        field(228; "Field 29"; Code[10])
        {
            Caption = 'Size 29';
            ToolTip = 'Specifies the Field 29.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 29" := ''
                    else begin
                        FormatValue2("Field 29", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 29"));
            end;
        }
        field(229; "Field 30"; Code[10])
        {
            Caption = 'Size 30';
            ToolTip = 'Specifies the Field 30.';
            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 30" := ''
                    else begin
                        FormatValue2("Field 30", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 30"));
            end;
        }
        field(230; "Field 31"; Code[10])
        {
            Caption = 'Size 31';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 31" := ''
                    else begin
                        FormatValue2("Field 31", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 31"));
            end;
        }
        field(231; "Field 32"; Code[10])
        {
            Caption = 'Size 32';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 32" := ''
                    else begin
                        FormatValue2("Field 32", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 32"));
            end;
        }
        field(232; "Field 33"; Code[10])
        {
            Caption = 'Size 33';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 33" := ''
                    else begin
                        FormatValue2("Field 33", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 33"));
            end;
        }
        field(233; "Field 34"; Code[10])
        {
            Caption = 'Size 34';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 34" := ''
                    else begin
                        FormatValue2("Field 34", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 34"));
            end;
        }
        field(234; "Field 35"; Code[10])
        {
            Caption = 'Size 35';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 35" := ''
                    else begin
                        FormatValue2("Field 35", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 35"));
            end;
        }
        field(235; "Field 36"; Code[10])
        {
            Caption = 'Size 36';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 36" := ''
                    else begin
                        FormatValue2("Field 36", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 36"));
            end;
        }
        field(236; "Field 37"; Code[10])
        {
            Caption = 'Size 37';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 37" := ''
                    else begin
                        FormatValue2("Field 37", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 37"));
            end;
        }
        field(237; "Field 38"; Code[10])
        {
            Caption = 'Size 38';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 38" := ''
                    else begin
                        FormatValue2("Field 38", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 38"));
            end;
        }
        field(238; "Field 39"; Code[10])
        {
            Caption = 'Size 39';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 39" := ''
                    else begin
                        FormatValue2("Field 39", true);
                        ItemDistributionMgt_GC.CalculateRestLine(xRec, Rec);
                    end;

                if "Line Type" = "Line Type"::"Shop Class Proposal" then
                    ItemDistributionMgt_GC.CalcBranchLineShopClass(Rec, FieldNo("Field 39"));
            end;
        }
        field(239; "Field 40"; Code[10])
        {
            Caption = 'Size 40';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    if "Location Code" = '' then
                        "Field 40" := ''
                    else begin
                        FormatValue2("Field 40", true);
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
            IncludedFields = Ranking;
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
        then
            Error(InputNotPossibleErr);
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

    /// <summary>
    /// FormatValue.
    /// </summary>
    /// <param name="Value_P">VAR Code[30].</param>
    /// <param name="IsQuantity_P">Boolean.</param>
    [Obsolete('#33097 Pending Removal - procedure will be replaced by FormatValue2 - Local Function', '24.4')]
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

    local procedure FormatValue2(var Value_P: Code[10]; IsQuantity_P: Boolean)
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

