/// <summary>
/// [distribution]
/// Modules: 
/// </summary>
table 5079291 "BET FN Distribution Hdr Sale"
{

    Caption = 'Distribution Header Sale';
    DataCaptionFields = "Allocation Type", "No.", "Item No.", "Item Description";
    DrillDownPageId = "BET FN Distribution Order List";
    LookupPageId = "BET FN Distribution Order List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Colours Assigned" = rid,
                      tabledata "BET FN Distribution Hdr Sale" = rm,
                      tabledata "BET FN Distribution Line Sale" = rimd,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Lot Header" = r,
                      tabledata "BET FN Size Runs Assigned" = rid,
                      tabledata "BET FN Sizes Assigned" = rid,
                      tabledata "Customer" = r,
                      tabledata "Item" = r,
                      tabledata "Sales Comment Line" = ri,
                      tabledata "Sales Header" = rim,
                      tabledata "Sales Line" = rmid;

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
        field(2; "No."; Code[20])
        {
            Caption = 'No.';
            Editable = false;
            ToolTip = 'Specifies the No.';
            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    FashionSetup_GT.Get();
                    NoSeries.TestManual(FashionSetup_GT.Distributions);
                    "No. Series" := '';
                end;
            end;
        }
        field(3; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(4; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            Editable = false;
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
            trigger OnValidate()
            var
                ColourAssi_LT: Record "BET FN Colours Assigned";
                SizeRunAssi_LT: Record "BET FN Size Runs Assigned";
            begin
                if ("Item No." <> '') and
                  ("Allocation Type" in ["Allocation Type"::Inventory, "Allocation Type"::Receivable])
                then begin
                    Item_GT.Get("Item No.");
                    SizeRunAssi_LT.Reset();
                    SizeRunAssi_LT.SetRange("Item No.", "Item No.");
                    if SizeRunAssi_LT.Find('-') and (SizeRunAssi_LT.Next() = 0) then
                        Validate("Size Run", SizeRunAssi_LT."Size Run");
                    ColourAssi_LT.Reset();
                    ColourAssi_LT.SetRange("Item No.", "Item No.");
                    if ColourAssi_LT.Find('-') and (ColourAssi_LT.Next() = 0) then
                        Validate(Colour, ColourAssi_LT."Colour Code");
                end;
            end;
        }
        field(5; "Distribute %"; Decimal)
        {
            Caption = 'Distribute %';
            InitValue = 100;

            trigger OnValidate()
            begin
                if "Distribute %" <> xRec."Distribute %" then
                    case "Allocation Type" of
                        "Allocation Type"::Inventory:
                            DistributionLine_GT.CreateInventoryLine(Rec);
                    end;
            end;
        }
        field(6; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            Editable = false;
            TableRelation = "BET FN Size Runs Assigned" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(7; Colour; Code[35])
        {
            Caption = 'Colour Code';
            Editable = false;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(8; "Distribute from Location Code"; Code[10])
        {
            Caption = 'Distribute from Location Code';
            Editable = false;
            TableRelation = Location;
            ToolTip = 'Specifies the location code from which will be distributed.';
        }
        field(9; "Inventory Filter"; Text[250])
        {
            Caption = 'Inventory Filter';
            ToolTip = 'Specifies the Inventory Filter.';
        }
        field(10; "Shipment Date"; Date)
        {
            Caption = 'Shipment Date';
            ToolTip = 'Specifies the Shipment Date.';
            trigger OnValidate()
            begin
                CheckIfOrdersCreated(Rec);

                UpdateDistributionLines(CopyStr(FieldCaption("Shipment Date"), 1, 100), false);
            end;
        }
        field(21; "Qty. of Proposal Lines"; Integer)
        {
            Caption = 'Qty. Of Proposal Lines';
            InitValue = 2;
        }
        field(23; "Distribution Option"; Option)
        {
            Caption = 'Distribution Option';
            InitValue = Ranking;
            OptionCaption = 'Proposal,Packing Unit,Ranking';
            OptionMembers = Proposal,"Packing Unit",Ranking;

            trigger OnValidate()
            begin
                case "Distribution Option" of
                    "Distribution Option"::Proposal:
                        "Qty. of Proposal Lines" := 2;
                    "Distribution Option"::"Packing Unit":
                        "Qty. of Proposal Lines" := 0;
                    "Distribution Option"::Ranking:
                        "Qty. of Proposal Lines" := 0;
                end;

                if "Distribution Option" <> xRec."Distribution Option" then
                    case "Allocation Type" of
                        "Allocation Type"::Inventory:
                            DistributionLine_GT.CreateInventoryLine(Rec);
                    end;
            end;
        }
        field(25; "Item Description"; Text[100])
        {

            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Item Description.';
        }
        field(26; "Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(66; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(100; "Document Type"; Enum "Sales Document Type")
        {
            Caption = 'Document Type';
            Editable = false;
            ToolTip = 'Specifies the Document Type.';
        }
        field(101; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            Editable = false;
            TableRelation = "Sales Header"."No." where("Document Type" = field("Document Type"));
            ToolTip = 'Specifies the Document No.';
            trigger OnValidate()
            var
                SalesHeader_LT: Record "Sales Header";
                SalesDocumentDoesNotExistErr: Label 'Sales Document %1 %2 does not exist.', Comment = '%1, %2';
            begin
                if ("Document No." <> '') and (not SalesHeader_LT.Get("Document Type", "Document No.")) then
                    Error(SalesDocumentDoesNotExistErr, Format("Document Type"), "Document No.");
            end;
        }
        field(102; "Sell-to Customer No."; Code[20])
        {
            Caption = 'Sell-to Customer No.';
            Editable = false;
            TableRelation = Customer;
            ToolTip = 'Specifies the Sell-to Customer No.';
            trigger OnValidate()
            var
                SalesHeader_LT: Record "Sales Header";
            begin
                if "Sell-to Customer No." <> '' then begin
                    SalesHeader_LT.Get("Document Type", "Document No.");
                    SalesHeader_LT.TestField("Sell-to Customer No.", "Sell-to Customer No.");
                end;
            end;
        }
        field(103; "Item Allocation Type"; Option)
        {
            Caption = 'Item Allocation Type';
            OptionCaption = 'Size,Lot';
            OptionMembers = Size,Lot,Branch;
            ToolTip = 'Specifies the Item Allocation Type.';
            trigger OnValidate()
            var
                LotHead_LT: Record "BET FN Lot Header";
                ItemDoesNotHaveLotsErr: Label 'Item %1 does not have lots.', Comment = '%1';
            begin
                if "Item Allocation Type" = "Item Allocation Type"::Lot then begin
                    LotHead_LT.Reset();
                    LotHead_LT.SetRange("Item No.", "Item No.");
                    if LotHead_LT.IsEmpty() then
                        Error(ItemDoesNotHaveLotsErr, "Item No.");
                end;

                if "Item Allocation Type" <> xRec."Item Allocation Type" then begin
                    CheckIfOrdersCreated(Rec);
                    DelLinesOtherItemAllocType(Rec);
                end;
            end;
        }
        field(104; "Contract Quantity"; Boolean)
        {
            Caption = 'Contract Quantity';
            InitValue = true;
            ToolTip = 'Specifies the Contract Quantity.';
        }
        field(106; "Item No. 2"; Code[20])
        {

            CalcFormula = lookup(Item."No. 2" where("No." = field("Item No.")));
            Caption = 'Item No. 2';
            Editable = false;
            FieldClass = FlowField;
        }
        field(107; "Orders created"; Boolean)
        {

            CalcFormula = exist("BET FN Distribution Line Sale" where("Allocation Type" = field("Allocation Type"),
                                                                "Distribution No." = field("No."),
                                                                "Order Created" = filter(true)));
            Caption = 'Orders created';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Orders created.';
        }
        field(108; "Sell-to Customer Name"; Text[100])
        {

            CalcFormula = lookup(Customer.Name where("No." = field("Sell-to Customer No.")));
            Caption = 'Sell-to Customer Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Sell-to Customer Name.';
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Allocation Type", "Document Type", "Document No.", "Item No.", Colour, "Size Run")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        DistributionLineSale_LT: Record "BET FN Distribution Line Sale";
        SalesHead_LT: Record "Sales Header";
        ExistOrders_L: Boolean;
        ModifyNotAllowedErr: Label 'Modify not allowed, orders are created.';
    begin
        ExistOrders_L := false;
        SalesHead_LT.Reset();
        SalesHead_LT.SetRange("Document Type", SalesHead_LT."Document Type"::Order);
        DistributionLineSale_LT.Reset();
        DistributionLineSale_LT.SetRange("Distribution No.", "No.");
        DistributionLineSale_LT.SetRange("Order Created", true);
        if DistributionLineSale_LT.FindSet() then
            repeat
                SalesHead_LT.SetRange(SalesHead_LT."No.", DistributionLineSale_LT."Order No.");
                if not SalesHead_LT.IsEmpty() then
                    ExistOrders_L := true;
            until ExistOrders_L or (DistributionLineSale_LT.Next() = 0);
        if ExistOrders_L then
            Error(ModifyNotAllowedErr);

        DistributionLine_GT.SetRange("Distribution No.", "No.");
        DistributionLine_GT.DeleteAll();
    end;

    trigger OnInsert()
    var
        SalesHeader_LT: Record "Sales Header";
    begin
        FashionSetup_GT.Get();
        if "No." = '' then begin
            FashionSetup_GT.TestField(FashionSetup_GT."Sales Distribution");
            if NoSeries.AreRelated(FashionSetup_GT."Sales Distribution", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := FashionSetup_GT."Sales Distribution";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;

        "Distribution Option" := FashionSetup_GT."Default Distribution Option";

        if SalesHeader_LT.Get("Document Type", "Document No.") and (SalesHeader_LT."Location Code" <> '') then
            "Distribute from Location Code" := SalesHeader_LT."Location Code"
        else
            if "Allocation Type" in ["Allocation Type"::Inventory, "Allocation Type"::Receivable] then
                "Distribute from Location Code" := FashionSetup_GT."Central Warehouse Retail";

        if ("Sell-to Customer No." = '') and SalesHeader_LT.Get("Document Type", "Document No.") then
            "Sell-to Customer No." := SalesHeader_LT."Sell-to Customer No.";
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        TempColour_GT: Record "BET FN Colours Assigned" temporary;
        DistribHeader_GT: Record "BET FN Distribution Hdr Sale";
        DistributionHeader_GT: Record "BET FN Distribution Hdr Sale";
        DistributionLine_GT: Record "BET FN Distribution Line Sale";
        FashionSetup_GT: Record "BET FN Fashion Setup";
        TempSizeRun_GT: Record "BET FN Size Runs Assigned" temporary;
        TempSize_GT: Record "BET FN Sizes Assigned" temporary;
        Item_GT: Record Item;
        TempItem_GT: Record Item temporary;
        NoSeries: Codeunit "No. Series";
        LotCode_G: array[30] of Code[10];
        SizeCode_G: array[30] of Code[10];
        InventoryQty_G: array[3, 30] of Decimal;
        AssignedTo_G: Integer;
        NextLineNo_G: Integer;

    /// <summary>
    /// AssistEdit.
    /// </summary>
    /// <param name="OldDistributionHeader_PT">Record "BET FN Distribution Hdr Sale".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure AssistEdit(OldDistributionHeader_PT: Record "BET FN Distribution Hdr Sale"): Boolean
    begin
        DistributionHeader_GT := Rec;
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField(Distributions);
        if NoSeries.LookupRelatedNoSeries(FashionSetup_GT.Distributions, OldDistributionHeader_PT."No. Series",
           DistributionHeader_GT."No. Series")
        then begin
            FashionSetup_GT.Get();
            FashionSetup_GT.TestField(Distributions);
            Rec := DistributionHeader_GT;
            Rec."No." := NoSeries.GetNextNo(DistributionHeader_GT."No. Series");
            exit(true);
        end;

    end;

    /// <summary>
    /// DistributionLinesExist.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
    procedure DistributionLinesExist(): Boolean
    var
        DistributionLine_LT: Record "BET FN Distribution Line Sale";
    begin
        DistributionLine_LT.Reset();
        DistributionLine_LT.SetRange("Allocation Type", "Allocation Type");
        DistributionLine_LT.SetRange("Distribution No.", "No.");
        exit(not DistributionLine_LT.IsEmpty());
    end;

    /// <summary>
    /// UpdateDistributionLines.
    /// </summary>
    /// <param name="ChangedFieldName_P">Text[100].</param>
    /// <param name="AskQuestion_P">Boolean.</param>
    procedure UpdateDistributionLines(ChangedFieldName_P: Text[100]; AskQuestion_P: Boolean)
    var
        DistributionLine_LT: Record "BET FN Distribution Line Sale";
        ConfirmManagement: Codeunit "Confirm Management";
        UpdateLinesQst: Label 'Do you want to update the lines?';
        YouHaveModifiedMsg: Label 'You have modified %1.\\', Comment = '%1';
        Question_L: Text[250];
    begin
        if DistributionLinesExist() and AskQuestion_P then begin
            Question_L := StrSubstNo(YouHaveModifiedMsg + UpdateLinesQst, ChangedFieldName_P);

            if not ConfirmManagement.GetResponse(Question_L, true) then
                exit;
        end;

        if DistributionLinesExist() then begin
            Rec.Modify();

            DistributionLine_LT.Reset();
            DistributionLine_LT.SetCurrentKey("Distribution No.", "Allocation Type");
            DistributionLine_LT.SetRange("Allocation Type", "Allocation Type");
            DistributionLine_LT.SetRange("Distribution No.", "No.");

            if DistributionLine_LT.FindSet(true) then
                repeat
                    case ChangedFieldName_P of
                        FieldCaption("Shipment Date"):
                            if DistributionLine_LT."Item No." <> '' then
                                DistributionLine_LT.Validate("Shipment Date", "Shipment Date");
                    end;

                    DistributionLine_LT.Modify(false);
                until DistributionLine_LT.Next() = 0;
        end;
    end;

    /// <summary>
    /// CreateDistributionTypeSize.
    /// </summary>
    /// <param name="DistribHead_PT">Record "BET FN Distribution Hdr Sale".</param>
    procedure CreateDistributionTypeSize(DistribHead_PT: Record "BET FN Distribution Hdr Sale")
    var
        DistributionLine_LT: Record "BET FN Distribution Line Sale";
    begin
        AssignedTo_G := 0;
        DistribHeader_GT := DistribHead_PT;  // keine Änderung an Variable "DistribHeader_GT" vornehmen, nur zum Vergleich
        DeleteLine(DistribHead_PT);
        GetItem(DistribHead_PT);
        if TempItem_GT.Find('-') then
            repeat
                // Create Item Line
                PreFillDistribLine(DistributionLine_LT, DistributionLine_LT."Line Type"::Item);
                DistributionLine_LT.Description := '';
                DistributionLine_LT."Size Run" := '';
                DistributionLine_LT.Colour := '';
                DistributionLine_LT.Modify();

                if TempSizeRun_GT.Find('-') then
                    repeat
                        AssignedTo_G += 1;
                        FillSizeRun(TempSizeRun_GT);

                        // Größengangzeile errichten
                        PreFillDistribLine(DistributionLine_LT, DistributionLine_LT."Line Type"::"Size Run");
                        DistributionLine_LT.Colour := '';
                        DistributionLine_LT.Modify();
                        FillSizeRunLine(DistributionLine_LT);

                        // Ausgangsblock errichten (Bestand, Verteilen, Zurückhalten, Restmenge)
                        FillOutboundLine(DistribHead_PT);

                        // FillialenZeilen errichten
                        FillBranchLine(DistribHead_PT);
                    until TempSizeRun_GT.Next() = 0;
            until TempItem_GT.Next() = 0;
    end;

    /// <summary>
    /// GetItem.
    /// </summary>
    /// <param name="DistribHead_PT">Record "BET FN Distribution Hdr Sale".</param>
    procedure GetItem(DistribHead_PT: Record "BET FN Distribution Hdr Sale")
    var
        Colours_LT: Record "BET FN Colours Assigned";
        SizeRun_LT: Record "BET FN Size Runs Assigned";
        Item_LT: Record Item;
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        IsHandled: Boolean;
    begin
        Clear(TempItem_GT);
        TempItem_GT.DeleteAll();
        if Item_LT.Get(DistribHead_PT."Item No.") then begin
            TempItem_GT := Item_LT;
            TempItem_GT.Insert();
        end;

        IsHandled := false;
        OnGetItemBeforeInsertTempColour(DistribHead_PT, TempColour_GT, IsHandled);
        if not IsHandled then begin
            Clear(TempColour_GT);
            TempColour_GT.DeleteAll();
            if Colours_LT.Get(DistribHead_PT."Item No.", DistribHead_PT.Colour) then begin
                TempColour_GT := Colours_LT;
                TempColour_GT.Insert();
            end;
        end;

        case DistribHead_PT."Allocation Type" of
            DistribHead_PT."Allocation Type"::Inventory:
                begin
                    Clear(TempSizeRun_GT);
                    TempSizeRun_GT.DeleteAll();
                    if SizeRun_LT.Get(DistribHead_PT."Size Run", DistribHead_PT."Item No.") then begin
                        TempSizeRun_GT := SizeRun_LT;
                        TempSizeRun_GT.Insert();
                    end;
                end;
            DistribHead_PT."Allocation Type"::Receivable:
                if SalesHeader_LT.Get(DistribHead_PT."Document Type", DistribHead_PT."Document No.") then begin
                    Clear(TempSizeRun_GT);
                    TempSizeRun_GT.DeleteAll();

                    SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
                    SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
                    SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                    SalesLine_LT.SetRange("No.", DistribHead_PT."Item No.");
                    if SalesLine_LT.Find('-') then
                        repeat
                            if SizeRun_LT.Get(SalesLine_LT."BET FN Size Run", SalesLine_LT."No.") then begin
                                TempSizeRun_GT := SizeRun_LT;
                                if TempSizeRun_GT.Insert() then;
                            end;
                        until SalesLine_LT.Next() = 0;
                end;
        end;
    end;

    /// <summary>
    /// FillSizeRunLine.
    /// </summary>
    /// <param name="DistribLine_PT">VAR Record "BET FN Distribution Line Sale".</param>
    procedure FillSizeRunLine(var DistribLine_PT: Record "BET FN Distribution Line Sale")
    var
        RecRef_LTR: RecordRef;
        FieldRef_L: FieldRef;
        i_L: Integer;
        k_L: Integer;
    begin
        DistribLine_PT.SetRecFilter();
        Clear(RecRef_LTR);
        RecRef_LTR.Open(Database::"BET FN Distribution Line Sale");
        RecRef_LTR.GetTable(DistribLine_PT);
        RecRef_LTR.Find('-');
        k_L := 0;
        for i_L := DistribLine_PT.FieldNo(DistribLine_PT."Field 1") to
                   DistribLine_PT.FieldNo(DistribLine_PT."Field 30")
        do begin
            k_L := k_L + 1;
            FieldRef_L := RecRef_LTR.Field(i_L);
            FieldRef_L.Value(Format(SizeCode_G[k_L]));
        end;

        RecRef_LTR.Modify();
        RecRef_LTR.Close();
        DistribLine_PT.Reset();
    end;

    /// <summary>
    /// FillLotLine.
    /// </summary>
    /// <param name="DistribLine_PT">VAR Record "BET FN Distribution Line Sale".</param>
    procedure FillLotLine(var DistribLine_PT: Record "BET FN Distribution Line Sale")
    var
        RecRef_LTR: RecordRef;
        FieldRef_L: FieldRef;
        i_L: Integer;
        k_L: Integer;
    begin
        DistribLine_PT.SetRecFilter();
        Clear(RecRef_LTR);
        RecRef_LTR.Open(Database::"BET FN Distribution Line Sale");
        RecRef_LTR.GetTable(DistribLine_PT);
        RecRef_LTR.Find('-');
        k_L := 0;
        for i_L := DistribLine_PT.FieldNo(DistribLine_PT."Field 1") to
                   DistribLine_PT.FieldNo(DistribLine_PT."Field 30")
        do begin
            k_L := k_L + 1;
            FieldRef_L := RecRef_LTR.Field(i_L);
            FieldRef_L.Value(Format(LotCode_G[k_L]));
        end;

        RecRef_LTR.Modify();
        RecRef_LTR.Close();
        DistribLine_PT.Reset();
    end;

    /// <summary>
    /// FillOutboundLine.
    /// </summary>
    /// <param name="DistribHead_PT">Record "BET FN Distribution Hdr Sale".</param>
    procedure FillOutboundLine(DistribHead_PT: Record "BET FN Distribution Hdr Sale")
    var
        DistributionLine_LT: Record "BET FN Distribution Line Sale";
        IsHandled: Boolean;
        BlockOrderQtyTxt: Label 'Block Order Qty.', MaxLength = 150;
        CalledLotQtyTxt: Label 'Called Lot Qty.', MaxLength = 150;
        CalledQtyTxt: Label 'Called Qty.', MaxLength = 150;
        OrderQtyLotsTxt: Label 'Order Qty. /Lots', MaxLength = 150;
    begin
#pragma warning disable AL0432
        OnBeforeFillOutboundLine(DistribHead_PT, IsHandled);
#pragma warning restore AL0432
        OnBeforeFillOutboundLine2(DistribHead_PT, TempColour_GT, IsHandled);
        if IsHandled then
            exit;

        // für die Zeilenart: Bestand, Verteilen, Zurückhalten, Restmenge

        // Bestand Zeile errichten
        PreFillDistribLine(DistributionLine_LT, DistributionLine_LT."Line Type"::Inventory);
        if DistribHead_PT."Item Allocation Type" <> DistribHead_PT."Item Allocation Type"::Lot then
            DistributionLine_LT.Description := BlockOrderQtyTxt
        else
            DistributionLine_LT.Description := OrderQtyLotsTxt;

        DistributionLine_LT.Modify();
        FillInventoryLine(DistributionLine_LT);

        // Verteilen Zeile errichten
        PreFillDistribLine(DistributionLine_LT, DistributionLine_LT."Line Type"::Distribute);
        if DistribHead_PT."Item Allocation Type" <> DistribHead_PT."Item Allocation Type"::Lot then
            DistributionLine_LT.Description := CalledQtyTxt
        else
            DistributionLine_LT.Description := CalledLotQtyTxt;
        DistributionLine_LT.Modify();
        FillDistribQtyLine(DistributionLine_LT);

        // Restmenge Zeile errichten
        PreFillDistribLine(DistributionLine_LT, DistributionLine_LT."Line Type"::Rest);
        FillDistribQtyLine(DistributionLine_LT);

        // Leere Zeile errichten
        PreFillDistribLine(DistributionLine_LT, DistributionLine_LT."Line Type"::" ");
    end;

    /// <summary>
    /// FillInventoryLine.
    /// </summary>
    /// <param name="DistribLine_PT">VAR Record "BET FN Distribution Line Sale".</param>
    procedure FillInventoryLine(var DistribLine_PT: Record "BET FN Distribution Line Sale")
    var
        Item_LT: Record Item;
        SalesLine_LT: Record "Sales Line";
        RecRef_LTR: RecordRef;
        FieldRef_L: FieldRef;
        i_L: Integer;
        k_L: Integer;
    begin
        case DistribHeader_GT."Allocation Type" of
            DistribHeader_GT."Allocation Type"::Inventory:
                if (DistribHeader_GT."Item Allocation Type" = DistribHeader_GT."Item Allocation Type"::Size) or
                   (DistribHeader_GT."Item Allocation Type" = DistribHeader_GT."Item Allocation Type"::Branch) then begin
                    Clear(RecRef_LTR);
                    RecRef_LTR.Open(Database::"BET FN Distribution Line Sale");
                    RecRef_LTR.GetTable(DistribLine_PT);
                    RecRef_LTR.Find('-');
                    Item_LT.Reset();
                    if Item_LT.Get(DistribHeader_GT."Item No.") then begin
                        Item_LT.SetRange("Location Filter", DistribHeader_GT."Distribute from Location Code");
                        Item_LT.SetRange("BET FN Size Run Filter", DistribHeader_GT."Size Run");
                        Item_LT.SetRange("BET FN Colour Filter", DistribHeader_GT.Colour);
                        OnFillInventoryLineAfterItemSetFilters(DistribHeader_GT, DistribLine_PT, Item_LT);
                        for i_L := DistribLine_PT.FieldNo(DistribLine_PT."Field 1") to
                                   DistribLine_PT.FieldNo(DistribLine_PT."Field 30") do begin
                            FieldRef_L := RecRef_LTR.Field(i_L);
                            Item_LT.SetRange("BET FN Sizes Filter", SizeCode_G[i_L]);
                            Item_LT.CalcFields(Inventory);
                            if Item_LT.Inventory <> 0 then
                                FieldRef_L.Value(Format(Item_LT.Inventory));
                            InventoryQty_G[1, i_L] := Item_LT.Inventory;
                        end;
                    end;
                    RecRef_LTR.Modify();
                    RecRef_LTR.Close();
                    DistribLine_PT.Reset();
                end else begin
                    // MengenBestand Lot ermitteln
                    Clear(RecRef_LTR);
                    RecRef_LTR.Open(Database::"BET FN Distribution Line Sale");
                    RecRef_LTR.GetTable(DistribLine_PT);
                    RecRef_LTR.Find('-');
                    Item_LT.Reset();
                    if Item_LT.Get(DistribHeader_GT."Item No.") then begin
                        Item_LT.SetRange("Location Filter", DistribHeader_GT."Distribute from Location Code");
                        Item_LT.SetRange("BET FN Size Run Filter", DistribHeader_GT."Size Run");
                        Item_LT.SetRange("BET FN Colour Filter", DistribHeader_GT.Colour);

                        for i_L := DistribLine_PT.FieldNo(DistribLine_PT."Field 1") to
                                   DistribLine_PT.FieldNo(DistribLine_PT."Field 30") do begin
                            FieldRef_L := RecRef_LTR.Field(i_L);
                            Item_LT.SetRange("BET FN Sizes Filter", SizeCode_G[i_L]);
                            Item_LT.CalcFields(Inventory);
                            if Item_LT.Inventory <> 0 then
                                FieldRef_L.Value(Format(Item_LT.Inventory));
                            InventoryQty_G[1, i_L] := Item_LT.Inventory;
                        end;
                    end;
                    RecRef_LTR.Modify();
                    RecRef_LTR.Close();
                    DistribLine_PT.Reset();
                end;
            DistribHeader_GT."Allocation Type"::Receivable:
                if (DistribHeader_GT."Item Allocation Type" = DistribHeader_GT."Item Allocation Type"::Size) or
                (DistribHeader_GT."Item Allocation Type" = DistribHeader_GT."Item Allocation Type"::Branch)
                then begin
                    Clear(SalesLine_LT);
                    Clear(InventoryQty_G);
                    DistribLine_PT.SetRecFilter();
                    Clear(RecRef_LTR);
                    RecRef_LTR.Open(Database::"BET FN Distribution Line Sale");
                    RecRef_LTR.GetTable(DistribLine_PT);
                    RecRef_LTR.Find('-');

                    SalesLine_LT.SetCurrentKey("Document Type", "Document No.", Type, "No.", "BET FN Size Run", "BET FN Size", "BET FN Colour", "BET FN Lot Code",
                                               "Location Code", "Shipment Date");
                    SalesLine_LT.SetRange("Document Type", DistribHeader_GT."Document Type");
                    SalesLine_LT.SetRange("Document No.", DistribHeader_GT."Document No.");
                    SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                    SalesLine_LT.SetRange("No.", TempItem_GT."No.");
                    SalesLine_LT.SetRange("BET FN Size Run", TempSizeRun_GT."Size Run");
                    SalesLine_LT.SetRange("BET FN Colour", TempColour_GT."Colour Code");
                    k_L := 0;
                    for i_L := DistribLine_PT.FieldNo(DistribLine_PT."Field 1") to
                               DistribLine_PT.FieldNo(DistribLine_PT."Field 30")
                    do begin
                        k_L := k_L + 1;
                        SalesLine_LT.SetRange("BET FN Size", SizeCode_G[k_L]);
                        if SalesLine_LT.Find('-') then begin
                            repeat
                                InventoryQty_G[1, k_L] += SalesLine_LT.Quantity;
                            until SalesLine_LT.Next() = 0;

                            FieldRef_L := RecRef_LTR.Field(i_L);
                            if InventoryQty_G[1, k_L] <> 0 then
                                FieldRef_L.Value(Format(InventoryQty_G[1, k_L]));
                        end;
                    end;
                    RecRef_LTR.Modify();
                    RecRef_LTR.Close();
                    DistribLine_PT.Reset();
                end else begin
                    // Mengenbestand Lot ermitteln
                    Clear(SalesLine_LT);
                    Clear(InventoryQty_G);
                    DistribLine_PT.SetRecFilter();
                    Clear(RecRef_LTR);
                    RecRef_LTR.Open(Database::"BET FN Distribution Line Sale");
                    RecRef_LTR.GetTable(DistribLine_PT);
                    RecRef_LTR.Find('-');

                    SalesLine_LT.SetCurrentKey("Document Type", Type, "No.", "BET FN Size Run", "BET FN Colour", "Shipment Date", "Document No.");
                    SalesLine_LT.SetRange("Document Type", DistribHeader_GT."Document Type");
                    SalesLine_LT.SetRange("Document No.", DistribHeader_GT."Document No.");
                    SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                    SalesLine_LT.SetRange("No.", TempItem_GT."No.");
                    k_L := 0;
                    for i_L := DistribLine_PT.FieldNo(DistribLine_PT."Field 1") to
                               DistribLine_PT.FieldNo(DistribLine_PT."Field 30")
                    do begin
                        k_L := k_L + 1;
                        SalesLine_LT.SetRange("BET FN Lot Code", LotCode_G[k_L]);
                        if SalesLine_LT.FindFirst() then begin
                            InventoryQty_G[1, k_L] := SalesLine_LT."BET FN Lot Quantity";
                            FieldRef_L := RecRef_LTR.Field(i_L);
                            if InventoryQty_G[1, k_L] <> 0 then
                                FieldRef_L.Value(Format(InventoryQty_G[1, k_L]));
                        end;
                    end;
                    RecRef_LTR.Modify();
                    RecRef_LTR.Close();
                    DistribLine_PT.Reset();
                end;
        end;
    end;

    /// <summary>
    /// FillDistribQtyLine.
    /// </summary>
    /// <param name="DistribLine_PT">VAR Record "BET FN Distribution Line Sale".</param>
    procedure FillDistribQtyLine(var DistribLine_PT: Record "BET FN Distribution Line Sale")
    var
        RecRef_LTR: RecordRef;
        FieldRef_L: FieldRef;
        i_L: Integer;
        k_L: Integer;
    begin
        DistribLine_PT.SetRecFilter();
        Clear(RecRef_LTR);
        RecRef_LTR.Open(Database::"BET FN Distribution Line Sale");
        RecRef_LTR.GetTable(DistribLine_PT);
        RecRef_LTR.Find('-');
        k_L := 0;
        if DistribHeader_GT."Distribute %" = 0 then
            DistribHeader_GT."Distribute %" := 100;
        for i_L := DistribLine_PT.FieldNo(DistribLine_PT."Field 1") to
                   DistribLine_PT.FieldNo(DistribLine_PT."Field 30")
        do begin
            k_L := k_L + 1;
            InventoryQty_G[2, k_L] := Round(InventoryQty_G[1, k_L] * DistribHeader_GT."Distribute %" / 100, 1);
            if InventoryQty_G[2, k_L] <> 0 then begin
                FieldRef_L := RecRef_LTR.Field(i_L);
                FieldRef_L.Value(Format(InventoryQty_G[2, k_L]));
            end;
        end;
        RecRef_LTR.Modify();
        RecRef_LTR.Close();
        DistribLine_PT.Reset();
    end;

    /// <summary>
    /// FillRestQtyLine.
    /// </summary>
    /// <param name="DistribLine_PT">VAR Record "BET FN Distribution Line Sale".</param>
    procedure FillRestQtyLine(var DistribLine_PT: Record "BET FN Distribution Line Sale")
    var
        RecRef_LTR: RecordRef;
        FieldRef_L: FieldRef;
        i_L: Integer;
        k_L: Integer;
    begin
        DistribLine_PT.SetRecFilter();
        Clear(RecRef_LTR);
        RecRef_LTR.Open(Database::"BET FN Distribution Line Sale");
        RecRef_LTR.GetTable(DistribLine_PT);
        RecRef_LTR.Find('-');
        k_L := 0;
        for i_L := DistribLine_PT.FieldNo(DistribLine_PT."Field 1") to
                   DistribLine_PT.FieldNo(DistribLine_PT."Field 30")
        do begin
            k_L := k_L + 1;
            InventoryQty_G[3, k_L] := InventoryQty_G[1, k_L] - InventoryQty_G[2, k_L];
            if InventoryQty_G[3, k_L] <> 0 then begin
                FieldRef_L := RecRef_LTR.Field(i_L);
                FieldRef_L.Value(Format(InventoryQty_G[3, k_L]));
            end;
        end;
        RecRef_LTR.Modify();
        RecRef_LTR.Close();
        DistribLine_PT.Reset();
    end;

    /// <summary>
    /// FillBranchLine.
    /// </summary>
    /// <param name="DistribHead_PT">Record "BET FN Distribution Hdr Sale".</param>
    procedure FillBranchLine(DistribHead_PT: Record "BET FN Distribution Hdr Sale")
    var
        DistributionLine_LT: Record "BET FN Distribution Line Sale";
        CustBranch_LT: Record Customer;
        CustHeadquarter_LT: Record Customer;
        IsHandled: Boolean;
        BranchNoTxt: Label 'Branch No.:';
    begin
#pragma warning disable AL0432
        OnBeforeFillBranchLine(DistribHead_PT, IsHandled);
#pragma warning restore AL0432
        OnBeforeFillBranchLine2(DistribHead_PT, TempColour_GT, IsHandled);
        if IsHandled then
            exit;

        CustHeadquarter_LT.Get(DistribHead_PT."Sell-to Customer No.");
        if CustHeadquarter_LT."BET FN Head Establishment No" = '' then begin
            PreFillDistribLine(DistributionLine_LT, DistributionLine_LT."Line Type"::Branch);
            DistributionLine_LT."Branch No." := CustHeadquarter_LT."No.";
            DistributionLine_LT.Description := CustHeadquarter_LT.Name + ',  ' + CustHeadquarter_LT.City;
            if CustHeadquarter_LT."BET FN Branch No" <> '' then
                DistributionLine_LT."Description 2" := BranchNoTxt + ' ' + Format(CustHeadquarter_LT."BET FN Branch No") + ' ' + CustHeadquarter_LT."Name 2"
            else
                DistributionLine_LT."Description 2" := CustHeadquarter_LT."Name 2";
            DistributionLine_LT.Modify();
        end else begin
            CustHeadquarter_LT.TestField("No.", CustHeadquarter_LT."BET FN Head Establishment No");

            CustBranch_LT.Reset();
            CustBranch_LT.SetCurrentKey("BET FN Head Establishment No", "BET FN Branch No");
            CustBranch_LT.SetRange("BET FN Head Establishment No", CustHeadquarter_LT."No.");
            if CustBranch_LT.Find('-') then
                repeat
                    if CustBranch_LT."No." <> CustHeadquarter_LT."No." then begin
                        PreFillDistribLine(DistributionLine_LT, DistributionLine_LT."Line Type"::Branch);
                        DistributionLine_LT."Branch No." := CustBranch_LT."No.";
                        DistributionLine_LT.Description := CustBranch_LT.Name + ',  ' + CustBranch_LT.City;
                        DistributionLine_LT."Description 2" := BranchNoTxt + ' ' + Format(CustBranch_LT."BET FN Branch No") + ' ' + CustBranch_LT."Name 2";

                        DistributionLine_LT.Modify();
                    end;
                until CustBranch_LT.Next() = 0;
        end;

        // Leere Zeile einfügen
        PreFillDistribLine(DistributionLine_LT, DistributionLine_LT."Line Type"::" ");
    end;

    /// <summary>
    /// DeleteLine.
    /// </summary>
    /// <param name="DistribHead_PT">Record "BET FN Distribution Hdr Sale".</param>
    procedure DeleteLine(DistribHead_PT: Record "BET FN Distribution Hdr Sale")
    var
        DistributionLine_LT: Record "BET FN Distribution Line Sale";
    begin
        DistributionLine_LT.Reset();
        DistributionLine_LT.SetRange("Allocation Type", DistribHead_PT."Allocation Type");
        DistributionLine_LT.SetRange("Distribution No.", DistribHead_PT."No.");
        DistributionLine_LT.DeleteAll();
    end;

    /// <summary>
    /// FillSizeRun.
    /// </summary>
    /// <param name="SizeRun_PT">Record "BET FN Size Runs Assigned".</param>
    procedure FillSizeRun(SizeRun_PT: Record "BET FN Size Runs Assigned")
    var
        SizeAss_LT: Record "BET FN Sizes Assigned";
        i_L: Integer;
    begin
        Clear(SizeCode_G);
        i_L := 1;
        Clear(TempSize_GT);
        TempSize_GT.DeleteAll();
        SizeAss_LT.Reset();
        SizeAss_LT.SetCurrentKey("Size Run", Sequence, Size);
        SizeAss_LT.SetRange("Size Run", SizeRun_PT."Size Run");
        if SizeAss_LT.Find('-') then
            repeat
                TempSize_GT := SizeAss_LT;
                TempSize_GT.Insert();
                if i_L <= 30 then
                    SizeCode_G[i_L] := SizeAss_LT.Size;
                i_L += 1;
            until SizeAss_LT.Next() = 0;
    end;

    /// <summary>
    /// FillLot.
    /// </summary>
    /// <param name="Item_PT">Record Item.</param>
    procedure FillLot(Item_PT: Record Item)
    var
        LotHeader_LT: Record "BET FN Lot Header";
        i_L: Integer;
    begin
        Clear(LotHeader_LT);
        i_L := 1;
        LotHeader_LT.SetRange("Item No.", Item_PT."No.");
        if LotHeader_LT.Find('-') then
            repeat
                LotCode_G[i_L] := LotHeader_LT."Lot Code";
                i_L += 1;
            until (LotHeader_LT.Next() = 0) or (i_L >= 30);
    end;

    /// <summary>
    /// PreFillDistribLine.
    /// </summary>
    /// <param name="DistribLine_PT">VAR Record "BET FN Distribution Line Sale".</param>
    /// <param name="LineType_P">Option "Grösse",Bestand,Verteilen,Lot,"Zurückhalten",Restmenge,Filiale,Vorschlagsmengen," ",Artikel,"Größengang",Farbe.</param>
    procedure PreFillDistribLine(var DistribLine_PT: Record "BET FN Distribution Line Sale"; LineType_P: Option "Grösse",Bestand,Verteilen,Lot,"Zurückhalten",Restmenge,Filiale,Vorschlagsmengen," ",Artikel,"Größengang",Farbe)
    begin
        Clear(DistribLine_PT);
        DistribLine_PT.Init();
        DistribLine_PT."Allocation Type" := DistribHeader_GT."Allocation Type";
        DistribLine_PT."Distribution No." := DistribHeader_GT."No.";
        DistribLine_PT."Line No." := NextLineNo_G;
        NextLineNo_G += 1000;
        DistribLine_PT."Line Type" := LineType_P;
        DistribLine_PT.Description := Format(LineType_P);
        DistribLine_PT."Location Code" := DistribHeader_GT."Distribute from Location Code";
        DistribLine_PT."Item No." := TempItem_GT."No.";
        DistribLine_PT."Size Run" := TempSizeRun_GT."Size Run";
        DistribLine_PT.Colour := TempColour_GT."Colour Code";
        DistribLine_PT."Shipment Date" := DistribHeader_GT."Shipment Date";
        DistribLine_PT."Document Type" := DistribHeader_GT."Document Type";
        DistribLine_PT."Document No." := DistribHeader_GT."Document No.";
        DistribLine_PT."Sell-to Customer No." := DistribHeader_GT."Sell-to Customer No.";
        if DistribLine_PT."Line Type" <> DistribLine_PT."Line Type"::" " then
            DistribLine_PT."Attached to" := AssignedTo_G;
        DistribLine_PT."Item Allocation Type" := DistribHeader_GT."Item Allocation Type";
        DistribLine_PT.Insert();
    end;

    /// <summary>
    /// CreateOrders.
    /// </summary>
    /// <param name="DistribHead">Record "BET FN Distribution Hdr Sale".</param>
    procedure CreateOrders(DistribHead: Record "BET FN Distribution Hdr Sale")
    var
        DistribLineBranch: Record "BET FN Distribution Line Sale";
        DistribLineBranchTmp: Record "BET FN Distribution Line Sale";
        DistribLineSizRun: Record "BET FN Distribution Line Sale";
        DistributionLineRest: Record "BET FN Distribution Line Sale";
        SalesHeader: Record "Sales Header";
        ConfirmManagement: Codeunit "Confirm Management";
        BranchLineRecordRef: RecordRef;
        RestLineRecordRef: RecordRef;
        SizeRunLineRecordRef: RecordRef;
        BranchLineFieldRef: FieldRef;
        SizeRunLineFieldRef: FieldRef;
        CreateHeaderYN: Boolean;
        NegativeRestExists: Boolean;
        TmpCode: Code[20];
        DecimalBuffer_L: Decimal;
        TmpDec: Decimal;
        Window: Dialog;
        Index: Integer;
        Index2: Integer;
        TmpInt: Integer;
        CreateOrdersTxt: Label 'Create Orders \ Branch #1#### Line #2######', Comment = '%1 %2';
        IncreaseBlockOrderQtyQst: Label 'Negative Qty. exists. Increase Block Order Qty.?';
        QuantityLowerThanZeroErr: Label 'Rest quantity < 0.';
    begin
        NegativeRestExists := false;
        // Prüfung negative Reste
        Clear(DistributionLineRest);
        DistributionLineRest.Reset();
        DistributionLineRest.SetRange("Distribution No.", DistribHead."No.");
        DistributionLineRest.SetRange("Line Type", DistributionLineRest."Line Type"::Rest);
        DistributionLineRest.FindFirst();
        RestLineRecordRef.GetTable(DistributionLineRest);
        for Index := DistributionLineRest.FieldNo(DistributionLineRest."Field 1") to
                   DistributionLineRest.FieldNo(DistributionLineRest."Field 30")
        do begin
            DecimalBuffer_L := 0;
            if Evaluate(DecimalBuffer_L, Format(RestLineRecordRef.Field(Index))) then;
            if DecimalBuffer_L < 0 then
                NegativeRestExists := true;
        end;

        // Blockmenge erhöhen oder Fehlerabbruch
        if NegativeRestExists then begin
            if not ConfirmManagement.GetResponse(IncreaseBlockOrderQtyQst, false) then
                Error(QuantityLowerThanZeroErr);
            ChangeNegRestQty(DistribHead);
        end;

        Window.Open(CreateOrdersTxt);
        if (DistribHead."Item Allocation Type" = DistribHead."Item Allocation Type"::Size) or
        (DistribHeader_GT."Item Allocation Type" = DistribHeader_GT."Item Allocation Type"::Branch)
        then begin
            Clear(SizeRunLineRecordRef);
            SizeRunLineRecordRef.Open(Database::"BET FN Distribution Line Sale");
            Clear(DistribLineSizRun);
            DistribLineSizRun.SetRange("Distribution No.", DistribHead."No.");
            DistribLineSizRun.SetRange("Line Type", DistribLineSizRun."Line Type"::"Size Run");
            SizeRunLineRecordRef.GetTable(DistribLineSizRun);

            Clear(BranchLineRecordRef);
            BranchLineRecordRef.Open(Database::"BET FN Distribution Line Sale");

            if SizeRunLineRecordRef.Find('-') then
                repeat
                    Clear(DistribLineBranch);
                    DistribLineBranch.SetRange("Line Type", DistribLineBranch."Line Type"::Branch);

                    DistribLineBranch.SetRange("Order Created", false);

                    SizeRunLineFieldRef := SizeRunLineRecordRef.Field(DistribLineSizRun.FieldNo("Attached to"));
                    TmpInt := SizeRunLineFieldRef.Value();
                    DistribLineBranch.SetRange("Attached to", TmpInt);

                    SizeRunLineFieldRef := SizeRunLineRecordRef.Field(DistribLineSizRun.FieldNo("Distribution No."));
                    TmpCode := SizeRunLineFieldRef.Value();
                    DistribLineBranch.SetRange("Distribution No.", TmpCode);

                    if DistribLineBranch.Find('-') then
                        repeat

                            Window.Update(1, DistribLineBranch."Branch No.");

                            CreateHeaderYN := true;
                            Clear(DistribLineBranchTmp);
                            DistribLineBranchTmp := DistribLineBranch;
                            DistribLineBranchTmp.SetRecFilter();
                            BranchLineRecordRef.GetTable(DistribLineBranchTmp);
                            BranchLineRecordRef.Find('-');
                            Index2 := 0;
                            for Index := DistributionLineRest.FieldNo(DistributionLineRest."Field 1") to
                                       DistributionLineRest.FieldNo(DistributionLineRest."Field 30")
                            do begin
                                Index2 := Index2 + 1;
                                Window.Update(2, Index2);

                                BranchLineFieldRef := BranchLineRecordRef.Field(Index);
                                TmpCode := BranchLineFieldRef.Value();

                                if Evaluate(TmpDec, TmpCode) then begin

                                    if CreateHeaderYN then begin
                                        CreateSalesHeader(SalesHeader, DistribLineBranch, DistribHead);
                                        CreateHeaderYN := false;
                                    end;

                                    SizeRunLineFieldRef := SizeRunLineRecordRef.Field(Index);
                                    TmpCode := SizeRunLineFieldRef.Value();
                                    CreateSalesLine(DistribHead, DistribLineBranch, SalesHeader, TmpDec, CopyStr(TmpCode, 1, 10));

                                end;
                            end;
                        until DistribLineBranch.Next() = 0;
                until SizeRunLineRecordRef.Next() = 0;
        end else begin
            // Lot-Orders erstellen
            Clear(SizeRunLineRecordRef);
            SizeRunLineRecordRef.Open(Database::"BET FN Distribution Line Sale");
            Clear(DistribLineSizRun);
            DistribLineSizRun.SetRange("Distribution No.", DistribHead."No.");
            DistribLineSizRun.SetRange("Line Type", DistribLineSizRun."Line Type"::"Size Run");
            SizeRunLineRecordRef.GetTable(DistribLineSizRun);

            Clear(BranchLineRecordRef);
            BranchLineRecordRef.Open(Database::"BET FN Distribution Line Sale");

            if SizeRunLineRecordRef.Find('-') then
                repeat
                    Clear(DistribLineBranch);
                    DistribLineBranch.SetRange("Line Type", DistribLineBranch."Line Type"::Branch);
                    SizeRunLineFieldRef := SizeRunLineRecordRef.Field(DistribLineSizRun.FieldNo("Attached to"));
                    TmpInt := SizeRunLineFieldRef.Value();
                    DistribLineBranch.SetRange("Attached to", TmpInt);

                    SizeRunLineFieldRef := SizeRunLineRecordRef.Field(DistribLineSizRun.FieldNo("Distribution No."));
                    TmpCode := SizeRunLineFieldRef.Value();
                    DistribLineBranch.SetRange("Distribution No.", TmpCode);

                    if DistribLineBranch.Find('-') then
                        repeat

                            Window.Update(1, DistribLineBranch."Branch No.");

                            CreateHeaderYN := true;
                            Clear(DistribLineBranchTmp);
                            DistribLineBranchTmp := DistribLineBranch;
                            DistribLineBranchTmp.SetRecFilter();
                            BranchLineRecordRef.GetTable(DistribLineBranchTmp);
                            BranchLineRecordRef.Find('-');
                            Index2 := 0;

                            for Index := DistributionLineRest.FieldNo(DistributionLineRest."Field 1") to
                                       DistributionLineRest.FieldNo(DistributionLineRest."Field 30")
                            do begin
                                Index2 := Index2 + 1;
                                Window.Update(2, Index2);

                                BranchLineFieldRef := BranchLineRecordRef.Field(Index);
                                TmpCode := BranchLineFieldRef.Value();

                                if Evaluate(TmpDec, TmpCode) then begin

                                    if CreateHeaderYN then begin
                                        CreateSalesHeader(SalesHeader, DistribLineBranch, DistribHead);
                                        CreateHeaderYN := false;
                                    end;

                                    SizeRunLineFieldRef := SizeRunLineRecordRef.Field(Index);
                                    TmpCode := SizeRunLineFieldRef.Value();
                                    CreateSalesLine(DistribHead, DistribLineBranch, SalesHeader, TmpDec, CopyStr(TmpCode, 1, 10));

                                end;
                            end;
                        until DistribLineBranch.Next() = 0;
                until SizeRunLineRecordRef.Next() = 0;
        end;
        Window.Close();
    end;

    /// <summary>
    /// CreateSalesHeader.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="DistribLineBranch_PT">Record "BET FN Distribution Line Sale".</param>
    /// <param name="DistributionHeader_PT">Record "BET FN Distribution Hdr Sale".</param>
    procedure CreateSalesHeader(var SalesHeader_PT: Record "Sales Header"; DistribLineBranch_PT: Record "BET FN Distribution Line Sale"; DistributionHeader_PT: Record "BET FN Distribution Hdr Sale")
    var
        SalesCommentLine_LT: Record "Sales Comment Line";
        SalesCommentLineSource_LT: Record "Sales Comment Line";
        SourceSalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        IsHandled: Boolean;
    begin
        SourceSalesHeader_LT.Get(DistributionHeader_PT."Document Type", DistributionHeader_PT."Document No.");
        Clear(SalesHeader_PT);
        SalesHeader_PT.SetRange("Document Type", SalesHeader_PT."Document Type"::Order);
        SalesHeader_PT.SetRange("Sell-to Customer No.", DistribLineBranch_PT."Branch No.");
        SalesHeader_PT.SetRange("BET FN Attached To Blk Ord No", DistribLineBranch_PT."Document No.");
        SalesHeader_PT.SetRange("Shipment Date", DistribLineBranch_PT."Shipment Date");
        SalesHeader_PT.SetRange("BET FN Order Type Variable", SourceSalesHeader_LT."BET FN Order Type Variable");
        SalesHeader_PT.SetRange("BET FN Order Season", SourceSalesHeader_LT."BET FN Order Season");
        SalesHeader_PT.SetRange(Status, SalesHeader_PT.Status::Open);

        if SalesHeader_PT.Find('-') then begin
            SalesLine_LT.Reset();
            SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
            SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
            if SalesLine_LT.FindLast() then
                NextLineNo_G := SalesLine_LT."Line No." + 10000
            else
                NextLineNo_G := 10000;
        end else begin
            SalesHeader_PT.Reset();
            SalesHeader_PT.Init();
            SalesHeader_PT."Document Type" := SalesHeader_PT."Document Type"::Order;
            SalesHeader_PT."No." := '';
            SalesHeader_PT.Insert(true);

            SalesHeader_PT.Validate("Order Date", SourceSalesHeader_LT."Order Date");
            SalesHeader_PT.Validate("Sell-to Customer No.", DistribLineBranch_PT."Branch No.");
            SalesHeader_PT.Validate("Shipment Date", DistribLineBranch_PT."Shipment Date");
            SalesHeader_PT."BET FN Attached To Blk Ord No" := DistributionHeader_PT."Document No.";

            SalesHeader_PT."BET FN Order Type Variable" := SourceSalesHeader_LT."BET FN Order Type Variable";
            SalesHeader_PT."BET FN Order Season" := SourceSalesHeader_LT."BET FN Order Season";
            SalesHeader_PT."Salesperson Code" := SourceSalesHeader_LT."Salesperson Code";
            SalesHeader_PT."External Document No." := SourceSalesHeader_LT."External Document No.";

            IsHandled := false;
            OnBeforeSetAgentNoFromSourceSalesHeader(SalesHeader_PT, SourceSalesHeader_LT, IsHandled);
            if not IsHandled then
                SalesHeader_PT."BET FN Agent No" := SourceSalesHeader_LT."BET FN Agent No";
#pragma warning disable AL0432
            OnCreateSalesHeaderfromSourceSalesHeader(SalesHeader_PT, SourceSalesHeader_LT);
#pragma warning restore AL0432
            OnCreateSalesHeaderfromSourceSalesHeader2(SalesHeader_PT, SourceSalesHeader_LT, DistribLineBranch_PT, DistributionHeader_PT);
            SalesHeader_PT.Modify();
            NextLineNo_G := 10000;

            SalesCommentLineSource_LT.Reset();
            SalesCommentLineSource_LT.SetRange("Document Type", SourceSalesHeader_LT."Document Type");
            SalesCommentLineSource_LT.SetRange("No.", SourceSalesHeader_LT."No.");
            SalesCommentLineSource_LT.SetRange("Document Line No.", 0);
            if SalesCommentLineSource_LT.Find('-') then
                repeat
                    SalesCommentLine_LT.Init();
                    SalesCommentLine_LT.TransferFields(SalesCommentLineSource_LT);
                    SalesCommentLine_LT."Document Type" := SalesHeader_PT."Document Type";
                    SalesCommentLine_LT."No." := SalesHeader_PT."No.";
                    SalesCommentLine_LT.Insert();
                until SalesCommentLineSource_LT.Next() = 0;
        end;

        DistribLineBranch_PT."Order Created" := true;
        DistribLineBranch_PT."Order No." := SalesHeader_PT."No.";
        DistribLineBranch_PT.Modify();
    end;

    /// <summary>
    /// CreateSalesLine.
    /// </summary>
    /// <param name="DistributionHeader_PT">Record "BET FN Distribution Hdr Sale".</param>
    /// <param name="DistribLineBranch_PT">Record "BET FN Distribution Line Sale".</param>
    /// <param name="SalesHeader_PT">Record "Sales Header".</param>
    /// <param name="Quant_P">Decimal.</param>
    /// <param name="SizeCode_P">Code[10].</param>
    procedure CreateSalesLine(DistributionHeader_PT: Record "BET FN Distribution Hdr Sale"; DistribLineBranch_PT: Record "BET FN Distribution Line Sale"; SalesHeader_PT: Record "Sales Header"; Quant_P: Decimal; SizeCode_P: Code[10])
    var
        SalesCommentLine_LT: Record "Sales Comment Line";
        SalesCommentLineSource_LT: Record "Sales Comment Line";
        BlockOrderLine_LT: Record "Sales Line";
        SalesLine_LT: Record "Sales Line";
        SalesLineLot_LT: Record "Sales Line";
        SourceBlockOrderLine_LT: Record "Sales Line";
        SourceBlockOrderLineLot_LT: Record "Sales Line";
        SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
        IsHandled: Boolean;
    begin
        if DistribLineBranch_PT."Order Created" = false then begin

            // Hole Blockorder
            BlockOrderLine_LT.Reset();
            BlockOrderLine_LT.SetRange("Document Type", BlockOrderLine_LT."Document Type"::Order);
            BlockOrderLine_LT.SetRange("Document No.", SalesHeader_PT."BET FN Attached To Blk Ord No");
            BlockOrderLine_LT.SetRange(Type, BlockOrderLine_LT.Type::Item);
            BlockOrderLine_LT.SetRange("No.", DistribLineBranch_PT."Item No.");

            case DistributionHeader_PT."Item Allocation Type" of
                DistributionHeader_PT."Item Allocation Type"::Size, DistributionHeader_PT."Item Allocation Type"::Branch:
                    begin
                        BlockOrderLine_LT.SetRange("BET FN Size Run", DistribLineBranch_PT."Size Run");
                        BlockOrderLine_LT.SetRange("BET FN Size", SizeCode_P);
                        BlockOrderLine_LT.SetRange("BET FN Colour", DistribLineBranch_PT.Colour);
                    end;
                DistributionHeader_PT."Item Allocation Type"::Lot:
                    BlockOrderLine_LT.SetRange("BET FN Lot Code", SizeCode_P);
            end;
            BlockOrderLine_LT.Find('-');
            SalesLineFunctions_LC.FillOriginalQuantity(BlockOrderLine_LT);

            // Abtragen der Blockmengen
            SourceBlockOrderLine_LT := BlockOrderLine_LT;
            case DistributionHeader_PT."Item Allocation Type" of
                DistributionHeader_PT."Item Allocation Type"::Size, DistributionHeader_PT."Item Allocation Type"::Branch:
                    if (BlockOrderLine_LT.Quantity - Quant_P) < 0 then
                        BlockOrderLine_LT.Validate(Quantity, 0)
                    else
                        BlockOrderLine_LT.Validate(Quantity, (BlockOrderLine_LT.Quantity - Quant_P));
                DistributionHeader_PT."Item Allocation Type"::Lot:
                    if (BlockOrderLine_LT."BET FN Lot Quantity" - Quant_P) < 0 then
                        BlockOrderLine_LT.Validate("BET FN Lot Quantity", 0)
                    else
                        BlockOrderLine_LT.Validate("BET FN Lot Quantity", (BlockOrderLine_LT."BET FN Lot Quantity" - Quant_P));
            end;

            // Konditionen erhalten
            if BlockOrderLine_LT."Unit Price" <> SourceBlockOrderLine_LT."Unit Price" then
                BlockOrderLine_LT.Validate("Unit Price", SourceBlockOrderLine_LT."Unit Price");
            if BlockOrderLine_LT."Line Discount %" <> SourceBlockOrderLine_LT."Line Discount %" then
                BlockOrderLine_LT.Validate("Line Discount %", SourceBlockOrderLine_LT."Line Discount %");
            if BlockOrderLine_LT."BET FN Block Order Quantity" = 0 then
                BlockOrderLine_LT."BET FN Block Order Quantity" := SourceBlockOrderLine_LT."Outstanding Quantity";
            BlockOrderLine_LT.Modify();

            // Lotzeilen aktualisieren
            if DistributionHeader_PT."Item Allocation Type" = DistributionHeader_PT."Item Allocation Type"::Lot then
                SalesLineFunctions_LC.UpdateLotQuantity_FN(BlockOrderLine_LT);

            // Sales Line errichten
            Clear(SalesLine_LT);
            SalesLine_LT.Reset();
            SalesLine_LT.Init();
            SalesLine_LT."Document Type" := SalesHeader_PT."Document Type";
            SalesLine_LT."Document No." := SalesHeader_PT."No.";
            SalesLine_LT."Line No." := NextLineNo_G;
            NextLineNo_G += 10000;

            SalesLine_LT.Validate("Sell-to Customer No.", DistribLineBranch_PT."Branch No.");
            SalesLine_LT.Validate(Type, SalesLine_LT.Type::Item);
            SalesLine_LT.Validate("No.", DistribLineBranch_PT."Item No.");
            SalesLine_LT.Validate("Location Code", DistribLineBranch_PT."Location Code");
            SalesLine_LT.Validate("Shipment Date", DistribLineBranch_PT."Shipment Date");
            SalesLine_LT."BET FN Attached To Blk Ord No" := SalesHeader_PT."BET FN Attached To Blk Ord No";

            case DistributionHeader_PT."Item Allocation Type" of
                DistributionHeader_PT."Item Allocation Type"::Size, DistributionHeader_PT."Item Allocation Type"::Branch:
                    begin
                        SalesLine_LT.Validate("BET FN Size Run", DistribLineBranch_PT."Size Run");
                        SalesLine_LT.Validate("BET FN Size", SizeCode_P);
                        SalesLine_LT.Validate("BET FN Colour", DistribLineBranch_PT.Colour);
                        SalesLine_LT.Validate(Quantity, Quant_P);
                    end;
                DistributionHeader_PT."Item Allocation Type"::Lot:
                    begin
                        SalesLine_LT.Insert(true);
                        SalesLine_LT.Validate("BET FN Lot Code", SizeCode_P);
                        SalesLine_LT.Validate("BET FN Lot Quantity", Quant_P);
                    end;
            end;

            SalesLine_LT."BET FN Attached To Blk Ord Ln" := BlockOrderLine_LT."Line No.";

            IsHandled := false;
            OnBeforeSetConditionsfromSourceBlockOrderLine(SalesLine_LT, BlockOrderLine_LT, IsHandled);
            if not IsHandled then begin
                SalesLine_LT.Validate("Unit Price", BlockOrderLine_LT."Unit Price");
                SalesLine_LT.Validate("Line Discount %", BlockOrderLine_LT."Line Discount %");
                if SalesLine_LT."BET FN Commission Code" <> SourceBlockOrderLine_LT."BET FN Commission Code" then
                    SalesLine_LT."BET FN Commission Code" := SourceBlockOrderLine_LT."BET FN Commission Code";

                if DistributionHeader_PT."Item Allocation Type" = DistributionHeader_PT."Item Allocation Type"::Lot then begin
                    SalesLineLot_LT.Reset();
                    SalesLineLot_LT.SetRange("Document Type", SalesLine_LT."Document Type");
                    SalesLineLot_LT.SetRange("Document No.", SalesLine_LT."Document No.");
                    SalesLineLot_LT.SetFilter("Line No.", '<>%1', SalesLine_LT."Line No.");
                    SalesLineLot_LT.SetRange(Type, SalesLineLot_LT.Type::Item);
                    SalesLineLot_LT.SetRange("No.", SalesLine_LT."No.");
                    SalesLineLot_LT.SetRange("BET FN Lot Code", SalesLine_LT."BET FN Lot Code");
                    if SalesLineLot_LT.FindSet() then
                        repeat
                            SourceBlockOrderLineLot_LT.Reset();
                            SourceBlockOrderLineLot_LT.SetRange("Document Type", SourceBlockOrderLine_LT."Document Type");
                            SourceBlockOrderLineLot_LT.SetRange("Document No.", SourceBlockOrderLine_LT."Document No.");
                            SourceBlockOrderLineLot_LT.SetRange("Shipment Date", SourceBlockOrderLine_LT."Shipment Date");
                            SourceBlockOrderLineLot_LT.SetRange(Type, SourceBlockOrderLineLot_LT.Type::Item);
                            SourceBlockOrderLineLot_LT.SetRange("No.", SalesLineLot_LT."No.");
                            SourceBlockOrderLineLot_LT.SetRange("BET FN Lot Code", SalesLineLot_LT."BET FN Lot Code");
                            SourceBlockOrderLineLot_LT.SetRange("Variant Code", SalesLineLot_LT."Variant Code");
                            SourceBlockOrderLineLot_LT.FindFirst();

                            SalesLineLot_LT.Validate("Unit Price", SourceBlockOrderLineLot_LT."Unit Price");
                            SalesLineLot_LT.Validate("Line Discount %", SourceBlockOrderLineLot_LT."Line Discount %");
                            if SalesLineLot_LT."BET FN Commission Code" <> SourceBlockOrderLineLot_LT."BET FN Commission Code" then
                                SalesLineLot_LT."BET FN Commission Code" := SourceBlockOrderLineLot_LT."BET FN Commission Code";
                            SalesLineLot_LT."BET FN Attached To Blk Ord Ln" := SourceBlockOrderLineLot_LT."Line No.";
                            SalesLineLot_LT.Modify();
                        until SalesLineLot_LT.Next() = 0;
                end;
            end;

            if DistributionHeader_PT."Item Allocation Type" <> DistributionHeader_PT."Item Allocation Type"::Lot then
                SalesLine_LT.Insert(true)
            else
                SalesLine_LT.Modify(true);

            // Lotzeilen aktualisieren
            if DistributionHeader_PT."Item Allocation Type" = DistributionHeader_PT."Item Allocation Type"::Lot then
                SalesLineFunctions_LC.UpdateLotQuantity_FN(SalesLine_LT);

            // Bemerkungen von Ursprungsauftrag übertragen
            SalesCommentLineSource_LT.Reset();
            SalesCommentLineSource_LT.SetRange("Document Type", BlockOrderLine_LT."Document Type");
            SalesCommentLineSource_LT.SetRange("No.", BlockOrderLine_LT."Document No.");
            SalesCommentLineSource_LT.SetRange("Document Line No.", BlockOrderLine_LT."Line No.");
            if SalesCommentLineSource_LT.Find('-') then
                repeat
                    SalesCommentLine_LT.Init();
                    SalesCommentLine_LT.TransferFields(SalesCommentLineSource_LT);
                    SalesCommentLine_LT."Document Type" := SalesLine_LT."Document Type";
                    SalesCommentLine_LT."No." := SalesLine_LT."Document No.";
                    SalesCommentLine_LT."Document Line No." := SalesLine_LT."Line No.";
                    if SalesCommentLine_LT.Insert() then;
                until SalesCommentLineSource_LT.Next() = 0;
        end;
    end;

    /// <summary>
    /// CreateDistributionTypeLot.
    /// </summary>
    /// <param name="DistribHead_PT">Record "BET FN Distribution Hdr Sale".</param>
    procedure CreateDistributionTypeLot(DistribHead_PT: Record "BET FN Distribution Hdr Sale")
    var
        DistributionLine_LT: Record "BET FN Distribution Line Sale";
        LotCodeTxt: Label 'Lot Code', MaxLength = 150;
    begin
        AssignedTo_G := 1;
        DistribHeader_GT := DistribHead_PT;
        DeleteLine(DistribHead_PT);
        GetItem2(DistribHead_PT);
        if TempItem_GT.Find('-') then
            repeat
                // Artikelzeile errichten
                PreFillDistribLine(DistributionLine_LT, DistributionLine_LT."Line Type"::Item);
                DistributionLine_LT.Description := '';
                DistributionLine_LT."Size Run" := '';
                DistributionLine_LT.Colour := '';
                DistributionLine_LT.Modify();

                FillLot(TempItem_GT);
                // Lotzeile auf Größengangzeile errichten
                PreFillDistribLine(DistributionLine_LT, DistributionLine_LT."Line Type"::"Size Run");
                DistributionLine_LT.Colour := '';
                DistributionLine_LT.Description := LotCodeTxt;
                DistributionLine_LT.Modify();
                FillLotLine(DistributionLine_LT);
                // Ausgangsblock errichten (Bestand, Verteilen, Zurückhalten, Restmenge)
                FillOutboundLine(DistribHead_PT);
                // FillialenZeilen errichten
                FillBranchLine(DistribHead_PT);

            until TempItem_GT.Next() = 0;
    end;

    /// <summary>
    /// GetItem2.
    /// </summary>
    /// <param name="DistribHead_PT">Record "BET FN Distribution Hdr Sale".</param>
    procedure GetItem2(DistribHead_PT: Record "BET FN Distribution Hdr Sale")
    var
        Item_LT: Record Item;
    begin
        Clear(TempItem_GT);
        TempItem_GT.DeleteAll();
        if Item_LT.Get(DistribHead_PT."Item No.") then begin
            TempItem_GT := Item_LT;
            TempItem_GT.Insert();
        end;
    end;

    /// <summary>
    /// CheckIfOrdersCreated.
    /// </summary>
    /// <param name="DistributionHeaderSale_PT">Record "BET FN Distribution Hdr Sale".</param>
    procedure CheckIfOrdersCreated(DistributionHeaderSale_PT: Record "BET FN Distribution Hdr Sale")
    var
        DistributionLineSale_LT: Record "BET FN Distribution Line Sale";
        ModifyNotAllowedErr: Label 'Modify not allowed, orders are created.';
    begin
        DistributionLineSale_LT.Reset();
        DistributionLineSale_LT.SetRange("Distribution No.", DistributionHeaderSale_PT."No.");
        DistributionLineSale_LT.SetRange("Order Created", true);
        if not DistributionLineSale_LT.IsEmpty() then
            Error(ModifyNotAllowedErr);
    end;

    /// <summary>
    /// DelLinesOtherItemAllocType.
    /// </summary>
    /// <param name="DistributionHeaderSale_PT">Record "BET FN Distribution Hdr Sale".</param>
    procedure DelLinesOtherItemAllocType(DistributionHeaderSale_PT: Record "BET FN Distribution Hdr Sale")
    var
        DistributionLineSale_LT: Record "BET FN Distribution Line Sale";
    begin
        // Wurde im Kopf der "Item Allocation Type" geändert, Prüfung ob andere Zeilen existieren.
        // Diese werden dann gelöscht
        DistributionLineSale_LT.Reset();
        DistributionLineSale_LT.SetRange("Distribution No.", DistributionHeaderSale_PT."No.");
        DistributionLineSale_LT.SetFilter("Item Allocation Type", '<>%1', DistributionHeaderSale_PT."Item Allocation Type");
        if not DistributionLineSale_LT.IsEmpty() then
            DistributionLineSale_LT.DeleteAll();
    end;

    /// <summary>
    /// ChangeNegRestQty.
    /// </summary>
    /// <param name="DistributionHeaderSale_PT">Record "BET FN Distribution Hdr Sale".</param>
    procedure ChangeNegRestQty(DistributionHeaderSale_PT: Record "BET FN Distribution Hdr Sale")
    var
        DistribLineBlock_LT: Record "BET FN Distribution Line Sale";
        DistribLineCalled_LT: Record "BET FN Distribution Line Sale";
        DistribLineRest_LT: Record "BET FN Distribution Line Sale";
        DistribLineSizRun_LT: Record "BET FN Distribution Line Sale";
        SalesLine_LT: Record "Sales Line";
        BlockLine_LRR: RecordRef;
        CalledLine_LRR: RecordRef;
        RestLine_LRR: RecordRef;
        SizeLine_LRR: RecordRef;
        BlockLine_LFR: FieldRef;
        CalledLine_LFR: FieldRef;
        RestLine_LFR: FieldRef;
        SizeCode_L: Code[10];
        DecimalBuffer_L: Decimal;
        TempDec_L: Decimal;
        j_L: Integer;
    begin
        // Die negativen Mengen werden in der Verteilzeile geändert

        // Größen holen
        DistribLineSizRun_LT.Reset();
        DistribLineSizRun_LT.SetRange("Distribution No.", DistributionHeaderSale_PT."No.");
        DistribLineSizRun_LT.SetRange("Line Type", DistribLineSizRun_LT."Line Type"::"Size Run");
        DistribLineSizRun_LT.FindFirst();
        Clear(SizeLine_LRR);
        SizeLine_LRR.Open(Database::"BET FN Distribution Line Sale");
        SizeLine_LRR.GetTable(DistribLineSizRun_LT);

        // Auftragsmengen holen
        DistribLineBlock_LT.Reset();
        DistribLineBlock_LT.SetRange("Distribution No.", "No.");
        DistribLineBlock_LT.SetRange("Line Type", DistribLineBlock_LT."Line Type"::Inventory);
        DistribLineBlock_LT.FindFirst();
        Clear(BlockLine_LRR);
        BlockLine_LRR.Open(Database::"BET FN Distribution Line Sale");
        BlockLine_LRR.GetTable(DistribLineBlock_LT);

        // Abrufmengemengen holen
        DistribLineCalled_LT.Reset();
        DistribLineCalled_LT.SetRange("Distribution No.", "No.");
        DistribLineCalled_LT.SetRange("Line Type", DistribLineCalled_LT."Line Type"::Distribute);
        DistribLineCalled_LT.FindFirst();
        Clear(CalledLine_LRR);
        CalledLine_LRR.Open(Database::"BET FN Distribution Line Sale");
        CalledLine_LRR.GetTable(DistribLineCalled_LT);

        // Reste holen
        DistribLineRest_LT.Reset();
        DistribLineRest_LT.SetRange("Distribution No.", DistributionHeaderSale_PT."No.");
        DistribLineRest_LT.SetRange("Line Type", DistribLineRest_LT."Line Type"::Rest);
        DistribLineRest_LT.FindFirst();
        Clear(RestLine_LRR);
        RestLine_LRR.Open(Database::"BET FN Distribution Line Sale");
        RestLine_LRR.GetTable(DistribLineRest_LT);


        for j_L := DistribLineRest_LT.FieldNo(DistribLineRest_LT."Field 1") to
                   DistribLineRest_LT.FieldNo(DistribLineRest_LT."Field 30")
        do begin
            RestLine_LFR := RestLine_LRR.Field(j_L);
            BlockLine_LFR := BlockLine_LRR.Field(j_L);
            CalledLine_LFR := CalledLine_LRR.Field(j_L);

            DecimalBuffer_L := 0;
            if Evaluate(DecimalBuffer_L, Format(RestLine_LRR.Field(j_L))) then;
            if DecimalBuffer_L < 0 then begin
                SizeCode_L := Format(SizeLine_LRR.Field(j_L));
                if DistributionHeaderSale_PT."Item Allocation Type" <> DistributionHeaderSale_PT."Item Allocation Type"::Lot then
                    IncreaseBlockQtyTypeSize(DistributionHeaderSale_PT, SizeCode_L, DecimalBuffer_L * -1)
                else
                    // Lot
                    IncreaseBlockQtyTypeLot(DistributionHeaderSale_PT, SizeCode_L, DecimalBuffer_L * -1);

                if not Evaluate(TempDec_L, Format(BlockLine_LFR.Value())) then
                    TempDec_L := 0;
                BlockLine_LFR.Value(Format(TempDec_L + DecimalBuffer_L * -1));

                if not Evaluate(TempDec_L, Format(CalledLine_LFR.Value())) then
                    TempDec_L := 0;

                CalledLine_LFR.Value(Format(TempDec_L + DecimalBuffer_L * -1));
                RestLine_LFR.Value('0');
            end;
            BlockLine_LRR.Modify();
            CalledLine_LRR.Modify();
            RestLine_LRR.Modify();
        end;

        // Zeilen ohne Größe bzw. Lotcode (z.B. die Initialzeile) löschen
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", DistributionHeaderSale_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", DistributionHeaderSale_PT."Document No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetRange("No.", DistributionHeaderSale_PT."Item No.");
        SalesLine_LT.SetRange("BET FN Colour", DistributionHeaderSale_PT.Colour);
        SalesLine_LT.SetRange("BET FN Size Run", DistributionHeaderSale_PT."Size Run");
        if DistributionHeaderSale_PT."Item Allocation Type" <> DistributionHeaderSale_PT."Item Allocation Type"::Lot then
            SalesLine_LT.SetRange("BET FN Size", '')
        else
            // Lot
            SalesLine_LT.SetRange("BET FN Lot Code", '');

        if not SalesLine_LT.IsEmpty() then
            SalesLine_LT.DeleteAll();
    end;

    /// <summary>
    /// IncreaseBlockQtyTypeSize.
    /// </summary>
    /// <param name="DistributionHeaderSale_PT">Record "BET FN Distribution Hdr Sale".</param>
    /// <param name="SizeCode_P">Code[10].</param>
    /// <param name="UsedQty_P">Decimal.</param>
    procedure IncreaseBlockQtyTypeSize(DistributionHeaderSale_PT: Record "BET FN Distribution Hdr Sale"; SizeCode_P: Code[10]; UsedQty_P: Decimal)
    var
        SalesLine2_LT: Record "Sales Line";
        SalesLine_LT: Record "Sales Line";
        LineNo_L: Integer;
    begin
        // Größenverteilung: Bei negativen Restmengen wird Blockmenge erhöht
        if UsedQty_P > 0 then begin
            SalesLine_LT.Reset();
            SalesLine_LT.SetRange("Document Type", DistributionHeaderSale_PT."Document Type");
            SalesLine_LT.SetRange("Document No.", DistributionHeaderSale_PT."Document No.");
            SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
            SalesLine_LT.SetRange("No.", DistributionHeaderSale_PT."Item No.");
            SalesLine_LT.SetRange("BET FN Colour", DistributionHeaderSale_PT.Colour);
            SalesLine_LT.SetRange("BET FN Size Run", DistributionHeaderSale_PT."Size Run");
            SalesLine_LT.SetRange("BET FN Size", SizeCode_P);
            if SalesLine_LT.FindFirst() then begin
                SalesLine_LT.Validate(Quantity, SalesLine_LT.Quantity + UsedQty_P);
                SalesLine_LT.Modify(true);
            end else begin
                SalesLine_LT.Reset();
                SalesLine_LT.SetRange("Document Type", DistributionHeaderSale_PT."Document Type");
                SalesLine_LT.SetRange("Document No.", DistributionHeaderSale_PT."Document No.");
                if SalesLine_LT.FindLast() then
                    LineNo_L := SalesLine_LT."Line No.";
                LineNo_L := LineNo_L + 10000;
                SalesLine2_LT.Init();
                SalesLine2_LT.Validate("Document Type", DistributionHeaderSale_PT."Document Type");
                SalesLine2_LT.Validate("Document No.", DistributionHeaderSale_PT."Document No.");
                SalesLine2_LT.Validate("Line No.", LineNo_L);
                SalesLine2_LT.Validate("Sell-to Customer No.", DistributionHeaderSale_PT."Sell-to Customer No.");
                SalesLine2_LT.Validate(Type, SalesLine2_LT.Type::Item);
                SalesLine2_LT.Validate("No.", DistributionHeaderSale_PT."Item No.");
                SalesLine2_LT.Validate("BET FN Colour", DistributionHeaderSale_PT.Colour);
                SalesLine2_LT.Validate("BET FN Size Run", DistributionHeaderSale_PT."Size Run");
                SalesLine2_LT.Validate("BET FN Size", SizeCode_P);
                SalesLine2_LT.Validate(Quantity, UsedQty_P);
                SalesLine2_LT.Insert(true);
            end;
        end;
    end;

    /// <summary>
    /// IncreaseBlockQtyTypeLot.
    /// </summary>
    /// <param name="DistributionHeaderSale_PT">Record "BET FN Distribution Hdr Sale".</param>
    /// <param name="Lotcode_P">Code[10].</param>
    /// <param name="LotQty_P">Decimal.</param>
    procedure IncreaseBlockQtyTypeLot(DistributionHeaderSale_PT: Record "BET FN Distribution Hdr Sale"; Lotcode_P: Code[10]; LotQty_P: Decimal)
    var
        LotHead_LT: Record "BET FN Lot Header";
        SalesLine2_LT: Record "Sales Line";
        SalesLine_LT: Record "Sales Line";
        SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
        LineNo_L: Integer;
    begin
        // noch nicht getestet!!!
        if LotQty_P > 0 then begin
            LotHead_LT.Reset();
            LotHead_LT.Get(DistributionHeaderSale_PT."Item No.", Lotcode_P);

            SalesLine_LT.Reset();
            SalesLine_LT.SetRange("Document Type", DistributionHeaderSale_PT."Document Type");
            SalesLine_LT.SetRange("Document No.", DistributionHeaderSale_PT."Document No.");
            SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
            SalesLine_LT.SetRange("No.", DistributionHeaderSale_PT."Item No.");
            SalesLine_LT.SetRange("BET FN Lot Code", Lotcode_P);
            if SalesLine_LT.FindFirst() then begin
                SalesLine_LT.Validate("BET FN Lot Quantity", SalesLine_LT."BET FN Lot Quantity" + LotQty_P);
                SalesLine_LT.Modify(true);
                SalesLineFunctions_LC.UpdateLotQuantity_FN(SalesLine_LT);
            end else begin
                SalesLine_LT.Reset();
                SalesLine_LT.SetRange("Document Type", DistributionHeaderSale_PT."Document Type");
                SalesLine_LT.SetRange("Document No.", DistributionHeaderSale_PT."Document No.");
                if SalesLine_LT.FindLast() then
                    LineNo_L := SalesLine_LT."Line No.";
                LineNo_L := LineNo_L + 10000;
                SalesLine2_LT.Init();
                SalesLine2_LT.Validate("Document Type", DistributionHeaderSale_PT."Document Type");
                SalesLine2_LT.Validate("Document No.", DistributionHeaderSale_PT."Document No.");
                SalesLine2_LT.Validate("Line No.", LineNo_L);
                SalesLine2_LT.Validate("Sell-to Customer No.", DistributionHeaderSale_PT."Sell-to Customer No.");
                SalesLine2_LT.Validate(Type, SalesLine2_LT.Type::Item);
                SalesLine2_LT.Validate("No.", DistributionHeaderSale_PT."Item No.");
                SalesLine2_LT.Validate("BET FN Lot Code", Lotcode_P);
                SalesLine2_LT.Validate("BET FN Lot Quantity", LotQty_P);
                SalesLine2_LT.Insert(true);
                SalesLineFunctions_LC.UpdateLotQuantity_FN(SalesLine2_LT);
            end;
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetAgentNoFromSourceSalesHeader(var SalesHeader_PT: Record "Sales Header"; var SourceSalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetConditionsfromSourceBlockOrderLine(var SalesLine: Record "Sales Line"; var BlockOrderLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnCreateSalesHeaderfromSourceSalesHeader2 instead.', '26.3')]
    local procedure OnCreateSalesHeaderfromSourceSalesHeader(var SalesHeader: Record "Sales Header"; var SourceSalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnGetItemBeforeInsertTempColour(DistribHead_PT: Record "BET FN Distribution Hdr Sale"; var TempColour_PT: Record "BET FN Colours Assigned" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeFillOutboundLine2 instead.', '26.3')]
    local procedure OnBeforeFillOutboundLine(DistribHead_PT: Record "BET FN Distribution Hdr Sale"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFillOutboundLine2(DistribHead_PT: Record "BET FN Distribution Hdr Sale"; var TempColour_PT: Record "BET FN Colours Assigned" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnFillInventoryLineAfterItemSetFilters(var DistribHeader_PT: Record "BET FN Distribution Hdr Sale"; var DistribLine_PT: Record "BET FN Distribution Line Sale"; var Item_PT: Record Item)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeFillBranchLine2 instead.', '26.3')]
    local procedure OnBeforeFillBranchLine(DistribHead_PT: Record "BET FN Distribution Hdr Sale"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFillBranchLine2(DistribHead_PT: Record "BET FN Distribution Hdr Sale"; var TempColour_PT: Record "BET FN Colours Assigned" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateSalesHeaderfromSourceSalesHeader2(var SalesHeader_PT: Record "Sales Header"; var SourceSalesHeader_PT: Record "Sales Header"; var DistribLineBranch_PT: Record "BET FN Distribution Line Sale"; var DistributionHeader_PT: Record "BET FN Distribution Hdr Sale")
    begin
    end;

}

