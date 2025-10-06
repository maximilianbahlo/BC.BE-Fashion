/// <summary>
/// [distribution]
/// Modules: 
/// </summary>
table 5079292 "BET FN Distribution Line Sale"
{

    Caption = 'Distribution Sale';
    DataCaptionFields = "Allocation Type", "Distribution No.";
    DrillDownPageId = "BET FN Distribution Ln Ord Lt";
    LookupPageId = "BET FN Distribution Ln Ord Lt";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    Permissions = tabledata "BET FN Distribution Hdr Sale" = r,
                      tabledata "BET FN Distribution Line Sale" = rmid,
                      tabledata "BET FN Lot Line" = r,
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "BET FN Sizes Assigned" = r,
                      tabledata "Item" = r,
                      tabledata "Location" = r,
                      tabledata "Sales Header" = rd;

    fields
    {
        field(1; "Allocation Type"; Option)
        {
            Caption = 'Allocation Type';
            Editable = false;
            OptionCaption = 'Inventory,Receivable';
            OptionMembers = Inventory,Receivable;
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
            OptionCaption = 'Size,Inventory,Distribute,Lot,Hold,Rest,Branch,Proposal, ,Item,Size Run,Colour,Branch Lot';
            OptionMembers = Size,Inventory,Distribute,Lot,Hold,Rest,Branch,Proposal," ",Item,"Size Run",Colour,"Branch Lot";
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
        }
        field(7; "Ranking %"; Decimal)
        {
            BlankZero = true;
            Caption = 'Ranking %';
            Editable = false;
        }
        field(8; "Attached to"; Integer)
        {
            Caption = 'Attached to';
            ToolTip = 'Specifies the Line No. where this line is attached to.';
        }
        field(9; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(10; "Ranking Total"; Decimal)
        {

            CalcFormula = sum("BET FN Distribution Line Sale".Ranking where("Allocation Type" = field("Allocation Type"),
                                                                      "Distribution No." = field("Distribution No."),
                                                                      "Line Type" = filter(Branch),
                                                                      "Attached to" = field("Attached to")));
            Caption = 'Ranking Total';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "Packing Units"; Integer)
        {
            BlankZero = true;
            Caption = 'Packing Units';

            trigger OnValidate()
            var
                DistribHeaderLoc: Record "BET FN Distribution Hdr Sale";
                DistribLineLoc: Record "BET FN Distribution Line Sale";
            begin
                DistribLineLoc.SetRange("Allocation Type", "Allocation Type");
                DistribLineLoc.SetRange("Distribution No.", "Distribution No.");
                DistribLineLoc.SetRange("Line Type", DistribLineLoc."Line Type"::Lot);
                DistribLineLoc.SetRange("Attached to", "Attached to");
                if DistribLineLoc.FindFirst() and (DistribLineLoc."Packing Units" = 0) then begin
                    DistribHeaderLoc.Get("Allocation Type", "Distribution No.");
                    CalculateLotQty(DistribHeaderLoc);
                end;


                if "Line Type" = "Line Type"::Branch then begin
                    xDistribLine_GT := xRec;
                    CalculateBranchLineLotQty(Rec, true);
                    DistribHeaderLoc.Get("Allocation Type", "Distribution No.");
                    CalculateRestLine(xDistribLine_GT, NewDistribLine_GT);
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
        field(14; "Ship directly"; Boolean)
        {
            Caption = 'Ship directly';
            ToolTip = 'Specifies the Ship directly.';
        }
        field(15; "Order Created"; Boolean)
        {
            Caption = 'Sales Order Created';
            Editable = false;
            ToolTip = 'Specifies the Order Created.';
        }
        field(16; "Order No."; Code[20])
        {
            Caption = 'Sales Order No.';
            Editable = false;
            TableRelation = "Sales Header"."No." where("Document Type" = const(Order));
            ToolTip = 'Specifies the Order No.';
            trigger OnValidate()
            var
                SalesheaderLoc: Record "Sales Header";
            begin
                if "Order No." = '' then begin
                    if SalesheaderLoc.Get(SalesheaderLoc."Document Type"::Order, xRec."Order No.") then begin
                        SalesheaderLoc.Delete(true);
                        "Order Created" := false;
                    end;
                end else
                    "Order No." := xRec."Order No.";
            end;
        }
        field(17; Colour; Code[35])
        {
            Caption = 'Colour Code';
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
        field(20; "Qty. Proposal"; Integer)
        {
            BlankZero = true;
            Caption = 'Qty. Proposal';

            trigger OnValidate()
            var
                ProposalNoExistsErr: Label 'Proposal No. not exists.';
            begin
                if "Qty. Proposal" <> 0 then
                    if not CheckQtyProposal(Rec) then
                        Error(ProposalNoExistsErr);
                Validate("Numbers Of Qty. Proposal", 1);
            end;
        }
        field(21; "Numbers Of Qty. Proposal"; Integer)
        {
            BlankZero = true;
            Caption = 'Numbers Of Qty. Proposal';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Branch then
                    CalculateQtyProposal(Rec);
            end;
        }
        field(22; "Sorting"; Integer)
        {
            Caption = 'Sorting';
            ToolTip = 'Specifies the Sorting.';
        }
        field(23; "Shipment Date"; Date)
        {
            Caption = 'Shipment Date';
            ToolTip = 'Specifies the Shipment Date.';
        }
        field(24; "Branch No."; Code[20])
        {
            Caption = 'Branch No.';
        }
        field(25; Description; Text[150])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(26; Lot; Code[10])
        {
            Caption = 'Lot';
            TableRelation = "BET FN Lot Header"."Lot Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Lot.';
            trigger OnValidate()
            begin
                TestField("Line Type", "Line Type"::Branch);
            end;
        }
        field(27; "Lot Quantity"; Decimal)
        {
            Caption = 'Lot Quantity';
            ToolTip = 'Specifies the Lot Quantity.';
            trigger OnValidate()
            begin
                TestField("Line Type", "Line Type"::Branch);
                LotsDistribution(Rec);
            end;
        }
        field(100; "Document Type"; Enum "Sales Document Type")
        {
            Caption = 'Document Type';
            Editable = false;
        }
        field(101; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            Editable = false;
            TableRelation = "Sales Header"."No." where("Document Type" = field("Document Type"));
        }
        field(102; "Sell-to Customer No."; Code[20])
        {
            Caption = 'Sell-to Customer No.';
            TableRelation = Customer;
        }
        field(103; "Item Allocation Type"; Option)
        {
            Caption = 'Item Allocation Type';
            OptionCaption = 'Size,Lot';
            OptionMembers = Size,Lot,Branch;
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
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 1" := ''
                    else begin
                        FormatValue2("Field 1", true);
                        CalcRestQty(FieldNo("Field 1"), "Field 1");
                    end;
            end;
        }
        field(201; "Field 2"; Code[10])
        {
            Caption = 'Size 2';
            ToolTip = 'Specifies the Field 2.';
            trigger OnValidate()
            begin
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 2" := ''
                    else begin
                        FormatValue2("Field 2", true);
                        CalcRestQty(FieldNo("Field 2"), "Field 2");
                    end;
            end;
        }
        field(202; "Field 3"; Code[10])
        {
            Caption = 'Size 3';
            ToolTip = 'Specifies the Field 3.';
            trigger OnValidate()
            begin
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 3" := ''
                    else begin
                        FormatValue2("Field 3", true);
                        CalcRestQty(FieldNo("Field 3"), "Field 3");
                    end;
            end;
        }
        field(203; "Field 4"; Code[10])
        {
            Caption = 'Size 4';
            ToolTip = 'Specifies the Field 4.';
            trigger OnValidate()
            begin
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 4" := ''
                    else begin
                        FormatValue2("Field 4", true);
                        CalcRestQty(FieldNo("Field 4"), "Field 4");
                    end;
            end;
        }
        field(204; "Field 5"; Code[10])
        {
            Caption = 'Size 5';
            ToolTip = 'Specifies the Field 5.';
            trigger OnValidate()
            begin
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 5" := ''
                    else begin
                        FormatValue2("Field 5", true);
                        CalcRestQty(FieldNo("Field 5"), "Field 5");
                    end;
            end;
        }
        field(205; "Field 6"; Code[10])
        {
            Caption = 'Size 6';
            ToolTip = 'Specifies the Field 6.';
            trigger OnValidate()
            begin
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 6" := ''
                    else begin
                        FormatValue2("Field 6", true);
                        CalcRestQty(FieldNo("Field 6"), "Field 6");
                    end;
            end;
        }
        field(206; "Field 7"; Code[10])
        {
            Caption = 'Size 7';
            ToolTip = 'Specifies the Field 7.';
            trigger OnValidate()
            begin
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 7" := ''
                    else begin
                        FormatValue2("Field 7", true);
                        CalcRestQty(FieldNo("Field 7"), "Field 7");
                    end;
            end;
        }
        field(207; "Field 8"; Code[10])
        {
            Caption = 'Size 8';
            ToolTip = 'Specifies the Field 8.';
            trigger OnValidate()
            begin
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 8" := ''
                    else begin
                        FormatValue2("Field 8", true);
                        CalcRestQty(FieldNo("Field 8"), "Field 8");
                    end;
            end;
        }
        field(208; "Field 9"; Code[10])
        {
            Caption = 'Size 9';
            ToolTip = 'Specifies the Field 9.';
            trigger OnValidate()
            begin
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 9" := ''
                    else begin
                        FormatValue2("Field 9", true);
                        CalcRestQty(FieldNo("Field 9"), "Field 9");
                    end;
            end;
        }
        field(209; "Field 10"; Code[10])
        {
            Caption = 'Size 10';
            ToolTip = 'Specifies the Field 10.';
            trigger OnValidate()
            begin
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 10" := ''
                    else begin
                        FormatValue2("Field 10", true);
                        CalcRestQty(FieldNo("Field 10"), "Field 10");
                    end;
            end;
        }
        field(210; "Field 11"; Code[10])
        {
            Caption = 'Size 11';
            ToolTip = 'Specifies the Field 11.';
            trigger OnValidate()
            begin
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 11" := ''
                    else begin
                        FormatValue2("Field 11", true);
                        CalcRestQty(FieldNo("Field 11"), "Field 11");
                    end;
            end;
        }
        field(211; "Field 12"; Code[10])
        {
            Caption = 'Size 12';
            ToolTip = 'Specifies the Field 12.';
            trigger OnValidate()
            begin
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 12" := ''
                    else begin
                        FormatValue2("Field 12", true);
                        CalcRestQty(FieldNo("Field 12"), "Field 12");
                    end;
            end;
        }
        field(212; "Field 13"; Code[10])
        {
            Caption = 'Size 13';
            ToolTip = 'Specifies the Field 13.';
            trigger OnValidate()
            begin
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 13" := ''
                    else begin
                        FormatValue2("Field 13", true);
                        CalcRestQty(FieldNo("Field 13"), "Field 13");
                    end;
            end;
        }
        field(213; "Field 14"; Code[10])
        {
            Caption = 'Size 14';
            ToolTip = 'Specifies the Field 14.';
            trigger OnValidate()
            begin
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 14" := ''
                    else begin
                        FormatValue2("Field 14", true);
                        CalcRestQty(FieldNo("Field 14"), "Field 14");
                    end;
            end;
        }
        field(214; "Field 15"; Code[10])
        {
            Caption = 'Size 15';
            ToolTip = 'Specifies the Field 15.';
            trigger OnValidate()
            begin
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 15" := ''
                    else begin
                        FormatValue2("Field 15", true);
                        CalcRestQty(FieldNo("Field 15"), "Field 15");
                    end;
            end;
        }
        field(215; "Field 16"; Code[10])
        {
            Caption = 'Size 16';
            ToolTip = 'Specifies the Field 16.';
            trigger OnValidate()
            begin
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 16" := ''
                    else begin
                        FormatValue2("Field 16", true);
                        CalcRestQty(FieldNo("Field 16"), "Field 16");
                    end;
            end;
        }
        field(216; "Field 17"; Code[10])
        {
            Caption = 'Size 17';
            ToolTip = 'Specifies the Field 17.';
            trigger OnValidate()
            begin
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 17" := ''
                    else begin
                        FormatValue2("Field 17", true);
                        CalcRestQty(FieldNo("Field 17"), "Field 17");
                    end;
            end;
        }
        field(217; "Field 18"; Code[10])
        {
            Caption = 'Size 18';
            ToolTip = 'Specifies the Field 18.';
            trigger OnValidate()
            begin
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 18" := ''
                    else begin
                        FormatValue2("Field 18", true);
                        CalcRestQty(FieldNo("Field 18"), "Field 18");
                    end;
            end;
        }
        field(218; "Field 19"; Code[10])
        {
            Caption = 'Size 19';
            ToolTip = 'Specifies the Field 19.';
            trigger OnValidate()
            begin
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 19" := ''
                    else begin
                        FormatValue2("Field 19", true);
                        CalcRestQty(FieldNo("Field 19"), "Field 19");
                    end;
            end;
        }
        field(219; "Field 20"; Code[10])
        {
            Caption = 'Size 20';
            ToolTip = 'Specifies the Field 20.';
            trigger OnValidate()
            begin
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 20" := ''
                    else begin
                        FormatValue2("Field 20", true);
                        CalcRestQty(FieldNo("Field 20"), "Field 20");
                    end;
            end;
        }
        field(220; "Field 21"; Code[10])
        {
            Caption = 'Size 21';
            ToolTip = 'Specifies the Field 21.';
            trigger OnValidate()
            begin
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 21" := ''
                    else begin
                        FormatValue2("Field 21", true);
                        CalcRestQty(FieldNo("Field 21"), "Field 21");
                    end;
            end;
        }
        field(221; "Field 22"; Code[10])
        {
            Caption = 'Size 22';
            ToolTip = 'Specifies the Field 22.';
            trigger OnValidate()
            begin
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 22" := ''
                    else begin
                        FormatValue2("Field 22", true);
                        CalcRestQty(FieldNo("Field 22"), "Field 22");
                    end;
            end;
        }
        field(222; "Field 23"; Code[10])
        {
            Caption = 'Size 23';
            ToolTip = 'Specifies the Field 23.';
            trigger OnValidate()
            begin
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 23" := ''
                    else begin
                        FormatValue2("Field 23", true);
                        CalcRestQty(FieldNo("Field 23"), "Field 23");
                    end;
            end;
        }
        field(223; "Field 24"; Code[10])
        {
            Caption = 'Size 24';
            ToolTip = 'Specifies the Field 24.';
            trigger OnValidate()
            begin
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 24" := ''
                    else begin
                        FormatValue2("Field 24", true);
                        CalcRestQty(FieldNo("Field 24"), "Field 24");
                    end;
            end;
        }
        field(224; "Field 25"; Code[10])
        {
            Caption = 'Size 25';
            ToolTip = 'Specifies the Field 25.';
            trigger OnValidate()
            begin
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 25" := ''
                    else begin
                        FormatValue2("Field 25", true);
                        CalcRestQty(FieldNo("Field 25"), "Field 25");
                    end;
            end;
        }
        field(225; "Field 26"; Code[10])
        {
            Caption = 'Size 26';
            ToolTip = 'Specifies the Field 26.';
            trigger OnValidate()
            begin
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 26" := ''
                    else begin
                        FormatValue2("Field 26", true);
                        CalcRestQty(FieldNo("Field 26"), "Field 26");
                    end;
            end;
        }
        field(226; "Field 27"; Code[10])
        {
            Caption = 'Size 27';
            ToolTip = 'Specifies the Field 27.';
            trigger OnValidate()
            begin
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 27" := ''
                    else begin
                        FormatValue2("Field 27", true);
                        CalcRestQty(FieldNo("Field 27"), "Field 27");
                    end;
            end;
        }
        field(227; "Field 28"; Code[10])
        {
            Caption = 'Size 28';
            ToolTip = 'Specifies the Field 28.';
            trigger OnValidate()
            begin
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 28" := ''
                    else begin
                        FormatValue2("Field 28", true);
                        CalcRestQty(FieldNo("Field 28"), "Field 28");
                    end;
            end;
        }
        field(228; "Field 29"; Code[10])
        {
            Caption = 'Size 29';
            ToolTip = 'Specifies the Field 29.';
            trigger OnValidate()
            begin
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 29" := ''
                    else begin
                        FormatValue2("Field 29", true);
                        CalcRestQty(FieldNo("Field 29"), "Field 29");
                    end;
            end;
        }
        field(229; "Field 30"; Code[10])
        {
            Caption = 'Size 30';
            ToolTip = 'Specifies the Field 30.';
            trigger OnValidate()
            begin
                if "Line Type" in ["Line Type"::Branch, "Line Type"::Distribute] then
                    if "Location Code" = '' then
                        "Field 30" := ''
                    else begin
                        FormatValue2("Field 30", true);
                        CalcRestQty(FieldNo("Field 30"), "Field 30");
                    end;
            end;
        }
        field(250; "Description 2"; Text[150])
        {
            Caption = 'Description 2';
            Editable = false;
            ToolTip = 'Specifies the Description 2.';
        }
    }

    keys
    {
        key(Key1; "Distribution No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Attached to")
        {
        }
        key(Key3; "Order No.")
        {
        }
        key(Key4; "Distribution No.", "Line Type", "Item No.", Colour, "Size Run", "Branch No.")
        {
            IncludedFields = Ranking;
        }
        key(Key5; "Allocation Type", "Distribution No.", "Line Type", "Attached to")
        {
            IncludedFields = Ranking;
        }
        key(Key6; "Distribution No.", "Allocation Type")
        {

        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        DistribHeader: Record "BET FN Distribution Hdr Sale";
    begin
        DistribHeader.Get("Distribution No.");
        "Allocation Type" := DistribHeader."Allocation Type";
        "Item Allocation Type" := DistribHeader."Item Allocation Type";
        "Shipment Date" := DistribHeader."Shipment Date";
        "Document Type" := DistribHeader."Document Type";
        "Document No." := DistribHeader."Document No.";
        "Sell-to Customer No." := DistribHeader."Sell-to Customer No.";
        "Location Code" := DistribHeader."Distribute from Location Code";
    end;

    trigger OnModify()
    var
        LT_DistribHeader: Record "BET FN Distribution Hdr Sale";
        InputNotPossibleErr: Label 'Input is here not possible.';
    begin
        LT_DistribHeader.Get("Distribution No.");
        if not ("Line Type" in ["Line Type"::Branch, "Line Type"::Proposal, "Line Type"::Lot, "Line Type"::Distribute]) then begin
            Message(InputNotPossibleErr);
            Rec := xRec;
        end;
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        NewDistribLine_GT: Record "BET FN Distribution Line Sale";
        xDistribLine_GT: Record "BET FN Distribution Line Sale";
        Location_GT: Record Location;
        BelongsTo_G: Integer;
        LineNo_G: Integer;
        NotEnoughInventoryErr: Label 'Not enough inventory.';

    /// <summary>
    /// CalculateBranchLineLotQty.
    /// </summary>
    /// <param name="BranchLine_PT">Record "BET FN Distribution Line Sale".</param>
    /// <param name="ToChange_P">Boolean.</param>
    procedure CalculateBranchLineLotQty(BranchLine_PT: Record "BET FN Distribution Line Sale"; ToChange_P: Boolean)
    var
        LotLine_LT: Record "BET FN Distribution Line Sale";
        LM_L: Decimal;
    begin
        LotLine_LT.Reset();
        LotLine_LT.SetRange("Allocation Type", BranchLine_PT."Allocation Type");
        LotLine_LT.SetRange("Distribution No.", BranchLine_PT."Distribution No.");
        LotLine_LT.SetRange("Line Type", LotLine_LT."Line Type"::Lot);
        LotLine_LT.SetRange("Attached to", BranchLine_PT."Attached to");
        if LotLine_LT.FindFirst() then begin
            if Evaluate(LM_L, LotLine_LT."Field 1") then
                BranchLine_PT."Field 1" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 1" := '';

            if Evaluate(LM_L, LotLine_LT."Field 2") then
                BranchLine_PT."Field 2" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 2" := '';

            if Evaluate(LM_L, LotLine_LT."Field 3") then
                BranchLine_PT."Field 3" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 3" := '';

            if Evaluate(LM_L, LotLine_LT."Field 4") then
                BranchLine_PT."Field 4" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 4" := '';

            if Evaluate(LM_L, LotLine_LT."Field 5") then
                BranchLine_PT."Field 5" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 5" := '';

            if Evaluate(LM_L, LotLine_LT."Field 6") then
                BranchLine_PT."Field 6" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 6" := '';

            if Evaluate(LM_L, LotLine_LT."Field 7") then
                BranchLine_PT."Field 7" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 7" := '';

            if Evaluate(LM_L, LotLine_LT."Field 8") then
                BranchLine_PT."Field 8" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 8" := '';

            if Evaluate(LM_L, LotLine_LT."Field 9") then
                BranchLine_PT."Field 9" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 9" := '';

            if Evaluate(LM_L, LotLine_LT."Field 10") then
                BranchLine_PT."Field 10" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 10" := '';

            if Evaluate(LM_L, LotLine_LT."Field 11") then
                BranchLine_PT."Field 11" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 11" := '';

            if Evaluate(LM_L, LotLine_LT."Field 12") then
                BranchLine_PT."Field 12" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 12" := '';

            if Evaluate(LM_L, LotLine_LT."Field 13") then
                BranchLine_PT."Field 13" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 13" := '';

            if Evaluate(LM_L, LotLine_LT."Field 14") then
                BranchLine_PT."Field 14" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 14" := '';

            if Evaluate(LM_L, LotLine_LT."Field 15") then
                BranchLine_PT."Field 15" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 15" := '';

            if Evaluate(LM_L, LotLine_LT."Field 16") then
                BranchLine_PT."Field 16" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 16" := '';

            if Evaluate(LM_L, LotLine_LT."Field 17") then
                BranchLine_PT."Field 17" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 17" := '';

            if Evaluate(LM_L, LotLine_LT."Field 18") then
                BranchLine_PT."Field 18" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 18" := '';

            if Evaluate(LM_L, LotLine_LT."Field 19") then
                BranchLine_PT."Field 19" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 19" := '';

            if Evaluate(LM_L, LotLine_LT."Field 20") then
                BranchLine_PT."Field 20" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 20" := '';

            if Evaluate(LM_L, LotLine_LT."Field 21") then
                BranchLine_PT."Field 21" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 21" := '';

            if Evaluate(LM_L, LotLine_LT."Field 22") then
                BranchLine_PT."Field 22" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 22" := '';

            if Evaluate(LM_L, LotLine_LT."Field 23") then
                BranchLine_PT."Field 23" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 23" := '';

            if Evaluate(LM_L, LotLine_LT."Field 24") then
                BranchLine_PT."Field 24" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 24" := '';

            if Evaluate(LM_L, LotLine_LT."Field 25") then
                BranchLine_PT."Field 25" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 25" := '';

            if Evaluate(LM_L, LotLine_LT."Field 26") then
                BranchLine_PT."Field 26" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 26" := '';

            if Evaluate(LM_L, LotLine_LT."Field 27") then
                BranchLine_PT."Field 27" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 27" := '';

            if Evaluate(LM_L, LotLine_LT."Field 28") then
                BranchLine_PT."Field 28" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 28" := '';

            if Evaluate(LM_L, LotLine_LT."Field 29") then
                BranchLine_PT."Field 29" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 29" := '';

            if Evaluate(LM_L, LotLine_LT."Field 30") then
                BranchLine_PT."Field 30" := Format(LM_L * BranchLine_PT."Packing Units")
            else
                BranchLine_PT."Field 30" := '';

            if BranchLine_PT."Field 1" = '0' then
                BranchLine_PT."Field 1" := '';
            if BranchLine_PT."Field 2" = '0' then
                BranchLine_PT."Field 2" := '';
            if BranchLine_PT."Field 3" = '0' then
                BranchLine_PT."Field 3" := '';
            if BranchLine_PT."Field 4" = '0' then
                BranchLine_PT."Field 4" := '';
            if BranchLine_PT."Field 5" = '0' then
                BranchLine_PT."Field 5" := '';
            if BranchLine_PT."Field 6" = '0' then
                BranchLine_PT."Field 6" := '';
            if BranchLine_PT."Field 7" = '0' then
                BranchLine_PT."Field 7" := '';
            if BranchLine_PT."Field 8" = '0' then
                BranchLine_PT."Field 8" := '';
            if BranchLine_PT."Field 9" = '0' then
                BranchLine_PT."Field 9" := '';
            if BranchLine_PT."Field 10" = '0' then
                BranchLine_PT."Field 10" := '';
            if BranchLine_PT."Field 11" = '0' then
                BranchLine_PT."Field 11" := '';
            if BranchLine_PT."Field 12" = '0' then
                BranchLine_PT."Field 12" := '';
            if BranchLine_PT."Field 13" = '0' then
                BranchLine_PT."Field 13" := '';
            if BranchLine_PT."Field 14" = '0' then
                BranchLine_PT."Field 14" := '';
            if BranchLine_PT."Field 15" = '0' then
                BranchLine_PT."Field 15" := '';
            if BranchLine_PT."Field 16" = '0' then
                BranchLine_PT."Field 16" := '';
            if BranchLine_PT."Field 17" = '0' then
                BranchLine_PT."Field 17" := '';
            if BranchLine_PT."Field 18" = '0' then
                BranchLine_PT."Field 18" := '';
            if BranchLine_PT."Field 19" = '0' then
                BranchLine_PT."Field 19" := '';
            if BranchLine_PT."Field 20" = '0' then
                BranchLine_PT."Field 20" := '';
            if BranchLine_PT."Field 21" = '0' then
                BranchLine_PT."Field 21" := '';
            if BranchLine_PT."Field 22" = '0' then
                BranchLine_PT."Field 22" := '';
            if BranchLine_PT."Field 23" = '0' then
                BranchLine_PT."Field 23" := '';
            if BranchLine_PT."Field 24" = '0' then
                BranchLine_PT."Field 24" := '';
            if BranchLine_PT."Field 25" = '0' then
                BranchLine_PT."Field 25" := '';
            if BranchLine_PT."Field 26" = '0' then
                BranchLine_PT."Field 26" := '';
            if BranchLine_PT."Field 27" = '0' then
                BranchLine_PT."Field 27" := '';
            if BranchLine_PT."Field 28" = '0' then
                BranchLine_PT."Field 28" := '';
            if BranchLine_PT."Field 29" = '0' then
                BranchLine_PT."Field 29" := '';
            if BranchLine_PT."Field 30" = '0' then
                BranchLine_PT."Field 30" := '';
            if ToChange_P then
                BranchLine_PT.Modify();
        end;

        NewDistribLine_GT := BranchLine_PT;
    end;

    procedure "CalculateDistribLine%"(DistributionHeader_PT: Record "BET FN Distribution Hdr Sale")
    var
        DistributedLine_LT: Record "BET FN Distribution Line Sale";
        HoldLine_LT: Record "BET FN Distribution Line Sale";
        InventoryLine_LT: Record "BET FN Distribution Line Sale";
        b_L: Decimal;
        v_L: Decimal;
        z_L: Integer;
    begin
        if DistributionHeader_PT."Distribute %" <> 0 then begin
            InventoryLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
            InventoryLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
            InventoryLine_LT.SetRange("Line Type", InventoryLine_LT."Line Type"::Inventory);
            if InventoryLine_LT.Find('-') then
                repeat
                    Clear(b_L);
                    Clear(v_L);
                    Clear(z_L);
                    DistributedLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
                    DistributedLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                    DistributedLine_LT.SetRange("Line Type", DistributedLine_LT."Line Type"::Distribute);
                    DistributedLine_LT.SetRange("Attached to", InventoryLine_LT."Attached to");
                    DistributedLine_LT.Find('-');
                    HoldLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
                    HoldLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                    HoldLine_LT.SetRange("Line Type", HoldLine_LT."Line Type"::Hold);
                    HoldLine_LT.SetRange("Attached to", InventoryLine_LT."Attached to");
                    HoldLine_LT.Find('-');
                    if Evaluate(b_L, InventoryLine_LT."Field 1") then begin
                        v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        z_L := b_L - v_L;
                        DistributedLine_LT."Field 1" := Format(v_L);
                        HoldLine_LT."Field 1" := Format(z_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 2") then begin
                        v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        z_L := b_L - v_L;
                        DistributedLine_LT."Field 2" := Format(v_L);
                        HoldLine_LT."Field 2" := Format(z_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 3") then begin
                        v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        z_L := b_L - v_L;
                        DistributedLine_LT."Field 3" := Format(v_L);
                        HoldLine_LT."Field 3" := Format(z_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 4") then begin
                        v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        z_L := b_L - v_L;
                        DistributedLine_LT."Field 4" := Format(v_L);
                        HoldLine_LT."Field 4" := Format(z_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 5") then begin
                        v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        z_L := b_L - v_L;
                        DistributedLine_LT."Field 5" := Format(v_L);
                        HoldLine_LT."Field 5" := Format(z_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 6") then begin
                        v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        z_L := b_L - v_L;
                        DistributedLine_LT."Field 6" := Format(v_L);
                        HoldLine_LT."Field 6" := Format(z_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 7") then begin
                        v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        z_L := b_L - v_L;
                        DistributedLine_LT."Field 7" := Format(v_L);
                        HoldLine_LT."Field 7" := Format(z_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 8") then begin
                        v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        z_L := b_L - v_L;
                        DistributedLine_LT."Field 8" := Format(v_L);
                        HoldLine_LT."Field 8" := Format(z_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 9") then begin
                        v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        z_L := b_L - v_L;
                        DistributedLine_LT."Field 9" := Format(v_L);
                        HoldLine_LT."Field 9" := Format(z_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 10") then begin
                        v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        z_L := b_L - v_L;
                        DistributedLine_LT."Field 10" := Format(v_L);
                        HoldLine_LT."Field 10" := Format(z_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 11") then begin
                        v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        z_L := b_L - v_L;
                        DistributedLine_LT."Field 11" := Format(v_L);
                        HoldLine_LT."Field 11" := Format(z_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 12") then begin
                        v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        z_L := b_L - v_L;
                        DistributedLine_LT."Field 12" := Format(v_L);
                        HoldLine_LT."Field 12" := Format(z_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 13") then begin
                        v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        z_L := b_L - v_L;
                        DistributedLine_LT."Field 13" := Format(v_L);
                        HoldLine_LT."Field 13" := Format(z_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 14") then begin
                        v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        z_L := b_L - v_L;
                        DistributedLine_LT."Field 14" := Format(v_L);
                        HoldLine_LT."Field 14" := Format(z_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 15") then begin
                        v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        z_L := b_L - v_L;
                        DistributedLine_LT."Field 15" := Format(v_L);
                        HoldLine_LT."Field 15" := Format(z_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 16") then begin
                        v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        z_L := b_L - v_L;
                        DistributedLine_LT."Field 16" := Format(v_L);
                        HoldLine_LT."Field 16" := Format(z_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 17") then begin
                        v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        z_L := b_L - v_L;
                        DistributedLine_LT."Field 17" := Format(v_L);
                        HoldLine_LT."Field 17" := Format(z_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 18") then begin
                        v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        z_L := b_L - v_L;
                        DistributedLine_LT."Field 18" := Format(v_L);
                        HoldLine_LT."Field 18" := Format(z_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 19") then begin
                        v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        z_L := b_L - v_L;
                        DistributedLine_LT."Field 19" := Format(v_L);
                        HoldLine_LT."Field 19" := Format(z_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 20") then begin
                        v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        z_L := b_L - v_L;
                        DistributedLine_LT."Field 20" := Format(v_L);
                        HoldLine_LT."Field 20" := Format(z_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 21") then begin
                        v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        z_L := b_L - v_L;
                        DistributedLine_LT."Field 21" := Format(v_L);
                        HoldLine_LT."Field 21" := Format(z_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 22") then begin
                        v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        z_L := b_L - v_L;
                        DistributedLine_LT."Field 22" := Format(v_L);
                        HoldLine_LT."Field 22" := Format(z_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 23") then begin
                        v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        z_L := b_L - v_L;
                        DistributedLine_LT."Field 23" := Format(v_L);
                        HoldLine_LT."Field 23" := Format(z_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 24") then begin
                        v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        z_L := b_L - v_L;
                        DistributedLine_LT."Field 24" := Format(v_L);
                        HoldLine_LT."Field 24" := Format(z_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 25") then begin
                        v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        z_L := b_L - v_L;
                        DistributedLine_LT."Field 25" := Format(v_L);
                        HoldLine_LT."Field 25" := Format(z_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 26") then begin
                        v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        z_L := b_L - v_L;
                        DistributedLine_LT."Field 27" := Format(v_L);
                        HoldLine_LT."Field 27" := Format(z_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 28") then begin
                        v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        z_L := b_L - v_L;
                        DistributedLine_LT."Field 28" := Format(v_L);
                        HoldLine_LT."Field 28" := Format(z_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 29") then begin
                        v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        z_L := b_L - v_L;
                        DistributedLine_LT."Field 29" := Format(v_L);
                        HoldLine_LT."Field 29" := Format(z_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 30") then begin
                        v_L := Round(b_L * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        z_L := b_L - v_L;
                        DistributedLine_LT."Field 30" := Format(v_L);
                        HoldLine_LT."Field 30" := Format(z_L);
                    end;
                    DistributedLine_LT.Modify();
                    HoldLine_LT.Modify();
                until InventoryLine_LT.Next() = 0;
        end;
    end;

    /// <summary>
    /// CalculateLotQty.
    /// </summary>
    /// <param name="DistributionHeader_PT">Record "BET FN Distribution Hdr Sale".</param>
    procedure CalculateLotQty(DistributionHeader_PT: Record "BET FN Distribution Hdr Sale")
    var
        DistributedLine_LT: Record "BET FN Distribution Line Sale";
        InventoryLine_LT: Record "BET FN Distribution Line Sale";
        LotLine_LT: Record "BET FN Distribution Line Sale";
        b_L: Decimal;
        s1_L: Decimal;
        s_L: Decimal;
        LM_L: Integer;
    begin
        InventoryLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        InventoryLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        InventoryLine_LT.SetRange("Line Type", InventoryLine_LT."Line Type"::Inventory);
        if InventoryLine_LT.Find('-') then
            repeat
                Clear(s_L);
                Clear(s1_L);
                Clear(b_L);
                LotLine_LT.SetRange("Allocation Type", InventoryLine_LT."Allocation Type");
                LotLine_LT.SetRange("Distribution No.", InventoryLine_LT."Distribution No.");
                LotLine_LT.SetRange("Line Type", LotLine_LT."Line Type"::Lot);
                LotLine_LT.SetRange("Attached to", InventoryLine_LT."Attached to");
                if LotLine_LT.Find('-') then begin
                    if Evaluate(b_L, InventoryLine_LT."Field 1") and Evaluate(s_L, LotLine_LT."Field 1") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 2") and Evaluate(s_L, LotLine_LT."Field 2") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 3") and Evaluate(s_L, LotLine_LT."Field 3") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 4") and Evaluate(s_L, LotLine_LT."Field 4") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 5") and Evaluate(s_L, LotLine_LT."Field 5") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 6") and Evaluate(s_L, LotLine_LT."Field 6") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 7") and Evaluate(s_L, LotLine_LT."Field 7") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 8") and Evaluate(s_L, LotLine_LT."Field 8") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 9") and Evaluate(s_L, LotLine_LT."Field 9") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 10") and Evaluate(s_L, LotLine_LT."Field 10") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 11") and Evaluate(s_L, LotLine_LT."Field 11") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 12") and Evaluate(s_L, LotLine_LT."Field 12") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 13") and Evaluate(s_L, LotLine_LT."Field 13") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 14") and Evaluate(s_L, LotLine_LT."Field 14") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 15") and Evaluate(s_L, LotLine_LT."Field 15") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 16") and Evaluate(s_L, LotLine_LT."Field 16") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 17") and Evaluate(s_L, LotLine_LT."Field 17") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 18") and Evaluate(s_L, LotLine_LT."Field 18") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 19") and Evaluate(s_L, LotLine_LT."Field 19") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 20") and Evaluate(s_L, LotLine_LT."Field 20") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 21") and Evaluate(s_L, LotLine_LT."Field 21") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 22") and Evaluate(s_L, LotLine_LT."Field 22") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 23") and Evaluate(s_L, LotLine_LT."Field 23") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 24") and Evaluate(s_L, LotLine_LT."Field 24") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 25") and Evaluate(s_L, LotLine_LT."Field 25") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 26") and Evaluate(s_L, LotLine_LT."Field 26") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 27") and Evaluate(s_L, LotLine_LT."Field 27") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 28") and Evaluate(s_L, LotLine_LT."Field 28") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 29") and Evaluate(s_L, LotLine_LT."Field 29") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;
                    if Evaluate(b_L, InventoryLine_LT."Field 30") and Evaluate(s_L, LotLine_LT."Field 30") then begin
                        if s1_L = 0 then
                            s1_L := Round(b_L / s_L, 1, '<')
                        else
                            if Round(b_L / s_L, 1, '<') < s1_L then
                                s1_L := Round(b_L / s_L, 1, '<');
                    end else begin
                        Clear(s_L);
                        Clear(b_L);
                    end;

                    if s1_L > 0 then begin
                        LotLine_LT."Packing Units" := s1_L;
                        LotLine_LT.Modify();
                        InventoryLine_LT."Packing Units" := s1_L;
                        InventoryLine_LT.Modify();
                        DistributedLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
                        DistributedLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                        DistributedLine_LT.SetRange("Line Type", DistributedLine_LT."Line Type"::Distribute);
                        DistributedLine_LT.SetRange("Attached to", InventoryLine_LT."Attached to");
                        DistributedLine_LT.Find('-');
                        DistributedLine_LT."Packing Units" := Round(LotLine_LT."Packing Units" * (DistributionHeader_PT."Distribute %" / 100), 1, '<');
                        LM_L := DistributedLine_LT."Packing Units";
                        DistributedLine_LT.Modify();
                        DistributedLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
                        DistributedLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                        DistributedLine_LT.SetRange("Line Type", DistributedLine_LT."Line Type"::Rest);
                        DistributedLine_LT.SetRange("Attached to", InventoryLine_LT."Attached to");
                        DistributedLine_LT.Find('-');
                        DistributedLine_LT."Packing Units" := LM_L;
                        DistributedLine_LT.Modify();
                    end;
                end;
            until InventoryLine_LT.Next() = 0;
    end;

    /// <summary>
    /// CalculateQtyProposal.
    /// </summary>
    /// <param name="DistributionLine_PT">Record "BET FN Distribution Line Sale".</param>
    procedure CalculateQtyProposal(DistributionLine_PT: Record "BET FN Distribution Line Sale")
    var
        QtyPurposeLine_LT: Record "BET FN Distribution Line Sale";
        SizeLine_LT: Record "BET FN Distribution Line Sale";
        xLine_LT: Record "BET FN Distribution Line Sale";
        MV_L: Decimal;
        QuantityMustBeGreaterThanZeroErr: Label 'Quantity must be >= 0.';
    begin
        if DistributionLine_PT."Numbers Of Qty. Proposal" < 0 then
            Error(QuantityMustBeGreaterThanZeroErr);
        xLine_LT := DistributionLine_PT;
        SizeLine_LT.Reset();
        SizeLine_LT.SetRange("Allocation Type", DistributionLine_PT."Allocation Type");
        SizeLine_LT.SetRange("Distribution No.", DistributionLine_PT."Distribution No.");
        SizeLine_LT.SetRange("Line Type", SizeLine_LT."Line Type"::Size);
        SizeLine_LT.SetRange("Attached to", DistributionLine_PT."Attached to");
        SizeLine_LT.FindFirst();

        if DistributionLine_PT."Qty. Proposal" = 0 then
            QtyPurposeLine_LT.Init()
        else begin
            QtyPurposeLine_LT.Reset();
            QtyPurposeLine_LT.SetRange("Allocation Type", DistributionLine_PT."Allocation Type");
            QtyPurposeLine_LT.SetRange("Distribution No.", DistributionLine_PT."Distribution No.");
            QtyPurposeLine_LT.SetRange("Line Type", QtyPurposeLine_LT."Line Type"::Proposal);
            QtyPurposeLine_LT.SetRange("Attached to", DistributionLine_PT."Attached to");
            QtyPurposeLine_LT.SetRange("Qty. Proposal", DistributionLine_PT."Qty. Proposal");
            QtyPurposeLine_LT.FindFirst();
        end;

        if (SizeLine_LT."Field 1" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 1")) then
            Evaluate(DistributionLine_PT."Field 1", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 1");

        if (SizeLine_LT."Field 2" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 2")) then
            Evaluate(DistributionLine_PT."Field 2", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 2");

        if (SizeLine_LT."Field 3" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 3")) then
            Evaluate(DistributionLine_PT."Field 3", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 3");

        if (SizeLine_LT."Field 4" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 4")) then
            Evaluate(DistributionLine_PT."Field 4", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 4");

        if (SizeLine_LT."Field 5" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 5")) then
            Evaluate(DistributionLine_PT."Field 5", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 5");

        if (SizeLine_LT."Field 6" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 6")) then
            Evaluate(DistributionLine_PT."Field 6", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 6");

        if (SizeLine_LT."Field 7" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 7")) then
            Evaluate(DistributionLine_PT."Field 7", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 7");

        if (SizeLine_LT."Field 8" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 8")) then
            Evaluate(DistributionLine_PT."Field 8", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 8");

        if (SizeLine_LT."Field 9" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 9")) then
            Evaluate(DistributionLine_PT."Field 9", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 9");

        if (SizeLine_LT."Field 10" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 10")) then
            Evaluate(DistributionLine_PT."Field 10", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 10");

        if (SizeLine_LT."Field 11" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 11")) then
            Evaluate(DistributionLine_PT."Field 11", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 11");

        if (SizeLine_LT."Field 12" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 12")) then
            Evaluate(DistributionLine_PT."Field 12", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 12");

        if (SizeLine_LT."Field 13" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 13")) then
            Evaluate(DistributionLine_PT."Field 13", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 13");

        if (SizeLine_LT."Field 14" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 14")) then
            Evaluate(DistributionLine_PT."Field 14", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 14");

        if (SizeLine_LT."Field 15" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 15")) then
            Evaluate(DistributionLine_PT."Field 15", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 15");

        if (SizeLine_LT."Field 16" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 16")) then
            Evaluate(DistributionLine_PT."Field 16", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 16");

        if (SizeLine_LT."Field 17" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 17")) then
            Evaluate(DistributionLine_PT."Field 17", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 17");

        if (SizeLine_LT."Field 18" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 18")) then
            Evaluate(DistributionLine_PT."Field 18", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 18");

        if (SizeLine_LT."Field 19" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 19")) then
            Evaluate(DistributionLine_PT."Field 19", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 19");

        if (SizeLine_LT."Field 20" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 20")) then
            Evaluate(DistributionLine_PT."Field 20", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 20");

        if (SizeLine_LT."Field 21" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 21")) then
            Evaluate(DistributionLine_PT."Field 21", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 21");

        if (SizeLine_LT."Field 22" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 22")) then
            Evaluate(DistributionLine_PT."Field 22", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 22");

        if (SizeLine_LT."Field 23" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 23")) then
            Evaluate(DistributionLine_PT."Field 23", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 23");

        if (SizeLine_LT."Field 24" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 24")) then
            Evaluate(DistributionLine_PT."Field 24", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 24");

        if (SizeLine_LT."Field 25" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 25")) then
            Evaluate(DistributionLine_PT."Field 25", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 25");

        if (SizeLine_LT."Field 26" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 26")) then
            Evaluate(DistributionLine_PT."Field 26", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 26");

        if (SizeLine_LT."Field 27" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 27")) then
            Evaluate(DistributionLine_PT."Field 27", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 27");

        if (SizeLine_LT."Field 28" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 28")) then
            Evaluate(DistributionLine_PT."Field 28", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 28");

        if (SizeLine_LT."Field 29" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 29")) then
            Evaluate(DistributionLine_PT."Field 29", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 29");

        if (SizeLine_LT."Field 30" <> '') and (Evaluate(MV_L, QtyPurposeLine_LT."Field 30")) then
            Evaluate(DistributionLine_PT."Field 30", Format(MV_L * DistributionLine_PT."Numbers Of Qty. Proposal"))
        else
            Clear(DistributionLine_PT."Field 30");

        if DistributionLine_PT."Field 1" = '0' then
            DistributionLine_PT."Field 1" := '';
        if DistributionLine_PT."Field 2" = '0' then
            DistributionLine_PT."Field 2" := '';
        if DistributionLine_PT."Field 3" = '0' then
            DistributionLine_PT."Field 3" := '';
        if DistributionLine_PT."Field 4" = '0' then
            DistributionLine_PT."Field 4" := '';
        if DistributionLine_PT."Field 5" = '0' then
            DistributionLine_PT."Field 5" := '';
        if DistributionLine_PT."Field 6" = '0' then
            DistributionLine_PT."Field 6" := '';
        if DistributionLine_PT."Field 7" = '0' then
            DistributionLine_PT."Field 7" := '';
        if DistributionLine_PT."Field 8" = '0' then
            DistributionLine_PT."Field 8" := '';
        if DistributionLine_PT."Field 9" = '0' then
            DistributionLine_PT."Field 9" := '';
        if DistributionLine_PT."Field 10" = '0' then
            DistributionLine_PT."Field 10" := '';
        if DistributionLine_PT."Field 11" = '0' then
            DistributionLine_PT."Field 11" := '';
        if DistributionLine_PT."Field 12" = '0' then
            DistributionLine_PT."Field 12" := '';
        if DistributionLine_PT."Field 13" = '0' then
            DistributionLine_PT."Field 13" := '';
        if DistributionLine_PT."Field 14" = '0' then
            DistributionLine_PT."Field 14" := '';
        if DistributionLine_PT."Field 15" = '0' then
            DistributionLine_PT."Field 15" := '';
        if DistributionLine_PT."Field 16" = '0' then
            DistributionLine_PT."Field 16" := '';
        if DistributionLine_PT."Field 17" = '0' then
            DistributionLine_PT."Field 17" := '';
        if DistributionLine_PT."Field 18" = '0' then
            DistributionLine_PT."Field 18" := '';
        if DistributionLine_PT."Field 19" = '0' then
            DistributionLine_PT."Field 19" := '';
        if DistributionLine_PT."Field 20" = '0' then
            DistributionLine_PT."Field 20" := '';
        if DistributionLine_PT."Field 21" = '0' then
            DistributionLine_PT."Field 21" := '';
        if DistributionLine_PT."Field 22" = '0' then
            DistributionLine_PT."Field 22" := '';
        if DistributionLine_PT."Field 23" = '0' then
            DistributionLine_PT."Field 23" := '';
        if DistributionLine_PT."Field 24" = '0' then
            DistributionLine_PT."Field 24" := '';
        if DistributionLine_PT."Field 25" = '0' then
            DistributionLine_PT."Field 25" := '';
        if DistributionLine_PT."Field 26" = '0' then
            DistributionLine_PT."Field 26" := '';
        if DistributionLine_PT."Field 27" = '0' then
            DistributionLine_PT."Field 27" := '';
        if DistributionLine_PT."Field 28" = '0' then
            DistributionLine_PT."Field 28" := '';
        if DistributionLine_PT."Field 29" = '0' then
            DistributionLine_PT."Field 29" := '';
        if DistributionLine_PT."Field 30" = '0' then
            DistributionLine_PT."Field 30" := '';
        DistributionLine_PT.Modify();

        CalculateRestLine(xLine_LT, DistributionLine_PT);
    end;

    /// <summary>
    /// CalculateRankingPercent.
    /// </summary>
    /// <param name="DistributionHeader_PT">Record "BET FN Distribution Hdr Sale".</param>
    procedure CalculateRankingPercent(DistributionHeader_PT: Record "BET FN Distribution Hdr Sale")
    var
        DistribLine1_LT: Record "BET FN Distribution Line Sale";
        DistribLine2_LT: Record "BET FN Distribution Line Sale";
        RankingSummary_L: Decimal;
        xBelongsTo_L: Integer;
    begin
        DistribLine1_LT.SetCurrentKey("Attached to");
        DistribLine1_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        DistribLine1_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        DistribLine1_LT.SetRange("Line Type", DistribLine1_LT."Line Type"::Branch);
        if DistribLine1_LT.Find('-') then begin
            xBelongsTo_L := DistribLine1_LT."Attached to";
            RankingSummary_L := 0;
            repeat
                if xBelongsTo_L <> DistribLine1_LT."Attached to" then begin    // Calculate distribution in percent
                    DistribLine2_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
                    DistribLine2_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                    DistribLine2_LT.SetRange("Line Type", DistribLine2_LT."Line Type"::Branch);
                    DistribLine2_LT.SetRange("Attached to", xBelongsTo_L);
                    DistribLine2_LT.Find('-');
                    repeat
                        DistribLine2_LT."Ranking %" := Round(DistribLine2_LT.Ranking * RankingSummary_L / 100, 0.01);
                        DistribLine2_LT.Modify();
                    until DistribLine2_LT.Next() = 0;
                    RankingSummary_L := 0;
                end;
                RankingSummary_L := RankingSummary_L + DistribLine1_LT.Ranking;
                xBelongsTo_L := DistribLine1_LT."Attached to";
            until DistribLine1_LT.Next() = 0;
        end;

        DistribLine2_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        DistribLine2_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        DistribLine2_LT.SetRange("Line Type", DistribLine2_LT."Line Type"::Branch);
        DistribLine2_LT.SetRange("Attached to", xBelongsTo_L);
        if DistribLine2_LT.Find('-') then
            repeat
                DistribLine2_LT."Ranking %" := Round(DistribLine2_LT.Ranking * RankingSummary_L / 100, 0.01);
                DistribLine2_LT.Modify();
            until DistribLine2_LT.Next() = 0;
        RankingSummary_L := 0;
    end;

    /// <summary>
    /// CalculateRest.
    /// </summary>
    /// <param name="DistributionHeader_PT">Record "BET FN Distribution Hdr Sale".</param>
    procedure CalculateRest(DistributionHeader_PT: Record "BET FN Distribution Hdr Sale")
    var
        BranchLine_LT: Record "BET FN Distribution Line Sale";
        DistributedLine_LT: Record "BET FN Distribution Line Sale";
        InventorLine_LT: Record "BET FN Distribution Line Sale";
        LotLine_LT: Record "BET FN Distribution Line Sale";
        RestLine_LT: Record "BET FN Distribution Line Sale";
        ToDistributeLine_LT: Record "BET FN Distribution Line Sale";
        Qty_L: array[30] of Decimal;
        QtyInventory_L: Decimal;
        Summary_L: array[30] of Decimal;
        ZM_L: Decimal;
    begin
        RestLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        RestLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        RestLine_LT.SetRange("Line Type", RestLine_LT."Line Type"::Rest);
        if RestLine_LT.Find('-') then
            repeat
                Clear(Summary_L);
                Clear(Qty_L);
                Clear(QtyInventory_L);
                InventorLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
                InventorLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                InventorLine_LT.SetRange("Line Type", InventorLine_LT."Line Type"::Inventory);
                InventorLine_LT.SetRange("Attached to", RestLine_LT."Attached to");
                InventorLine_LT.FindFirst();
                DistributedLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
                DistributedLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                DistributedLine_LT.SetRange("Line Type", DistributedLine_LT."Line Type"::Hold);
                DistributedLine_LT.SetRange("Attached to", RestLine_LT."Attached to");
                DistributedLine_LT.FindFirst();
                LotLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
                LotLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                LotLine_LT.SetRange("Line Type", InventorLine_LT."Line Type"::Lot);
                LotLine_LT.SetRange("Attached to", RestLine_LT."Attached to");
                if LotLine_LT.FindFirst() then begin
                    ToDistributeLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
                    ToDistributeLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                    ToDistributeLine_LT.SetRange("Line Type", DistributedLine_LT."Line Type"::Distribute);
                    ToDistributeLine_LT.SetRange("Attached to", RestLine_LT."Attached to");
                    ToDistributeLine_LT.FindFirst();
                    DistributedLine_LT."Packing Units" := LotLine_LT."Packing Units" - ToDistributeLine_LT."Packing Units";
                    DistributedLine_LT.Modify();
                    RestLine_LT."Packing Units" := LotLine_LT."Packing Units" - DistributedLine_LT."Packing Units";
                end;
                BranchLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
                BranchLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                BranchLine_LT.SetRange("Line Type", BranchLine_LT."Line Type"::Branch);
                BranchLine_LT.SetRange("Attached to", RestLine_LT."Attached to");
                if BranchLine_LT.FindSet() then begin
                    repeat
                        RestLine_LT."Packing Units" := RestLine_LT."Packing Units" - BranchLine_LT."Packing Units";
                        if Evaluate(Qty_L[1], BranchLine_LT."Field 1") then
                            Summary_L[1] += Qty_L[1];
                        if Evaluate(Qty_L[2], BranchLine_LT."Field 2") then
                            Summary_L[2] += Qty_L[2];
                        if Evaluate(Qty_L[3], BranchLine_LT."Field 3") then
                            Summary_L[3] += Qty_L[3];
                        if Evaluate(Qty_L[4], BranchLine_LT."Field 4") then
                            Summary_L[4] += Qty_L[4];
                        if Evaluate(Qty_L[5], BranchLine_LT."Field 5") then
                            Summary_L[5] += Qty_L[5];
                        if Evaluate(Qty_L[6], BranchLine_LT."Field 6") then
                            Summary_L[6] += Qty_L[6];
                        if Evaluate(Qty_L[7], BranchLine_LT."Field 7") then
                            Summary_L[7] += Qty_L[7];
                        if Evaluate(Qty_L[8], BranchLine_LT."Field 8") then
                            Summary_L[8] += Qty_L[8];
                        if Evaluate(Qty_L[9], BranchLine_LT."Field 9") then
                            Summary_L[9] += Qty_L[9];
                        if Evaluate(Qty_L[10], BranchLine_LT."Field 10") then
                            Summary_L[10] += Qty_L[10];
                        if Evaluate(Qty_L[11], BranchLine_LT."Field 11") then
                            Summary_L[11] += Qty_L[11];
                        if Evaluate(Qty_L[12], BranchLine_LT."Field 12") then
                            Summary_L[12] += Qty_L[12];
                        if Evaluate(Qty_L[13], BranchLine_LT."Field 13") then
                            Summary_L[13] += Qty_L[13];
                        if Evaluate(Qty_L[14], BranchLine_LT."Field 14") then
                            Summary_L[14] += Qty_L[14];
                        if Evaluate(Qty_L[15], BranchLine_LT."Field 15") then
                            Summary_L[15] += Qty_L[15];
                        if Evaluate(Qty_L[16], BranchLine_LT."Field 16") then
                            Summary_L[16] += Qty_L[16];
                        if Evaluate(Qty_L[17], BranchLine_LT."Field 17") then
                            Summary_L[17] += Qty_L[17];
                        if Evaluate(Qty_L[18], BranchLine_LT."Field 18") then
                            Summary_L[18] += Qty_L[18];
                        if Evaluate(Qty_L[19], BranchLine_LT."Field 19") then
                            Summary_L[19] += Qty_L[19];
                        if Evaluate(Qty_L[20], BranchLine_LT."Field 20") then
                            Summary_L[20] += Qty_L[20];
                        if Evaluate(Qty_L[21], BranchLine_LT."Field 21") then
                            Summary_L[21] += Qty_L[21];
                        if Evaluate(Qty_L[22], BranchLine_LT."Field 22") then
                            Summary_L[22] += Qty_L[22];
                        if Evaluate(Qty_L[23], BranchLine_LT."Field 23") then
                            Summary_L[23] += Qty_L[23];
                        if Evaluate(Qty_L[24], BranchLine_LT."Field 24") then
                            Summary_L[24] += Qty_L[24];
                        if Evaluate(Qty_L[25], BranchLine_LT."Field 25") then
                            Summary_L[25] += Qty_L[25];
                        if Evaluate(Qty_L[26], BranchLine_LT."Field 26") then
                            Summary_L[26] += Qty_L[26];
                        if Evaluate(Qty_L[27], BranchLine_LT."Field 27") then
                            Summary_L[27] += Qty_L[27];
                        if Evaluate(Qty_L[28], BranchLine_LT."Field 28") then
                            Summary_L[28] += Qty_L[28];
                        if Evaluate(Qty_L[29], BranchLine_LT."Field 29") then
                            Summary_L[29] += Qty_L[29];
                        if Evaluate(Qty_L[30], BranchLine_LT."Field 30") then
                            Summary_L[30] += Qty_L[30];
                    until BranchLine_LT.Next() = 0;

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 1") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 1") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[1] >= 0 then
                            RestLine_LT."Field 1" := Format(QtyInventory_L - ZM_L - Summary_L[1])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 1");

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 2") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 2") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[2] >= 0 then
                            RestLine_LT."Field 2" := Format(QtyInventory_L - ZM_L - Summary_L[2])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 2");

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 3") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 3") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[3] >= 0 then
                            RestLine_LT."Field 3" := Format(QtyInventory_L - ZM_L - Summary_L[3])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 3");

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 4") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 4") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[4] >= 0 then
                            RestLine_LT."Field 4" := Format(QtyInventory_L - ZM_L - Summary_L[4])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 4");

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 5") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 5") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[5] >= 0 then
                            RestLine_LT."Field 5" := Format(QtyInventory_L - ZM_L - Summary_L[5])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 5");

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 6") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 6") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[6] >= 0 then
                            RestLine_LT."Field 6" := Format(QtyInventory_L - ZM_L - Summary_L[6])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 6");

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 7") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 7") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[7] >= 0 then
                            RestLine_LT."Field 7" := Format(QtyInventory_L - ZM_L - Summary_L[7])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 7");

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 8") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 8") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[8] >= 0 then
                            RestLine_LT."Field 8" := Format(QtyInventory_L - ZM_L - Summary_L[8])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 8");

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 9") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 9") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[9] >= 0 then
                            RestLine_LT."Field 9" := Format(QtyInventory_L - ZM_L - Summary_L[9])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 9");

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 10") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 10") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[10] >= 0 then
                            RestLine_LT."Field 10" := Format(QtyInventory_L - ZM_L - Summary_L[10])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 10");

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 11") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 11") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[11] >= 0 then
                            RestLine_LT."Field 11" := Format(QtyInventory_L - ZM_L - Summary_L[11])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 11");

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 12") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 12") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[12] >= 0 then
                            RestLine_LT."Field 12" := Format(QtyInventory_L - ZM_L - Summary_L[12])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 12");

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 13") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 13") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[13] >= 0 then
                            RestLine_LT."Field 13" := Format(QtyInventory_L - ZM_L - Summary_L[13])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 13");

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 14") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 14") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[14] >= 0 then
                            RestLine_LT."Field 14" := Format(QtyInventory_L - ZM_L - Summary_L[14])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 14");

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 15") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 15") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[15] >= 0 then
                            RestLine_LT."Field 15" := Format(QtyInventory_L - ZM_L - Summary_L[15])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 16");

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 16") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 16") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[16] >= 0 then
                            RestLine_LT."Field 16" := Format(QtyInventory_L - ZM_L - Summary_L[16])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 16");

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 17") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 17") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[17] >= 0 then
                            RestLine_LT."Field 17" := Format(QtyInventory_L - ZM_L - Summary_L[17])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 17");

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 18") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 18") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[18] >= 0 then
                            RestLine_LT."Field 18" := Format(QtyInventory_L - ZM_L - Summary_L[18])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 18");

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 19") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 19") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[19] >= 0 then
                            RestLine_LT."Field 19" := Format(QtyInventory_L - ZM_L - Summary_L[19])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 19");

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 20") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 20") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[20] >= 0 then
                            RestLine_LT."Field 20" := Format(QtyInventory_L - ZM_L - Summary_L[20])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 20");

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 21") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 21") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[21] >= 0 then
                            RestLine_LT."Field 21" := Format(QtyInventory_L - ZM_L - Summary_L[21])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 21");

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 22") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 22") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[22] >= 0 then
                            RestLine_LT."Field 22" := Format(QtyInventory_L - ZM_L - Summary_L[22])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 22");

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 23") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 23") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[23] >= 0 then
                            RestLine_LT."Field 23" := Format(QtyInventory_L - ZM_L - Summary_L[23])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 23");

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 24") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 24") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[24] >= 0 then
                            RestLine_LT."Field 24" := Format(QtyInventory_L - ZM_L - Summary_L[24])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 24");

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 25") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 25") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[25] >= 0 then
                            RestLine_LT."Field 25" := Format(QtyInventory_L - ZM_L - Summary_L[25])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 25");

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 26") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 26") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[26] >= 0 then
                            RestLine_LT."Field 26" := Format(QtyInventory_L - ZM_L - Summary_L[26])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 26");

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 27") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 27") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[27] >= 0 then
                            RestLine_LT."Field 27" := Format(QtyInventory_L - ZM_L - Summary_L[27])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 27");

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 28") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 28") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[28] >= 0 then
                            RestLine_LT."Field 28" := Format(QtyInventory_L - ZM_L - Summary_L[28])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 28");

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 29") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 29") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[29] >= 0 then
                            RestLine_LT."Field 29" := Format(QtyInventory_L - ZM_L - Summary_L[29])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 29");

                    if Evaluate(QtyInventory_L, InventorLine_LT."Field 30") then begin
                        if not Evaluate(ZM_L, DistributedLine_LT."Field 30") then
                            ZM_L := 0;
                        if QtyInventory_L - ZM_L - Summary_L[30] >= 0 then
                            RestLine_LT."Field 30" := Format(QtyInventory_L - ZM_L - Summary_L[30])
                        else
                            if QtyInventory_L >= 0 then
                                Error(NotEnoughInventoryErr);
                    end else
                        Clear(RestLine_LT."Field 30");
                    RestLine_LT.Modify();
                end;
            until RestLine_LT.Next() = 0;
    end;

    /// <summary>
    /// CalculateRestLine.
    /// </summary>
    /// <param name="OldLine_PT">Record "BET FN Distribution Line Sale".</param>
    /// <param name="NewLine_PT">Record "BET FN Distribution Line Sale".</param>
    procedure CalculateRestLine(OldLine_PT: Record "BET FN Distribution Line Sale"; NewLine_PT: Record "BET FN Distribution Line Sale")
    var
        RestLine_LT: Record "BET FN Distribution Line Sale";
        NewQuantity_L: Decimal;
        OldQuantity_L: Decimal;
        RestQuantity_L: Decimal;
        RemainingQtyMustBeGreaterThanZeroErr: Label 'Remaining Quantity must be >= 0.';
    begin
        RestLine_LT.SetRange("Allocation Type", NewLine_PT."Allocation Type");
        RestLine_LT.SetRange("Distribution No.", NewLine_PT."Distribution No.");
        RestLine_LT.SetRange("Line Type", RestLine_LT."Line Type"::Rest);
        RestLine_LT.SetRange("Attached to", NewLine_PT."Attached to");
        if RestLine_LT.Find('-') then begin
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 1") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 1") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 1") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 1" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 2") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 2") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 2") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 2" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 3") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 3") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 3") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 3" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 4") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 4") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 4") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 4" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 5") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 5") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 5") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 5" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 6") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 6") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 6") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 6" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 7") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 7") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 7") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 7" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 8") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 8") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 8") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 8" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 9") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 9") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 9") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 9" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 10") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 10") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 10") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 10" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 11") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 11") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 11") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 11" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 12") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 12") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 12") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 12" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 13") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 13") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 13") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 13" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 14") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 14") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 14") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 14" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 15") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 15") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 15") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 15" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 16") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 16") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 16") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 16" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 17") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 17") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 17") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 17" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 18") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 18") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 18") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 18" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 19") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 19") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 19") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 19" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 20") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 20") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 20") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 20" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 21") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 21") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 21") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 21" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 22") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 22") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 22") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 22" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 23") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 23") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 23") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 23" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 24") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 24") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 24") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 24" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 25") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 25") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 25") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 25" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 26") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 26") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 26") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 26" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 27") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 27") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 27") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 27" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 28") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 28") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 28") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 28" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 29") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 29") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 29") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 29" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
            if not Evaluate(NewQuantity_L, NewLine_PT."Field 30") then
                NewQuantity_L := 0;
            if not Evaluate(OldQuantity_L, OldLine_PT."Field 30") then
                OldQuantity_L := 0;
            if not Evaluate(RestQuantity_L, RestLine_LT."Field 30") then
                RestQuantity_L := 0;
            if RestQuantity_L + OldQuantity_L - NewQuantity_L < 0 then
                Error(RemainingQtyMustBeGreaterThanZeroErr);
            RestLine_LT."Field 30" := Format(RestQuantity_L + OldQuantity_L - NewQuantity_L);
        end;
        if RestLine_LT."Field 1" = '0' then
            Clear(RestLine_LT."Field 1");
        if RestLine_LT."Field 2" = '0' then
            Clear(RestLine_LT."Field 2");
        if RestLine_LT."Field 3" = '0' then
            Clear(RestLine_LT."Field 3");
        if RestLine_LT."Field 4" = '0' then
            Clear(RestLine_LT."Field 4");
        if RestLine_LT."Field 5" = '0' then
            Clear(RestLine_LT."Field 5");
        if RestLine_LT."Field 6" = '0' then
            Clear(RestLine_LT."Field 6");
        if RestLine_LT."Field 7" = '0' then
            Clear(RestLine_LT."Field 7");
        if RestLine_LT."Field 8" = '0' then
            Clear(RestLine_LT."Field 8");
        if RestLine_LT."Field 9" = '0' then
            Clear(RestLine_LT."Field 9");
        if RestLine_LT."Field 10" = '0' then
            Clear(RestLine_LT."Field 10");
        if RestLine_LT."Field 11" = '0' then
            Clear(RestLine_LT."Field 11");
        if RestLine_LT."Field 12" = '0' then
            Clear(RestLine_LT."Field 12");
        if RestLine_LT."Field 13" = '0' then
            Clear(RestLine_LT."Field 13");
        if RestLine_LT."Field 14" = '0' then
            Clear(RestLine_LT."Field 14");
        if RestLine_LT."Field 15" = '0' then
            Clear(RestLine_LT."Field 15");
        if RestLine_LT."Field 16" = '0' then
            Clear(RestLine_LT."Field 16");
        if RestLine_LT."Field 17" = '0' then
            Clear(RestLine_LT."Field 17");
        if RestLine_LT."Field 18" = '0' then
            Clear(RestLine_LT."Field 18");
        if RestLine_LT."Field 19" = '0' then
            Clear(RestLine_LT."Field 19");
        if RestLine_LT."Field 20" = '0' then
            Clear(RestLine_LT."Field 20");
        if RestLine_LT."Field 21" = '0' then
            Clear(RestLine_LT."Field 21");
        if RestLine_LT."Field 22" = '0' then
            Clear(RestLine_LT."Field 22");
        if RestLine_LT."Field 23" = '0' then
            Clear(RestLine_LT."Field 23");
        if RestLine_LT."Field 24" = '0' then
            Clear(RestLine_LT."Field 24");
        if RestLine_LT."Field 25" = '0' then
            Clear(RestLine_LT."Field 25");
        if RestLine_LT."Field 26" = '0' then
            Clear(RestLine_LT."Field 26");
        if RestLine_LT."Field 27" = '0' then
            Clear(RestLine_LT."Field 27");
        if RestLine_LT."Field 28" = '0' then
            Clear(RestLine_LT."Field 28");
        if RestLine_LT."Field 29" = '0' then
            Clear(RestLine_LT."Field 29");
        if RestLine_LT."Field 30" = '0' then
            Clear(RestLine_LT."Field 30");

        RestLine_LT."Packing Units" := RestLine_LT."Packing Units" + OldLine_PT."Packing Units" - NewLine_PT."Packing Units";

        RestLine_LT.Modify();
    end;

    /// <summary>
    /// CheckQtyProposal.
    /// </summary>
    /// <param name="DistributionLine_PT">Record "BET FN Distribution Line Sale".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckQtyProposal(DistributionLine_PT: Record "BET FN Distribution Line Sale"): Boolean
    var
        QtyPurposeLine_LT: Record "BET FN Distribution Line Sale";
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
    /// CreateInventoryLine.
    /// </summary>
    /// <param name="DistributionHeader_PT">Record "BET FN Distribution Hdr Sale".</param>
    procedure CreateInventoryLine(DistributionHeader_PT: Record "BET FN Distribution Hdr Sale")
    var
        DistribLine2_LT: Record "BET FN Distribution Line Sale";
        DistributionLine_LT: Record "BET FN Distribution Line Sale";
        SizeRunsAssi_LT: Record "BET FN Size Runs Assigned";
        SizesAssi_LT: Record "BET FN Sizes Assigned";
        Item2_LT: Record Item;
        i_L: Integer;
    begin
        DistributionLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        DistributionLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        DistributionLine_LT.DeleteAll();
        Clear(BelongsTo_G);
        Clear(LineNo_G);
        if (DistributionHeader_PT."Allocation Type" = DistributionHeader_PT."Allocation Type"::Inventory)
          and (DistributionHeader_PT."Item No." <> '')
        then begin
            Item2_LT.Get(DistributionHeader_PT."Item No.");

            SizeRunsAssi_LT.SetRange("Item No.", DistributionHeader_PT."Item No.");
            if DistributionHeader_PT."Size Run" <> '' then
                SizeRunsAssi_LT.SetRange("Size Run", DistributionHeader_PT."Size Run")
            else
                SizeRunsAssi_LT.SetFilter("Size Run", ' <> %1', '');
            if SizeRunsAssi_LT.Find('-') then
                repeat     // Size Run Loop
                    BelongsTo_G += 1;
                    LineNo_G += 100;
                    SizesAssi_LT.SetCurrentKey("Size Run", Sequence);
                    SizesAssi_LT.SetRange("Size Run", SizeRunsAssi_LT."Size Run");
                    if SizesAssi_LT.Find('-') then begin   // Size Loop
                        LineNo_G += 100;
                        DistributionLine_LT.Init();
                        DistributionLine_LT."Allocation Type" := DistributionHeader_PT."Allocation Type";
                        DistributionLine_LT."Distribution No." := DistributionHeader_PT."No.";
                        DistributionLine_LT."Item No." := DistributionHeader_PT."Item No.";
                        DistributionLine_LT."Line Type" := DistributionLine_LT."Line Type"::Size;
                        DistributionLine_LT."Line No." := LineNo_G;
                        DistributionLine_LT."Attached to" := BelongsTo_G;
                        DistributionLine_LT."Size Run" := SizeRunsAssi_LT."Size Run";
                        DistributionLine_LT."Field 1" := SizesAssi_LT.Size;
                        if SizesAssi_LT.Next() <> 0 then
                            DistributionLine_LT."Field 2" := SizesAssi_LT.Size;
                        if SizesAssi_LT.Next() <> 0 then
                            DistributionLine_LT."Field 3" := SizesAssi_LT.Size;
                        if SizesAssi_LT.Next() <> 0 then
                            DistributionLine_LT."Field 4" := SizesAssi_LT.Size;
                        if SizesAssi_LT.Next() <> 0 then
                            DistributionLine_LT."Field 5" := SizesAssi_LT.Size;
                        if SizesAssi_LT.Next() <> 0 then
                            DistributionLine_LT."Field 6" := SizesAssi_LT.Size;
                        if SizesAssi_LT.Next() <> 0 then
                            DistributionLine_LT."Field 7" := SizesAssi_LT.Size;
                        if SizesAssi_LT.Next() <> 0 then
                            DistributionLine_LT."Field 8" := SizesAssi_LT.Size;
                        if SizesAssi_LT.Next() <> 0 then
                            DistributionLine_LT."Field 9" := SizesAssi_LT.Size;
                        if SizesAssi_LT.Next() <> 0 then
                            DistributionLine_LT."Field 10" := SizesAssi_LT.Size;
                        if SizesAssi_LT.Next() <> 0 then
                            DistributionLine_LT."Field 11" := SizesAssi_LT.Size;
                        if SizesAssi_LT.Next() <> 0 then
                            DistributionLine_LT."Field 12" := SizesAssi_LT.Size;
                        if SizesAssi_LT.Next() <> 0 then
                            DistributionLine_LT."Field 13" := SizesAssi_LT.Size;
                        if SizesAssi_LT.Next() <> 0 then
                            DistributionLine_LT."Field 14" := SizesAssi_LT.Size;
                        if SizesAssi_LT.Next() <> 0 then
                            DistributionLine_LT."Field 15" := SizesAssi_LT.Size;
                        if SizesAssi_LT.Next() <> 0 then
                            DistributionLine_LT."Field 16" := SizesAssi_LT.Size;
                        if SizesAssi_LT.Next() <> 0 then
                            DistributionLine_LT."Field 17" := SizesAssi_LT.Size;
                        if SizesAssi_LT.Next() <> 0 then
                            DistributionLine_LT."Field 18" := SizesAssi_LT.Size;
                        if SizesAssi_LT.Next() <> 0 then
                            DistributionLine_LT."Field 19" := SizesAssi_LT.Size;
                        if SizesAssi_LT.Next() <> 0 then
                            DistributionLine_LT."Field 20" := SizesAssi_LT.Size;
                        if SizesAssi_LT.Next() <> 0 then
                            DistributionLine_LT."Field 21" := SizesAssi_LT.Size;
                        if SizesAssi_LT.Next() <> 0 then
                            DistributionLine_LT."Field 22" := SizesAssi_LT.Size;
                        if SizesAssi_LT.Next() <> 0 then
                            DistributionLine_LT."Field 23" := SizesAssi_LT.Size;
                        if SizesAssi_LT.Next() <> 0 then
                            DistributionLine_LT."Field 24" := SizesAssi_LT.Size;
                        if SizesAssi_LT.Next() <> 0 then
                            DistributionLine_LT."Field 25" := SizesAssi_LT.Size;
                        if SizesAssi_LT.Next() <> 0 then
                            DistributionLine_LT."Field 26" := SizesAssi_LT.Size;
                        if SizesAssi_LT.Next() <> 0 then
                            DistributionLine_LT."Field 27" := SizesAssi_LT.Size;
                        if SizesAssi_LT.Next() <> 0 then
                            DistributionLine_LT."Field 28" := SizesAssi_LT.Size;
                        if SizesAssi_LT.Next() <> 0 then
                            DistributionLine_LT."Field 29" := SizesAssi_LT.Size;
                        if SizesAssi_LT.Next() <> 0 then
                            DistributionLine_LT."Field 30" := SizesAssi_LT.Size;

                        DistributionLine_LT.Colour := DistributionHeader_PT.Colour;
                        DistributionLine_LT."Distribute from Location Code" := DistributionHeader_PT."Distribute from Location Code";
                        DistributionLine_LT.Sorting := DistributionLine_LT."Line No." * (-1);
                        DistributionLine_LT.Insert();
                    end;
                    Item2_LT.Reset();
                    Item2_LT.Get(DistributionHeader_PT."Item No.");
                    DistribLine2_LT.Reset();
                    DistribLine2_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
                    DistribLine2_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                    DistribLine2_LT.SetRange("Line Type", DistribLine2_LT."Line Type"::Size);
                    DistribLine2_LT.SetRange("Attached to", BelongsTo_G);
                    DistribLine2_LT.FindFirst();
                    LineNo_G += 100;
                    DistributionLine_LT.Init();
                    DistributionLine_LT."Allocation Type" := DistributionHeader_PT."Allocation Type";
                    DistributionLine_LT."Distribution No." := DistributionHeader_PT."No.";
                    DistributionLine_LT."Line Type" := DistributionLine_LT."Line Type"::Inventory;
                    DistributionLine_LT."Item No." := DistributionHeader_PT."Item No.";
                    DistributionLine_LT."Line No." := LineNo_G;
                    DistributionLine_LT."Attached to" := BelongsTo_G;
                    Item2_LT.SetRange("BET FN Size Run Filter", DistribLine2_LT."Size Run");
                    Item2_LT.SetRange("BET FN Colour Filter", DistributionHeader_PT.Colour);
                    Item2_LT.SetRange("Location Filter", DistributionHeader_PT."Distribute from Location Code");
                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 1");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 1" := Format(Item2_LT.Inventory);
                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 2");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 2" := Format(Item2_LT.Inventory);

                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 3");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 3" := Format(Item2_LT.Inventory);

                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 4");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 4" := Format(Item2_LT.Inventory);

                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 5");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 5" := Format(Item2_LT.Inventory);

                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 6");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 6" := Format(Item2_LT.Inventory);

                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 7");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 7" := Format(Item2_LT.Inventory);

                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 8");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 8" := Format(Item2_LT.Inventory);

                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 9");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 9" := Format(Item2_LT.Inventory);

                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 10");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 10" := Format(Item2_LT.Inventory);
                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 11");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 11" := Format(Item2_LT.Inventory);

                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 12");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 12" := Format(Item2_LT.Inventory);

                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 13");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 13" := Format(Item2_LT.Inventory);

                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 14");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 14" := Format(Item2_LT.Inventory);

                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 15");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 15" := Format(Item2_LT.Inventory);

                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 16");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 16" := Format(Item2_LT.Inventory);

                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 17");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 17" := Format(Item2_LT.Inventory);

                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 18");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 18" := Format(Item2_LT.Inventory);

                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 19");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 19" := Format(Item2_LT.Inventory);

                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 20");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 20" := Format(Item2_LT.Inventory);

                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 21");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 21" := Format(Item2_LT.Inventory);

                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 22");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 22" := Format(Item2_LT.Inventory);

                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 23");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 23" := Format(Item2_LT.Inventory);

                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 24");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 24" := Format(Item2_LT.Inventory);
                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 25");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 25" := Format(Item2_LT.Inventory);

                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 26");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 26" := Format(Item2_LT.Inventory);

                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 27");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 27" := Format(Item2_LT.Inventory);

                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 28");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 28" := Format(Item2_LT.Inventory);

                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 29");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 29" := Format(Item2_LT.Inventory);

                    Item2_LT.SetRange("BET FN Sizes Filter", DistribLine2_LT."Field 30");
                    Item2_LT.CalcFields(Inventory);
                    if Item2_LT.Inventory <> 0 then
                        DistributionLine_LT."Field 30" := Format(Item2_LT.Inventory);
                    DistributionLine_LT.Colour := DistributionHeader_PT.Colour;
                    DistributionLine_LT.Sorting := DistributionLine_LT."Line No." * (-1);
                    DistributionLine_LT.Insert();
                    LineNo_G += 100;
                    DistributionLine_LT.Init();
                    DistributionLine_LT."Allocation Type" := DistributionHeader_PT."Allocation Type";
                    DistributionLine_LT."Distribution No." := DistributionHeader_PT."No.";
                    DistributionLine_LT."Line Type" := DistributionLine_LT."Line Type"::Distribute;
                    DistributionLine_LT."Item No." := DistributionHeader_PT."Item No.";
                    DistributionLine_LT."Line No." := LineNo_G;
                    DistributionLine_LT."Attached to" := BelongsTo_G;
                    DistributionLine_LT.Colour := DistributionHeader_PT.Colour;
                    DistributionLine_LT.Sorting := DistributionLine_LT."Line No." * (-1);
                    DistributionLine_LT.Insert();

                    if DistributionHeader_PT."Distribution Option" = DistributionHeader_PT."Distribution Option"::"Packing Unit" then begin
                        LineNo_G += 100;
                        DistributionLine_LT.Init();
                        DistributionLine_LT."Allocation Type" := DistributionHeader_PT."Allocation Type";
                        DistributionLine_LT."Distribution No." := DistributionHeader_PT."No.";
                        DistributionLine_LT."Line Type" := DistributionLine_LT."Line Type"::Lot;
                        DistributionLine_LT."Item No." := DistributionHeader_PT."Item No.";
                        DistributionLine_LT."Line No." := LineNo_G;
                        DistributionLine_LT.Colour := DistributionHeader_PT.Colour;
                        DistributionLine_LT."Attached to" := BelongsTo_G;
                        DistributionLine_LT.Sorting := DistributionLine_LT."Line No." * (-1);
                        DistributionLine_LT.Insert();
                    end;

                    LineNo_G += 100;
                    DistributionLine_LT.Init();
                    DistributionLine_LT."Allocation Type" := DistributionHeader_PT."Allocation Type";
                    DistributionLine_LT."Distribution No." := DistributionHeader_PT."No.";
                    DistributionLine_LT."Line Type" := DistributionLine_LT."Line Type"::Hold;
                    DistributionLine_LT."Item No." := DistributionHeader_PT."Item No.";
                    DistributionLine_LT."Line No." := LineNo_G;
                    DistributionLine_LT."Attached to" := BelongsTo_G;
                    DistributionLine_LT.Colour := DistributionHeader_PT.Colour;
                    DistributionLine_LT.Sorting := DistributionLine_LT."Line No." * (-1);
                    DistributionLine_LT.Insert();
                    LineNo_G += 100;
                    DistributionLine_LT.Init();
                    DistributionLine_LT."Allocation Type" := DistributionHeader_PT."Allocation Type";
                    DistributionLine_LT."Distribution No." := DistributionHeader_PT."No.";
                    DistributionLine_LT."Line Type" := DistributionLine_LT."Line Type"::Rest;
                    DistributionLine_LT."Item No." := DistributionHeader_PT."Item No.";
                    DistributionLine_LT."Line No." := LineNo_G;
                    DistributionLine_LT."Attached to" := BelongsTo_G;
                    DistributionLine_LT.Colour := DistributionHeader_PT.Colour;
                    DistributionLine_LT.Sorting := DistributionLine_LT."Line No." * (-1);
                    DistributionLine_LT.Insert();

                    if (DistributionHeader_PT."Distribution Option" = DistributionHeader_PT."Distribution Option"::Proposal) and
                       (DistributionHeader_PT."Qty. of Proposal Lines" > 0)
                    then
                        for i_L := 1 to DistributionHeader_PT."Qty. of Proposal Lines" do begin
                            LineNo_G += 100;
                            DistributionLine_LT.Init();
                            DistributionLine_LT."Allocation Type" := DistributionHeader_PT."Allocation Type";
                            DistributionLine_LT."Distribution No." := DistributionHeader_PT."No.";
                            DistributionLine_LT."Line Type" := DistributionLine_LT."Line Type"::Proposal;
                            DistributionLine_LT."Item No." := DistributionHeader_PT."Item No.";
                            DistributionLine_LT."Line No." := LineNo_G;
                            DistributionLine_LT."Attached to" := BelongsTo_G;
                            DistributionLine_LT."Qty. Proposal" := i_L;
                            DistributionLine_LT.Colour := DistributionHeader_PT.Colour;
                            DistributionLine_LT.Sorting := DistributionLine_LT."Line No." * (-1);
                            DistributionLine_LT.Insert();
                        end;

                    Location_GT.Reset();
                    Location_GT.SetCurrentKey("BET FN Ranking", "BET FN Sequence");
                    Location_GT.SetRange(Location_GT."BET FN Active", true);
                    Location_GT.Ascending(false);
                    Location_GT.SetFilter("BET FN Ranking", '>%1', 0);

                    if DistributionHeader_PT."Inventory Filter" <> '' then
                        Location_GT.SetFilter(Code, DistributionHeader_PT."Inventory Filter");
                    if Location_GT.Find('-') then begin
                        LineNo_G += 100;   // Blank Line
                        DistributionLine_LT.Init();
                        DistributionLine_LT."Allocation Type" := DistributionHeader_PT."Allocation Type";
                        DistributionLine_LT."Distribution No." := DistributionHeader_PT."No.";
                        DistributionLine_LT."Line Type" := DistributionLine_LT."Line Type"::Branch;
                        DistributionLine_LT."Item No." := DistributionHeader_PT."Item No.";
                        DistributionLine_LT."Line No." := LineNo_G;
                        DistributionLine_LT."Attached to" := BelongsTo_G;
                        DistributionLine_LT."Location Code" := '';
                        DistributionLine_LT.Ranking := 0;
                        DistributionLine_LT.Colour := DistributionHeader_PT.Colour;
                        DistributionLine_LT."Size Run" := DistributionHeader_PT."Size Run";
                        DistributionLine_LT."Distribute from Location Code" := DistributionHeader_PT."Distribute from Location Code";
                        DistributionLine_LT.Sorting := DistributionLine_LT."Line No." * (-1);
                        DistributionLine_LT.Insert();
                        repeat
                            LineNo_G += 100;
                            DistributionLine_LT.Init();
                            DistributionLine_LT."Allocation Type" := DistributionHeader_PT."Allocation Type";
                            DistributionLine_LT."Distribution No." := DistributionHeader_PT."No.";
                            DistributionLine_LT."Line Type" := DistributionLine_LT."Line Type"::Branch;
                            DistributionLine_LT."Item No." := DistributionHeader_PT."Item No.";
                            DistributionLine_LT."Line No." := LineNo_G;
                            DistributionLine_LT."Attached to" := BelongsTo_G;
                            DistributionLine_LT."Location Code" := Location_GT.Code;
                            DistributionLine_LT.Ranking := Location_GT."BET FN Ranking";
                            DistributionLine_LT.Colour := DistributionHeader_PT.Colour;
                            DistributionLine_LT."Size Run" := DistributionHeader_PT."Size Run";
                            DistributionLine_LT."Distribute from Location Code" := DistributionHeader_PT."Distribute from Location Code";
                            DistributionLine_LT.Sorting := DistributionLine_LT."Line No." * (-1);
                            DistributionLine_LT.Insert();
                        until Location_GT.Next() = 0;
                    end;
                until SizeRunsAssi_LT.Next() = 0;
        end;

        CalculateRankingPercent(DistributionHeader_PT);
        "CalculateDistribLine%"(DistributionHeader_PT);
        CalculateRest(DistributionHeader_PT);
    end;

    /// <summary>
    /// Distribute1LotByRanking.
    /// </summary>
    /// <param name="DistributionHeader_PT">Record "BET FN Distribution Hdr Sale".</param>
    procedure Distribute1LotByRanking(DistributionHeader_PT: Record "BET FN Distribution Hdr Sale")
    var
        BranchLine_LT: Record "BET FN Distribution Line Sale";
        RestLine_LT: Record "BET FN Distribution Line Sale";
        UQuantity_L: Decimal;
    begin
        RestLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        RestLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        RestLine_LT.SetRange("Line Type", RestLine_LT."Line Type"::Rest);
        if RestLine_LT.Find('-') then
            repeat
                UQuantity_L := RestLine_LT."Packing Units";
                if UQuantity_L > 0 then begin
                    BranchLine_LT.Reset();
                    BranchLine_LT.SetCurrentKey("Allocation Type", "Distribution No.", "Line Type", Ranking, Sorting, "Attached to");
                    BranchLine_LT.Ascending(false);
                    BranchLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
                    BranchLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                    BranchLine_LT.SetRange("Line Type", BranchLine_LT."Line Type"::Branch);
                    BranchLine_LT.SetRange("Attached to", RestLine_LT."Attached to");
                    BranchLine_LT.SetFilter(Ranking, ' <> %1', 0);

                    if BranchLine_LT.Find('-') then
                        repeat
                            BranchLine_LT."Packing Units" := BranchLine_LT."Packing Units" + 1;
                            CalculateBranchLineLotQty(BranchLine_LT, true);
                            BranchLine_LT := NewDistribLine_GT;
                            BranchLine_LT.Modify();

                            RestLine_LT."Packing Units" := RestLine_LT."Packing Units" - 1;
                            RestLine_LT.Modify();
                        until (BranchLine_LT.Next() = 0) or (RestLine_LT."Packing Units" < 1);
                end;
            until RestLine_LT.Next() = 0;

        CalculateRest(DistributionHeader_PT);
    end;

    /// <summary>
    /// Distribute1PieceByRanking.
    /// </summary>
    /// <param name="DistributionHeader_PT">Record "BET FN Distribution Hdr Sale".</param>
    procedure Distribute1PieceByRanking(DistributionHeader_PT: Record "BET FN Distribution Hdr Sale")
    var
        BranchLine_LT: Record "BET FN Distribution Line Sale";
        RestLine_LT: Record "BET FN Distribution Line Sale";
        FM_L: Decimal;
        RM_L: Decimal;
    begin
        RestLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        RestLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        RestLine_LT.SetRange("Line Type", RestLine_LT."Line Type"::Rest);
        if RestLine_LT.Find('-') then
            repeat
                BranchLine_LT.Reset();
                BranchLine_LT.SetCurrentKey("Allocation Type", "Distribution No.", "Line Type", Ranking, Sorting, "Attached to");
                BranchLine_LT.Ascending(false);
                BranchLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
                BranchLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                BranchLine_LT.SetRange("Line Type", BranchLine_LT."Line Type"::Branch);
                BranchLine_LT.SetFilter(Ranking, ' <> %1', 0);
                BranchLine_LT.SetRange("Attached to", RestLine_LT."Attached to");
                if BranchLine_LT.Find('-') then
                    repeat
                        if Evaluate(RM_L, RestLine_LT."Field 1") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 1") then
                                FM_L := 0;
                            BranchLine_LT."Field 1" := Format(FM_L + 1);
                            RestLine_LT."Field 1" := Format(RM_L - 1);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 2") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 2") then
                                FM_L := 0;
                            BranchLine_LT."Field 2" := Format(FM_L + 1);
                            RestLine_LT."Field 2" := Format(RM_L - 1);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 3") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 3") then
                                FM_L := 0;
                            BranchLine_LT."Field 3" := Format(FM_L + 1);
                            RestLine_LT."Field 3" := Format(RM_L - 1);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 4") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 4") then
                                FM_L := 0;
                            BranchLine_LT."Field 4" := Format(FM_L + 1);
                            RestLine_LT."Field 4" := Format(RM_L - 1);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 5") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 5") then
                                FM_L := 0;
                            BranchLine_LT."Field 5" := Format(FM_L + 1);
                            RestLine_LT."Field 5" := Format(RM_L - 1);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 6") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 6") then
                                FM_L := 0;
                            BranchLine_LT."Field 6" := Format(FM_L + 1);
                            RestLine_LT."Field 6" := Format(RM_L - 1);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 7") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 7") then
                                FM_L := 0;
                            BranchLine_LT."Field 7" := Format(FM_L + 1);
                            RestLine_LT."Field 7" := Format(RM_L - 1);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 8") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 8") then
                                FM_L := 0;
                            BranchLine_LT."Field 8" := Format(FM_L + 1);
                            RestLine_LT."Field 8" := Format(RM_L - 1);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 9") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 9") then
                                FM_L := 0;
                            BranchLine_LT."Field 9" := Format(FM_L + 1);
                            RestLine_LT."Field 9" := Format(RM_L - 1);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 10") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 10") then
                                FM_L := 0;
                            BranchLine_LT."Field 10" := Format(FM_L + 1);
                            RestLine_LT."Field 10" := Format(RM_L - 1);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 11") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 11") then
                                FM_L := 0;
                            BranchLine_LT."Field 11" := Format(FM_L + 1);
                            RestLine_LT."Field 11" := Format(RM_L - 1);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 12") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 12") then
                                FM_L := 0;
                            BranchLine_LT."Field 12" := Format(FM_L + 1);
                            RestLine_LT."Field 12" := Format(RM_L - 1);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 13") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 13") then
                                FM_L := 0;
                            BranchLine_LT."Field 13" := Format(FM_L + 1);
                            RestLine_LT."Field 13" := Format(RM_L - 1);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 14") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 14") then
                                FM_L := 0;
                            BranchLine_LT."Field 14" := Format(FM_L + 1);
                            RestLine_LT."Field 14" := Format(RM_L - 1);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 15") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 15") then
                                FM_L := 0;
                            BranchLine_LT."Field 15" := Format(FM_L + 1);
                            RestLine_LT."Field 15" := Format(RM_L - 1);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 16") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 16") then
                                FM_L := 0;
                            BranchLine_LT."Field 16" := Format(FM_L + 1);
                            RestLine_LT."Field 16" := Format(RM_L - 1);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 17") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 17") then
                                FM_L := 0;
                            BranchLine_LT."Field 17" := Format(FM_L + 1);
                            RestLine_LT."Field 17" := Format(RM_L - 1);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 18") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 18") then
                                FM_L := 0;
                            BranchLine_LT."Field 18" := Format(FM_L + 1);
                            RestLine_LT."Field 18" := Format(RM_L - 1);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 19") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 19") then
                                FM_L := 0;
                            BranchLine_LT."Field 19" := Format(FM_L + 1);
                            RestLine_LT."Field 19" := Format(RM_L - 1);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 20") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 20") then
                                FM_L := 0;
                            BranchLine_LT."Field 20" := Format(FM_L + 1);
                            RestLine_LT."Field 20" := Format(RM_L - 1);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 21") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 21") then
                                FM_L := 0;
                            BranchLine_LT."Field 21" := Format(FM_L + 1);
                            RestLine_LT."Field 21" := Format(RM_L - 1);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 22") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 22") then
                                FM_L := 0;
                            BranchLine_LT."Field 22" := Format(FM_L + 1);
                            RestLine_LT."Field 22" := Format(RM_L - 1);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 23") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 23") then
                                FM_L := 0;
                            BranchLine_LT."Field 23" := Format(FM_L + 1);
                            RestLine_LT."Field 23" := Format(RM_L - 1);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 24") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 24") then
                                FM_L := 0;
                            BranchLine_LT."Field 24" := Format(FM_L + 1);
                            RestLine_LT."Field 24" := Format(RM_L - 1);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 25") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 25") then
                                FM_L := 0;
                            BranchLine_LT."Field 25" := Format(FM_L + 1);
                            RestLine_LT."Field 25" := Format(RM_L - 1);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 26") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 26") then
                                FM_L := 0;
                            BranchLine_LT."Field 26" := Format(FM_L + 1);
                            RestLine_LT."Field 26" := Format(RM_L - 1);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 27") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 27") then
                                FM_L := 0;
                            BranchLine_LT."Field 27" := Format(FM_L + 1);
                            RestLine_LT."Field 27" := Format(RM_L - 1);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 28") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 28") then
                                FM_L := 0;
                            BranchLine_LT."Field 28" := Format(FM_L + 1);
                            RestLine_LT."Field 28" := Format(RM_L - 1);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 29") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 29") then
                                FM_L := 0;
                            BranchLine_LT."Field 29" := Format(FM_L + 1);
                            RestLine_LT."Field 29" := Format(RM_L - 1);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 30") and (RM_L > 0) then begin
                            if not Evaluate(FM_L, BranchLine_LT."Field 30") then
                                FM_L := 0;
                            BranchLine_LT."Field 30" := Format(FM_L + 1);
                            RestLine_LT."Field 30" := Format(RM_L - 1);
                        end;
                        BranchLine_LT.Modify();
                        RestLine_LT.Modify();
                    until BranchLine_LT.Next() = 0;
            until RestLine_LT.Next() = 0;   // RestLine
    end;

    /// <summary>
    /// DistributeLots.
    /// </summary>
    /// <param name="DistributionHeader_PT">Record "BET FN Distribution Hdr Sale".</param>
    procedure DistributeLots(DistributionHeader_PT: Record "BET FN Distribution Hdr Sale")
    var
        BranchLine_LT: Record "BET FN Distribution Line Sale";
        RestLine_LT: Record "BET FN Distribution Line Sale";
        "Ranking%_L": Decimal;
        UQuantity_L: Decimal;
        VM_L: Decimal;
    begin
        RestLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        RestLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        RestLine_LT.SetRange("Line Type", RestLine_LT."Line Type"::Rest);
        if RestLine_LT.Find('-') then
            repeat
                UQuantity_L := RestLine_LT."Packing Units";
                if UQuantity_L > 0 then begin
                    BranchLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
                    BranchLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                    BranchLine_LT.SetRange("Line Type", BranchLine_LT."Line Type"::Branch);
                    BranchLine_LT.SetRange("Attached to", RestLine_LT."Attached to");
                    BranchLine_LT.SetRange("Qty. (Distributed)", false);    // don't distribute Lot if the quantities are distributed
                    if BranchLine_LT.Find('-') then
                        repeat
                            BranchLine_LT.CalcFields("Ranking Total");
                            if BranchLine_LT."Ranking Total" <> 0 then
                                "Ranking%_L" := Round((BranchLine_LT.Ranking / BranchLine_LT."Ranking Total") * 100, 0.01)
                            else
                                "Ranking%_L" := 0;
                            VM_L := Round(UQuantity_L * ("Ranking%_L" / 100), 1, '<');
                            BranchLine_LT."Packing Units" := VM_L;
                            CalculateBranchLineLotQty(BranchLine_LT, true);
                            BranchLine_LT := NewDistribLine_GT;
                            BranchLine_LT.Modify();

                            RestLine_LT."Packing Units" := RestLine_LT."Packing Units" - VM_L;
                            RestLine_LT.Modify();
                        until BranchLine_LT.Next() = 0;
                end;
            until RestLine_LT.Next() = 0;
        CalculateRest(DistributionHeader_PT);
    end;

    /// <summary>
    /// DistributeQty.
    /// </summary>
    /// <param name="DistributionHeader_PT">Record "BET FN Distribution Hdr Sale".</param>
    procedure DistributeQty(DistributionHeader_PT: Record "BET FN Distribution Hdr Sale")
    var
        BranchLine_LT: Record "BET FN Distribution Line Sale";
        RestLine_LT: Record "BET FN Distribution Line Sale";
        "Ranking%_L": Decimal;
        RM_L: Decimal;
        URM_L: array[30] of Decimal;
        VM_L: Decimal;
    begin
        RestLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
        RestLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
        RestLine_LT.SetRange("Line Type", RestLine_LT."Line Type"::Rest);
        if RestLine_LT.Find('-') then
            repeat
                BranchLine_LT.SetRange("Allocation Type", DistributionHeader_PT."Allocation Type");
                BranchLine_LT.SetRange("Distribution No.", DistributionHeader_PT."No.");
                BranchLine_LT.SetRange("Line Type", BranchLine_LT."Line Type"::Branch);
                BranchLine_LT.SetRange("Attached to", RestLine_LT."Attached to");
                BranchLine_LT.SetRange("Packing Units", 0);   // distribute only quantities without lot
                if BranchLine_LT.Find('-') then begin
                    Clear(URM_L);
                    if not Evaluate(URM_L[1], RestLine_LT."Field 1") then
                        URM_L[1] := 0;
                    if not Evaluate(URM_L[2], RestLine_LT."Field 2") then
                        URM_L[2] := 0;
                    if not Evaluate(URM_L[3], RestLine_LT."Field 3") then
                        URM_L[3] := 0;
                    if not Evaluate(URM_L[4], RestLine_LT."Field 4") then
                        URM_L[4] := 0;
                    if not Evaluate(URM_L[5], RestLine_LT."Field 5") then
                        URM_L[5] := 0;
                    if not Evaluate(URM_L[6], RestLine_LT."Field 6") then
                        URM_L[6] := 0;
                    if not Evaluate(URM_L[7], RestLine_LT."Field 7") then
                        URM_L[7] := 0;
                    if not Evaluate(URM_L[8], RestLine_LT."Field 8") then
                        URM_L[8] := 0;
                    if not Evaluate(URM_L[9], RestLine_LT."Field 9") then
                        URM_L[9] := 0;
                    if not Evaluate(URM_L[10], RestLine_LT."Field 10") then
                        URM_L[10] := 0;
                    if not Evaluate(URM_L[11], RestLine_LT."Field 11") then
                        URM_L[11] := 0;
                    if not Evaluate(URM_L[12], RestLine_LT."Field 12") then
                        URM_L[12] := 0;
                    if not Evaluate(URM_L[13], RestLine_LT."Field 13") then
                        URM_L[13] := 0;
                    if not Evaluate(URM_L[14], RestLine_LT."Field 14") then
                        URM_L[14] := 0;
                    if not Evaluate(URM_L[15], RestLine_LT."Field 15") then
                        URM_L[15] := 0;
                    if not Evaluate(URM_L[16], RestLine_LT."Field 16") then
                        URM_L[16] := 0;
                    if not Evaluate(URM_L[17], RestLine_LT."Field 17") then
                        URM_L[17] := 0;
                    if not Evaluate(URM_L[18], RestLine_LT."Field 18") then
                        URM_L[18] := 0;
                    if not Evaluate(URM_L[19], RestLine_LT."Field 19") then
                        URM_L[19] := 0;
                    if not Evaluate(URM_L[20], RestLine_LT."Field 20") then
                        URM_L[20] := 0;
                    if not Evaluate(URM_L[21], RestLine_LT."Field 21") then
                        URM_L[21] := 0;
                    if not Evaluate(URM_L[22], RestLine_LT."Field 22") then
                        URM_L[22] := 0;
                    if not Evaluate(URM_L[23], RestLine_LT."Field 23") then
                        URM_L[23] := 0;
                    if not Evaluate(URM_L[24], RestLine_LT."Field 24") then
                        URM_L[24] := 0;
                    if not Evaluate(URM_L[25], RestLine_LT."Field 25") then
                        URM_L[25] := 0;
                    if not Evaluate(URM_L[26], RestLine_LT."Field 26") then
                        URM_L[26] := 0;
                    if not Evaluate(URM_L[27], RestLine_LT."Field 27") then
                        URM_L[27] := 0;
                    if not Evaluate(URM_L[28], RestLine_LT."Field 28") then
                        URM_L[28] := 0;
                    if not Evaluate(URM_L[29], RestLine_LT."Field 29") then
                        URM_L[29] := 0;
                    if not Evaluate(URM_L[30], RestLine_LT."Field 30") then
                        URM_L[30] := 0;
                    repeat
                        BranchLine_LT.CalcFields("Ranking Total");
                        if BranchLine_LT."Ranking Total" <> 0 then
                            "Ranking%_L" := Round((BranchLine_LT.Ranking / BranchLine_LT."Ranking Total") * 100, 0.01)
                        else
                            "Ranking%_L" := 0;
                        if Evaluate(RM_L, RestLine_LT."Field 1") and (URM_L[1] > 0) then begin
                            VM_L := Round(URM_L[1] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 1" := Format(VM_L);
                            RestLine_LT."Field 1" := Format(RM_L - VM_L);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 2") and (URM_L[2] > 0) then begin
                            VM_L := Round(URM_L[2] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 2" := Format(VM_L);
                            RestLine_LT."Field 2" := Format(RM_L - VM_L);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 3") and (URM_L[3] > 0) then begin
                            VM_L := Round(URM_L[3] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 3" := Format(VM_L);
                            RestLine_LT."Field 3" := Format(RM_L - VM_L);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 4") and (URM_L[4] > 0) then begin
                            VM_L := Round(URM_L[4] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 4" := Format(VM_L);
                            RestLine_LT."Field 4" := Format(RM_L - VM_L);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 5") and (URM_L[5] > 0) then begin
                            VM_L := Round(URM_L[5] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 5" := Format(VM_L);
                            RestLine_LT."Field 5" := Format(RM_L - VM_L);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 6") and (URM_L[6] > 0) then begin
                            VM_L := Round(URM_L[6] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 6" := Format(VM_L);
                            RestLine_LT."Field 6" := Format(RM_L - VM_L);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 7") and (URM_L[7] > 0) then begin
                            VM_L := Round(URM_L[7] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 7" := Format(VM_L);
                            RestLine_LT."Field 7" := Format(RM_L - VM_L);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 8") and (URM_L[8] > 0) then begin
                            VM_L := Round(URM_L[8] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 8" := Format(VM_L);
                            RestLine_LT."Field 8" := Format(RM_L - VM_L);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 9") and (URM_L[9] > 0) then begin
                            VM_L := Round(URM_L[9] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 9" := Format(VM_L);
                            RestLine_LT."Field 9" := Format(RM_L - VM_L);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 10") and (URM_L[10] > 0) then begin
                            VM_L := Round(URM_L[10] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 10" := Format(VM_L);
                            RestLine_LT."Field 10" := Format(RM_L - VM_L);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 11") and (URM_L[11] > 0) then begin
                            VM_L := Round(URM_L[11] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 11" := Format(VM_L);
                            RestLine_LT."Field 11" := Format(RM_L - VM_L);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 12") and (URM_L[12] > 0) then begin
                            VM_L := Round(URM_L[12] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 12" := Format(VM_L);
                            RestLine_LT."Field 12" := Format(RM_L - VM_L);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 13") and (URM_L[13] > 0) then begin
                            VM_L := Round(URM_L[13] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 13" := Format(VM_L);
                            RestLine_LT."Field 13" := Format(RM_L - VM_L);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 14") and (URM_L[14] > 0) then begin
                            VM_L := Round(URM_L[14] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 14" := Format(VM_L);
                            RestLine_LT."Field 14" := Format(RM_L - VM_L);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 15") and (URM_L[15] > 0) then begin
                            VM_L := Round(URM_L[15] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 15" := Format(VM_L);
                            RestLine_LT."Field 15" := Format(RM_L - VM_L);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 16") and (URM_L[16] > 0) then begin
                            VM_L := Round(URM_L[16] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 16" := Format(VM_L);
                            RestLine_LT."Field 16" := Format(RM_L - VM_L);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 17") and (URM_L[17] > 0) then begin
                            VM_L := Round(URM_L[17] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 17" := Format(VM_L);
                            RestLine_LT."Field 17" := Format(RM_L - VM_L);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 18") and (URM_L[18] > 0) then begin
                            VM_L := Round(URM_L[18] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 18" := Format(VM_L);
                            RestLine_LT."Field 18" := Format(RM_L - VM_L);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 19") and (URM_L[19] > 0) then begin
                            VM_L := Round(URM_L[19] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 19" := Format(VM_L);
                            RestLine_LT."Field 19" := Format(RM_L - VM_L);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 20") and (URM_L[20] > 0) then begin
                            VM_L := Round(URM_L[20] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 20" := Format(VM_L);
                            RestLine_LT."Field 20" := Format(RM_L - VM_L);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 21") and (URM_L[21] > 0) then begin
                            VM_L := Round(URM_L[21] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 21" := Format(VM_L);
                            RestLine_LT."Field 21" := Format(RM_L - VM_L);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 22") and (URM_L[22] > 0) then begin
                            VM_L := Round(URM_L[22] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 22" := Format(VM_L);
                            RestLine_LT."Field 22" := Format(RM_L - VM_L);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 23") and (URM_L[23] > 0) then begin
                            VM_L := Round(URM_L[23] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 23" := Format(VM_L);
                            RestLine_LT."Field 23" := Format(RM_L - VM_L);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 24") and (URM_L[24] > 0) then begin
                            VM_L := Round(URM_L[24] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 24" := Format(VM_L);
                            RestLine_LT."Field 24" := Format(RM_L - VM_L);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 25") and (URM_L[25] > 0) then begin
                            VM_L := Round(URM_L[25] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 25" := Format(VM_L);
                            RestLine_LT."Field 25" := Format(RM_L - VM_L);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 26") and (URM_L[26] > 0) then begin
                            VM_L := Round(URM_L[26] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 26" := Format(VM_L);
                            RestLine_LT."Field 26" := Format(RM_L - VM_L);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 27") and (URM_L[27] > 0) then begin
                            VM_L := Round(URM_L[27] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 27" := Format(VM_L);
                            RestLine_LT."Field 27" := Format(RM_L - VM_L);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 28") and (URM_L[28] > 0) then begin
                            VM_L := Round(URM_L[28] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 28" := Format(VM_L);
                            RestLine_LT."Field 28" := Format(RM_L - VM_L);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 29") and (URM_L[29] > 0) then begin
                            VM_L := Round(URM_L[29] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 29" := Format(VM_L);
                            RestLine_LT."Field 29" := Format(RM_L - VM_L);
                        end;
                        if Evaluate(RM_L, RestLine_LT."Field 30") and (URM_L[30] > 0) then begin
                            VM_L := Round(URM_L[30] * ("Ranking%_L" / 100), 1, '<');
                            if VM_L > 0 then
                                BranchLine_LT."Field 30" := Format(VM_L);
                            RestLine_LT."Field 30" := Format(RM_L - VM_L);
                        end;
                        BranchLine_LT."Qty. (Distributed)" := true;
                        BranchLine_LT.Modify();
                        RestLine_LT.Modify();
                    until BranchLine_LT.Next() = 0;
                end;
            until RestLine_LT.Next() = 0;   // Restline
    end;

    /// <summary>
    /// CalcRestQty.
    /// </summary>
    /// <param name="ChangedFieldNo_P">Integer.</param>
    /// <param name="Value_P">Code[10].</param>
    procedure CalcRestQty(ChangedFieldNo_P: Integer; Value_P: Code[10])
    var
        DistribHeader_LT: Record "BET FN Distribution Hdr Sale";
        DistribLineActualQty_LT: Record "BET FN Distribution Line Sale";
        DistribLineBranch_LT: Record "BET FN Distribution Line Sale";
        DistribLineRestQty_LT: Record "BET FN Distribution Line Sale";
        Recref1_LTR: RecordRef;
        Recref2_LTR: RecordRef;
        Recref_LTR: RecordRef;
        Fieldref1_L: FieldRef;
        Fieldref2_L: FieldRef;
        Fieldref_L: FieldRef;
        tmp_L: Code[10];
        FieldAmount_L: Decimal;
        RecAmount_L: Decimal;
        tmp1_L: Decimal;
        YouCanOnlyDistributeRemainingQtyErr: Label 'You can only distribute the remaining quantity.';
    begin
        DistribHeader_LT.Get("Distribution No.");

        if not Evaluate(RecAmount_L, Value_P) then
            RecAmount_L := 0;
        ControlDistribQty(ChangedFieldNo_P, RecAmount_L);
        Clear(DistribLineRestQty_LT);
        Clear(DistribLineBranch_LT);
        Clear(DistribLineActualQty_LT);
        Clear(Recref_LTR);
        Clear(Recref1_LTR);
        Clear(Recref2_LTR);
        Recref_LTR.Open(Database::"BET FN Distribution Line Sale");
        Recref1_LTR.Open(Database::"BET FN Distribution Line Sale");
        Recref2_LTR.Open(Database::"BET FN Distribution Line Sale");
        FieldAmount_L := 0;

        DistribLineActualQty_LT.SetCurrentKey("Attached to");
        DistribLineActualQty_LT.SetRange("Distribution No.", "Distribution No.");
        DistribLineActualQty_LT.SetRange("Line Type", DistribLineActualQty_LT."Line Type"::Distribute);
        DistribLineActualQty_LT.SetRange("Attached to", "Attached to");

        DistribLineRestQty_LT.SetCurrentKey("Attached to");
        DistribLineRestQty_LT.SetRange("Distribution No.", "Distribution No.");
        DistribLineRestQty_LT.SetRange("Line Type", DistribLineRestQty_LT."Line Type"::Rest);
        DistribLineRestQty_LT.SetRange("Attached to", "Attached to");

        DistribLineBranch_LT.SetCurrentKey("Attached to");
        DistribLineBranch_LT.SetRange("Distribution No.", "Distribution No.");
        DistribLineBranch_LT.SetRange("Line Type", DistribLineBranch_LT."Line Type"::Branch);
        DistribLineBranch_LT.SetRange("Attached to", "Attached to");
        DistribLineBranch_LT.SetFilter("Line No.", '<>%1', "Line No.");   // since the value of the Rec is not yet in the database

#pragma warning disable AL0432
        OnAfterCalcRestQtyDistributionLineAddFilters(DistribHeader_LT, DistribLineActualQty_LT, DistribLineBranch_LT, DistribLineRestQty_LT, ChangedFieldNo_P, Value_P, RecAmount_L);
#pragma warning restore AL0432
        OnAfterCalcRestQtyDistributionLineAddFilters2(Rec, DistribHeader_LT, DistribLineActualQty_LT, DistribLineBranch_LT, DistribLineRestQty_LT, ChangedFieldNo_P, Value_P, RecAmount_L);

        Recref1_LTR.GetTable(DistribLineRestQty_LT);
        Recref2_LTR.GetTable(DistribLineActualQty_LT);
        Recref_LTR.GetTable(DistribLineBranch_LT);

        if Recref1_LTR.Find('-') and Recref2_LTR.Find('-') then begin
            // distribution quantity, but only if the Rec is not a distribution line, since the old value is still in it
            if not ("Line Type" = "Line Type"::Distribute) then begin
                Fieldref2_L := Recref2_LTR.Field(ChangedFieldNo_P);
                tmp_L := Fieldref2_L.Value();
                if Evaluate(tmp1_L, tmp_L) then
                    FieldAmount_L := tmp1_L;
            end;

            // all branch quantities
            if Recref_LTR.FindSet(false) then
                repeat
                    Fieldref_L := Recref_LTR.Field(ChangedFieldNo_P);
                    tmp_L := Fieldref_L.Value();
                    if Evaluate(tmp1_L, tmp_L) then
                        FieldAmount_L -= tmp1_L;
                until Recref_LTR.Next() = 0;

            if "Line Type" = "Line Type"::Distribute then
                FieldAmount_L += RecAmount_L
            else
                FieldAmount_L -= RecAmount_L;

            // new value remaining quantity
            if DistribHeader_LT."Contract Quantity" then
                if FieldAmount_L < 0 then
                    Error(YouCanOnlyDistributeRemainingQtyErr)
                else begin
                    Fieldref1_L := Recref1_LTR.Field(ChangedFieldNo_P);
                    Fieldref1_L.Value(Format(FieldAmount_L));
                    Recref1_LTR.Modify();
                end
            else begin
                Fieldref1_L := Recref1_LTR.Field(ChangedFieldNo_P);
                Fieldref1_L.Value(Format(FieldAmount_L));
                Recref1_LTR.Modify();
            end;

            Recref_LTR.Close();
            Recref1_LTR.Close();
            Recref2_LTR.Close();

            if DistribLineRestQty_LT.IsEmpty() then
                Error('%1 not found.', DistribLineActualQty_LT.TableCaption());
            if DistribLineActualQty_LT.IsEmpty() then
                Error('%1 not found.', DistribLineActualQty_LT.TableCaption());
        end;
    end;

    /// <summary>
    /// ControlDistribQty.
    /// </summary>
    /// <param name="FieldNo_P">Integer.</param>
    /// <param name="Value_P">Decimal.</param>
    procedure ControlDistribQty(FieldNo_P: Integer; Value_P: Decimal)
    var
        DistribHeader_LT: Record "BET FN Distribution Hdr Sale";
        DistributionLineLocTotalQty_LT: Record "BET FN Distribution Line Sale";
        RecRef1_LTR: RecordRef;
        FieldRef1_L: FieldRef;
        Tmp_L: Code[10];
        Tmp2_L: Decimal;
        MoreReleasedQtyThanInventoryErr: Label 'You cannot enter more released quantity than inventory.';
    begin
        DistribHeader_LT.Get("Distribution No.");
        if not DistribHeader_LT."Contract Quantity" then
            exit;


        if "Line Type" = "Line Type"::Distribute then begin
            Clear(RecRef1_LTR);
            RecRef1_LTR.Open(Database::"BET FN Distribution Line Sale");

            DistributionLineLocTotalQty_LT.SetCurrentKey("Attached to");
            DistributionLineLocTotalQty_LT.SetRange("Distribution No.", "Distribution No.");
            DistributionLineLocTotalQty_LT.SetRange("Line Type", DistributionLineLocTotalQty_LT."Line Type"::Inventory);
            DistributionLineLocTotalQty_LT.SetRange("Attached to", "Attached to");
            RecRef1_LTR.GetTable(DistributionLineLocTotalQty_LT);
            if RecRef1_LTR.Find('-') then begin
                FieldRef1_L := RecRef1_LTR.Field(FieldNo_P);
                Tmp_L := FieldRef1_L.Value();
                if not Evaluate(Tmp2_L, Tmp_L) then
                    Tmp2_L := 0;

                if Value_P > Tmp2_L then
                    Error(MoreReleasedQtyThanInventoryErr);

            end;
            RecRef1_LTR.Close();
        end;
    end;

    /// <summary>
    /// LotsDistribution.
    /// </summary>
    /// <param name="DistributionLine_PT">Record "BET FN Distribution Line Sale".</param>
    procedure LotsDistribution(DistributionLine_PT: Record "BET FN Distribution Line Sale")
    var
        DistribLine1_LT: Record "BET FN Distribution Line Sale";
        DistribLine_LT: Record "BET FN Distribution Line Sale";
        LotlineQuantity_LT: Record "BET FN Lot Line";
        LotLineSizeRun_LT: Record "BET FN Lot Line";
        RecRef1_LTR: RecordRef;
        RecRef2_LTR: RecordRef;
        RecRef_LTR: RecordRef;
        FieldRef1_L: FieldRef;
        FieldRef2_L: FieldRef;
        FieldRef_L: FieldRef;
        Tmp_L: Code[10];
        Tmp1_L: Decimal;
        i_L: Integer;
        j_L: Integer;
        LotCodeEmptyErr: Label 'Lotcode is empty.';
        NoLotLinesForItemErr: Label 'No Lotlines for this Item with Lotcode %1.', Comment = '%1';
        NoSizeRunAssignedToLotErr: Label 'No Size Run assigned to the Lot.';
        SizeFromDistribLine_L: array[30] of Text[30];
        SizeFromLotLine_L: array[30] of Text[30];
    begin
        DistribLine_LT := DistributionLine_PT;
        DistribLine1_LT := DistributionLine_PT;

        DistribLine_LT.Reset();
        DistribLine_LT.SetRange("Distribution No.", DistributionLine_PT."Distribution No.");
        DistribLine_LT.SetRange("Line Type", DistributionLine_PT."Line Type"::"Size Run");
        DistribLine_LT.SetRange("Item No.", DistributionLine_PT."Item No.");
        DistribLine_LT.SetRange("Size Run", DistributionLine_PT."Size Run");
        if DistribLine_LT.Find('-') then;

        if DistributionLine_PT.Lot = '' then
            Error(LotCodeEmptyErr);

        LotlineQuantity_LT.SetRange("Item No.", DistributionLine_PT."Item No.");
        LotlineQuantity_LT.SetRange("Lot Code", DistributionLine_PT.Lot);
        LotlineQuantity_LT.SetRange("Line Type", LotlineQuantity_LT."Line Type"::Colour);
        LotlineQuantity_LT.SetRange(Colour, DistributionLine_PT.Colour);
        LotlineQuantity_LT.SetRange("Size Run", DistributionLine_PT."Size Run");
        if LotlineQuantity_LT.Count() = 0 then
            Error(NoLotLinesForItemErr);
        if LotlineQuantity_LT.Count() > 1 then
            Error(NoLotLinesForItemErr);
        LotlineQuantity_LT.Find('-');


        LotLineSizeRun_LT.SetRange("Item No.", DistributionLine_PT."Item No.");
        LotLineSizeRun_LT.SetRange("Lot Code", DistributionLine_PT.Lot);
        LotLineSizeRun_LT.SetRange("Line Type", LotLineSizeRun_LT."Line Type"::Size);
        LotLineSizeRun_LT.SetRange("Size Run", DistributionLine_PT."Size Run");
        if not LotLineSizeRun_LT.Find('-') then
            Error(NoSizeRunAssignedToLotErr);

        i_L := 0;
        Clear(SizeFromLotLine_L);
        Clear(RecRef_LTR);
        Clear(FieldRef_L);
        RecRef_LTR.Open(Database::"BET FN Distribution Line Sale");   // Lotzeile Größe
        LotLineSizeRun_LT.SetRecFilter();
        RecRef_LTR.GetTable(LotLineSizeRun_LT);
        if RecRef_LTR.Find('-') then
            for i_L := 1 to 30 do begin
                FieldRef_L := RecRef_LTR.Field(i_L + 29);
                SizeFromLotLine_L[i_L] := FieldRef_L.Value();
            end;
        RecRef_LTR.Close();

        i_L := 0;
        Clear(SizeFromDistribLine_L);
        Clear(RecRef_LTR);
        Clear(FieldRef_L);
        RecRef_LTR.Open(Database::"BET FN Distribution Line Sale");  // Distribution Line Sale
        DistribLine_LT.SetRecFilter();
        RecRef_LTR.GetTable(DistribLine_LT);
        if RecRef_LTR.Find('-') then
            for i_L := 1 to 30 do begin
                FieldRef_L := RecRef_LTR.Field(i_L + 199);
                SizeFromDistribLine_L[i_L] := FieldRef_L.Value();
            end;
        RecRef_LTR.Close();

        i_L := 0;
        Clear(RecRef1_LTR);
        Clear(FieldRef1_L);
        Clear(RecRef2_LTR);
        Clear(FieldRef2_L);
        DistribLine1_LT.SetRecFilter();
        LotlineQuantity_LT.SetRecFilter();
        RecRef1_LTR.Open(Database::"BET FN Distribution Line Sale");
        RecRef2_LTR.Open(Database::"BET FN Distribution Line Sale");
        RecRef1_LTR.GetTable(LotlineQuantity_LT);
        RecRef2_LTR.GetTable(DistribLine1_LT);

        if RecRef1_LTR.Find('-') and RecRef2_LTR.Find('-') then
            for i_L := 1 to 30 do begin
                FieldRef1_L := RecRef1_LTR.Field(i_L + 29);
                Tmp_L := FieldRef1_L.Value();
                if not Evaluate(Tmp1_L, Tmp_L) then
                    Tmp1_L := 0;
                Tmp1_L := Tmp1_L * DistributionLine_PT."Lot Quantity";

                for j_L := 1 to 30 do
                    if SizeFromLotLine_L[i_L] = SizeFromDistribLine_L[j_L] then begin
                        FieldRef2_L := RecRef2_LTR.Field(j_L + 199);
                        if Tmp1_L <> 0 then
                            FieldRef2_L.Validate(Format(Tmp1_L))
                        else
                            FieldRef2_L.Validate('');
                        j_L := 30;
                    end;
            end;

        FieldRef2_L := RecRef2_LTR.Field(26);
        FieldRef2_L.Value(DistributionLine_PT.Lot);
        FieldRef2_L := RecRef2_LTR.Field(27);
        FieldRef2_L.Value(DistributionLine_PT."Lot Quantity");
        RecRef2_LTR.Modify();
        RecRef1_LTR.Close();
        RecRef2_LTR.Close();

        DistributionLine_PT.Get(DistributionLine_PT."Distribution No.", DistributionLine_PT."Line No.");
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
    /// <summary>
    /// FormatValue2.
    /// </summary>
    /// <param name="Value_P">VAR Code[30].</param>
    /// <param name="IsQuantity_P">Boolean.</param>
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

    [IntegrationEvent(false, false)]
    [Obsolete('OnAfterCalcRestQtyDistributionLineAddFilters will be removed in a future version. Use OnAfterCalcRestQtyDistributionLineAddFilters2 instead.', '26.3')]
    local procedure OnAfterCalcRestQtyDistributionLineAddFilters(DistribHeader_PT: Record "BET FN Distribution Hdr Sale"; var DistribLineActualQty_PT: Record "BET FN Distribution Line Sale"; var DistribLineBranch_PT: Record "BET FN Distribution Line Sale"; var DistribLineRestQty_PT: Record "BET FN Distribution Line Sale"; ChangedFieldNo_P: Integer; Value_P: Code[10]; var RecAmount_P: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCalcRestQtyDistributionLineAddFilters2(var DistributionLineSale: Record "BET FN Distribution Line Sale"; DistribHeader: Record "BET FN Distribution Hdr Sale"; var DistribLineActualQty: Record "BET FN Distribution Line Sale"; var DistribLineBranch: Record "BET FN Distribution Line Sale"; var DistribLineRestQty: Record "BET FN Distribution Line Sale"; ChangedFieldNo: Integer; Value_P: Code[10]; var RecAmount_P: Decimal)
    begin
    end;
}

