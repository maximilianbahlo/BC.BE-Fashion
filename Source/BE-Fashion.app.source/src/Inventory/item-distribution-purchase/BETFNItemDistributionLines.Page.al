/// <summary>
/// [item-distribution-purchase]
/// Modules: 
/// </summary>
page 5079311 "BET FN Item Distribution Lines"
{
    AutoSplitKey = true;
    Caption = 'Lines';
    DataCaptionFields = "Allocation Type", "Distribution No.";
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    RefreshOnActivate = true;
    SourceTable = "BET FN Distribution Line Purch";
    SourceTableView = sorting("Allocation Type", "Distribution No.", "Line No.", "Line Type");
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Distribution Line Purch" = r,
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "BET FN Sizes Assigned" = r,
                      tabledata "Location" = r;

    layout
    {
        area(Content)
        {
            repeater(Control5079251)
            {
                ShowCaption = false;
                field("Allocation Type"; Rec."Allocation Type")
                {
                    Visible = false;
                }
                field("Distribution No."; Rec."Distribution No.")
                {
                    Visible = false;
                }
                field("Line Type"; Rec."Line Type")
                {
                    Visible = false;
                }
                field(Bezeichnung; Descr_G)
                {
                    ToolTip = 'Specifies the Description.';
                    Caption = 'Description';
                    Editable = false;
                }
                field(ProposalColumn; Rec."Qty. Proposal")
                {
                    Editable = ProposalColumnEditable;
                    Visible = ProposalColumnVisible;
                }
                field(NosOfProposalColumn; Rec."Numbers Of Qty. Proposal")
                {
                    Visible = NosOfProposalColumnVisible;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    Visible = false;
                }
                field("Shop Class Code"; Rec."Shop Class Code")
                {
                    Editable = false;
                    Visible = ShopClassVisibile;
                }
                field(RankingColumn; Rec.Ranking)
                {
                    DecimalPlaces = 0 : 3;
                    Editable = RankingColumnEditable;
                    Visible = RankingColumnVisible;
                }
                field(RankingTotalColumn; Rec."Ranking Total")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Ranking%Column"; Rec."Ranking %")
                {
                    Visible = "Ranking%ColumnVisible";
                }
                field(PackingUnitsColumn; Rec."Packing Units")
                {
                    Visible = PackingUnitsColumnVisible;
                }
                field("Lot Code"; Rec."Lot Code")
                {
                    Editable = false;
                    Visible = LotVisible_G;
                }
                field("Lot Quantity"; Rec."Lot Quantity")
                {
                    Editable = false;
                    Visible = LotVisible_G;
                }
                field("Attached to"; Rec."Attached to")
                {
                    Visible = false;
                }
                field("Direct Shipment"; Rec."Direct Shipment")
                {
                    Editable = FieldEditable_G and DirectShipVisible_G;
                    Visible = DirectShipVisible_G;
                }
                field(Stored; Rec.Stored)
                {
                    Visible = false;
                }
                field("Transfer Order Created"; Rec."Transfer Order Created")
                {
                }
                field("Purchase Order Created"; Rec."Purchase Order Created")
                {
                }
                field("Document No."; Rec."Document No.")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    Visible = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    Visible = false;
                }
                field("Field 1"; Rec."Field 1")
                {
                    CaptionClass = GetCaptionClassValue(1);
                    Editable = Field1Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field1Visible_G;
                    Width = 8;
                }
                field("Field 2"; Rec."Field 2")
                {
                    CaptionClass = GetCaptionClassValue(2);
                    Editable = Field2Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field2Visible_G;
                    Width = 8;
                }
                field("Field 3"; Rec."Field 3")
                {
                    CaptionClass = GetCaptionClassValue(3);
                    Editable = Field3Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field3Visible_G;
                    Width = 8;
                }
                field("Field 4"; Rec."Field 4")
                {
                    CaptionClass = GetCaptionClassValue(4);
                    Editable = Field4Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field4Visible_G;
                    Width = 8;
                }
                field("Field 5"; Rec."Field 5")
                {
                    CaptionClass = GetCaptionClassValue(5);
                    Editable = Field5Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field5Visible_G;
                    Width = 8;
                }
                field("Field 6"; Rec."Field 6")
                {
                    CaptionClass = GetCaptionClassValue(6);
                    Editable = Field6Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field6Visible_G;
                    Width = 8;
                }
                field("Field 7"; Rec."Field 7")
                {
                    CaptionClass = GetCaptionClassValue(7);
                    Editable = Field7Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field7Visible_G;
                    Width = 8;
                }
                field("Field 8"; Rec."Field 8")
                {
                    CaptionClass = GetCaptionClassValue(8);
                    Editable = Field8Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field8Visible_G;
                    Width = 8;
                }
                field("Field 9"; Rec."Field 9")
                {
                    CaptionClass = GetCaptionClassValue(9);
                    Editable = Field9Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field9Visible_G;
                    Width = 8;
                }
                field("Field 10"; Rec."Field 10")
                {
                    CaptionClass = GetCaptionClassValue(10);
                    Editable = Field10Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field10Visible_G;
                    Width = 8;
                }
                field("Field 11"; Rec."Field 11")
                {
                    CaptionClass = GetCaptionClassValue(11);
                    Editable = Field11Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field11Visible_G;
                    Width = 8;
                }
                field("Field 12"; Rec."Field 12")
                {
                    CaptionClass = GetCaptionClassValue(12);
                    Editable = Field12Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field12Visible_G;
                    Width = 8;
                }
                field("Field 13"; Rec."Field 13")
                {
                    CaptionClass = GetCaptionClassValue(13);
                    Editable = Field13Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field13Visible_G;
                    Width = 8;
                }
                field("Field 14"; Rec."Field 14")
                {
                    CaptionClass = GetCaptionClassValue(14);
                    Editable = Field14Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field14Visible_G;
                    Width = 8;
                }
                field("Field 15"; Rec."Field 15")
                {
                    CaptionClass = GetCaptionClassValue(15);
                    Editable = Field15Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field15Visible_G;
                    Width = 8;
                }
                field("Field 16"; Rec."Field 16")
                {
                    CaptionClass = GetCaptionClassValue(16);
                    Editable = Field16Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field16Visible_G;
                    Width = 8;
                }
                field("Field 17"; Rec."Field 17")
                {
                    CaptionClass = GetCaptionClassValue(17);
                    Editable = Field17Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field17Visible_G;
                    Width = 8;
                }
                field("Field 18"; Rec."Field 18")
                {
                    CaptionClass = GetCaptionClassValue(18);
                    Editable = Field18Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field18Visible_G;
                    Width = 8;
                }
                field("Field 19"; Rec."Field 19")
                {
                    CaptionClass = GetCaptionClassValue(19);
                    Editable = Field19Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field19Visible_G;
                    Width = 8;
                }
                field("Field 20"; Rec."Field 20")
                {
                    CaptionClass = GetCaptionClassValue(20);
                    Editable = Field20Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field20Visible_G;
                    Width = 8;
                }
                field("Field 21"; Rec."Field 21")
                {
                    CaptionClass = GetCaptionClassValue(21);
                    Editable = Field21Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field21Visible_G;
                    Width = 8;
                }
                field("Field 22"; Rec."Field 22")
                {
                    CaptionClass = GetCaptionClassValue(22);
                    Editable = Field22Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field22Visible_G;
                    Width = 8;
                }
                field("Field 23"; Rec."Field 23")
                {
                    CaptionClass = GetCaptionClassValue(23);
                    Editable = Field23Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field23Visible_G;
                    Width = 8;
                }
                field("Field 24"; Rec."Field 24")
                {
                    CaptionClass = GetCaptionClassValue(24);
                    Editable = Field24Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field24Visible_G;
                    Width = 8;
                }
                field("Field 25"; Rec."Field 25")
                {
                    CaptionClass = GetCaptionClassValue(25);
                    Editable = Field25Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field25Visible_G;
                    Width = 8;
                }
                field("Field 26"; Rec."Field 26")
                {
                    CaptionClass = GetCaptionClassValue(26);
                    Editable = Field26Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field26Visible_G;
                    Width = 8;
                }
                field("Field 27"; Rec."Field 27")
                {
                    CaptionClass = GetCaptionClassValue(27);
                    Editable = Field27Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field27Visible_G;
                    Width = 8;
                }
                field("Field 28"; Rec."Field 28")
                {
                    CaptionClass = GetCaptionClassValue(28);
                    Editable = Field28Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field28Visible_G;
                    Width = 8;
                }
                field("Field 29"; Rec."Field 29")
                {
                    CaptionClass = GetCaptionClassValue(29);
                    Editable = Field29Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field29Visible_G;
                    Width = 8;
                }
                field("Field 30"; Rec."Field 30")
                {
                    CaptionClass = GetCaptionClassValue(30);
                    Editable = Field30Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field30Visible_G;
                    Width = 8;
                }
                field("Field 31"; Rec."Field 31")
                {
                    CaptionClass = GetCaptionClassValue(31);
                    Editable = Field31Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field31Visible_G;
                    Width = 8;
                }
                field("Field 32"; Rec."Field 32")
                {
                    CaptionClass = GetCaptionClassValue(32);
                    Editable = Field32Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field32Visible_G;
                    Width = 8;
                }
                field("Field 33"; Rec."Field 33")
                {
                    CaptionClass = GetCaptionClassValue(33);
                    Editable = Field33Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field33Visible_G;
                    Width = 8;
                }
                field("Field 34"; Rec."Field 34")
                {
                    CaptionClass = GetCaptionClassValue(34);
                    Editable = Field34Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field34Visible_G;
                    Width = 8;
                }
                field("Field 35"; Rec."Field 35")
                {
                    CaptionClass = GetCaptionClassValue(35);
                    Editable = Field35Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field35Visible_G;
                    Width = 8;
                }
                field("Field 36"; Rec."Field 36")
                {
                    CaptionClass = GetCaptionClassValue(36);
                    Editable = Field36Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field36Visible_G;
                    Width = 8;
                }
                field("Field 37"; Rec."Field 37")
                {
                    CaptionClass = GetCaptionClassValue(37);
                    Editable = Field37Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field37Visible_G;
                    Width = 8;
                }
                field("Field 38"; Rec."Field 38")
                {
                    CaptionClass = GetCaptionClassValue(38);
                    Editable = Field38Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field38Visible_G;
                    Width = 8;
                }
                field("Field 39"; Rec."Field 39")
                {
                    CaptionClass = GetCaptionClassValue(39);
                    Editable = Field39Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field39Visible_G;
                    Width = 8;
                }
                field("Field 40"; Rec."Field 40")
                {
                    CaptionClass = GetCaptionClassValue(40);
                    Editable = Field40Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field40Visible_G;
                    Width = 8;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Line)
            {
                Caption = 'Line';
                action("Show Keep in Stock Qty.")
                {
                    Caption = 'Show Keep in Stock Qty.';
                    ToolTip = 'Show Keep in Stock Qty.';
                    RunObject = page "BET FN Keep In Stock Qty Lt";
                    RunPageLink = "Item No." = field("Item No."),
                                  Colour = field(Colour),
                                  "Size Run" = field("Size Run"),
                                  "Location Code" = field("Location Code");
                    RunPageView = sorting("Item No.", Colour, "Location Code");
                    Image = ShowInventoryPeriods;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        DistribLineSize_LT: Record "BET FN Distribution Line Purch";
        Location_LT: Record Location;
        BranchTxt: Label 'Branch';
        PackingUnitTxt: Label 'Packing Unit';
        ProposalTxt: Label 'Proposal';
        ShopClassTxt: Label 'Shop Class';
    begin
        if Rec."Ranking Total" <> 0 then
            Rec."Ranking %" := Round((Rec.Ranking / Rec."Ranking Total") * 100, 0.01)
        else
            Rec."Ranking %" := 0;
        Descr_G := '';
        case Rec."Line Type" of
            Rec."Line Type"::Branch:
                if Location_LT.Get(Rec."Location Code") then
                    Descr_G := BranchTxt + ' ' + Location_LT.Code
                else
                    Descr_G := Rec."Location Code";
            Rec."Line Type"::Size, Rec."Line Type"::Blank:
                Descr_G := '';
            Rec."Line Type"::Proposal:
                Descr_G := ProposalTxt + ' ' + Format(Rec."Qty. Proposal");
            Rec."Line Type"::Lot:
                Descr_G := PackingUnitTxt;
            Rec."Line Type"::"Shop Class Proposal":
                Descr_G := ShopClassTxt + ' ' + Rec."Shop Class Code" + ' ' + ProposalTxt;
            else
                Descr_G := Format(Rec."Line Type");
        end;

        DistribLineSize_LT.Reset();
        DistribLineSize_LT.SetRange("Allocation Type", Rec."Allocation Type");
        DistribLineSize_LT.SetRange("Distribution No.", Rec."Distribution No.");
        DistribLineSize_LT.SetRange("Line Type", DistribLineSize_LT."Line Type"::Size);
        DistribLineSize_LT.SetRange("Item No.", Rec."Item No.");
        DistribLineSize_LT.SetRange(Colour, Rec.Colour);
        DistribLineSize_LT.SetRange("Size Run", Rec."Size Run");
        DistribLineSize_LT.SetRange("Attached to", Rec."Attached to");
        if DistribLineSize_LT.Find('-') then
            ShowSize(DistribLineSize_LT);

        DirectShipVisible_G := Rec."Allocation Type" = Rec."Allocation Type"::Purchase;
        Rec.SetCurrentKey("Distribution No.", Rec."Line No.");  //wg. automatischer Spaltensortierung
        if not VisibilityProcessed_G then
            DisplaySizes();
        GetDistributionRecRef();
        SetFieldsEditable();
        FieldsOnFormat();
    end;

    trigger OnInit()
    begin
        FieldEditable_G := true;
        RankingColumnEditable := true;
        ProposalColumnEditable := true;
        PackingUnitsColumnVisible := true;
        RankingColumnVisible := true;
        NosOfProposalColumnVisible := true;
        ProposalColumnVisible := true;
        ShopClassVisibile := true;
        LotVisible_G := false;
    end;

    trigger OnOpenPage()
    begin
        Rec.FilterGroup(2);
        Rec.SetFilter("Line Type", '<>' + Format(Rec."Line Type"::Size));
        Rec.FilterGroup(0);
    end;

    var
        DistributionLine_GRR: RecordRef;
        DirectShipVisible_G: Boolean;
        Field1Editable_G: Boolean;
        Field1Visible_G: Boolean;
        Field2Editable_G: Boolean;
        Field2Visible_G: Boolean;
        Field3Editable_G: Boolean;
        Field3Visible_G: Boolean;
        Field4Editable_G: Boolean;
        Field4Visible_G: Boolean;
        Field5Editable_G: Boolean;
        Field5Visible_G: Boolean;
        Field6Editable_G: Boolean;
        Field6Visible_G: Boolean;
        Field7Editable_G: Boolean;
        Field7Visible_G: Boolean;
        Field8Editable_G: Boolean;
        Field8Visible_G: Boolean;
        Field9Editable_G: Boolean;
        Field9Visible_G: Boolean;
        Field10Editable_G: Boolean;
        Field10Visible_G: Boolean;
        Field11Editable_G: Boolean;
        Field11Visible_G: Boolean;
        Field12Editable_G: Boolean;
        Field12Visible_G: Boolean;
        Field13Editable_G: Boolean;
        Field13Visible_G: Boolean;
        Field14Editable_G: Boolean;
        Field14Visible_G: Boolean;
        Field15Editable_G: Boolean;
        Field15Visible_G: Boolean;
        Field16Editable_G: Boolean;
        Field16Visible_G: Boolean;
        Field17Editable_G: Boolean;
        Field17Visible_G: Boolean;
        Field18Editable_G: Boolean;
        Field18Visible_G: Boolean;
        Field19Editable_G: Boolean;
        Field19Visible_G: Boolean;
        Field20Editable_G: Boolean;
        Field20Visible_G: Boolean;
        Field21Editable_G: Boolean;
        Field21Visible_G: Boolean;
        Field22Editable_G: Boolean;
        Field22Visible_G: Boolean;
        Field23Editable_G: Boolean;
        Field23Visible_G: Boolean;
        Field24Editable_G: Boolean;
        Field24Visible_G: Boolean;
        Field25Editable_G: Boolean;
        Field25Visible_G: Boolean;
        Field26Editable_G: Boolean;
        Field26Visible_G: Boolean;
        Field27Editable_G: Boolean;
        Field27Visible_G: Boolean;
        Field28Editable_G: Boolean;
        Field28Visible_G: Boolean;
        Field29Editable_G: Boolean;
        Field29Visible_G: Boolean;
        Field30Editable_G: Boolean;
        Field30Visible_G: Boolean;
        Field31Editable_G: Boolean;
        Field31Visible_G: Boolean;
        Field32Editable_G: Boolean;
        Field32Visible_G: Boolean;
        Field33Editable_G: Boolean;
        Field33Visible_G: Boolean;
        Field34Editable_G: Boolean;
        Field34Visible_G: Boolean;
        Field35Editable_G: Boolean;
        Field35Visible_G: Boolean;
        Field36Editable_G: Boolean;
        Field36Visible_G: Boolean;
        Field37Editable_G: Boolean;
        Field37Visible_G: Boolean;
        Field38Editable_G: Boolean;
        Field38Visible_G: Boolean;
        Field39Editable_G: Boolean;
        Field39Visible_G: Boolean;
        Field40Editable_G: Boolean;
        Field40Visible_G: Boolean;
        FieldEditable_G: Boolean;
        FieldEmphasize_G: Boolean;
        LotVisible_G: Boolean;
        NosOfProposalColumnVisible: Boolean;
        PackingUnitsColumnVisible: Boolean;
        ProposalColumnEditable: Boolean;
        ProposalColumnVisible: Boolean;
        "Ranking%ColumnVisible": Boolean;
        RankingColumnEditable: Boolean;
        RankingColumnVisible: Boolean;
        ShopClassVisibile: Boolean;
        VisibilityProcessed_G: Boolean;
        SizeCaption_G: array[40] of Code[30];
        Descr_G: Text[80];

    /// <summary>
    /// SetColumnVisible.
    /// </summary>
    /// <param name="TypeOfDistribution_P">Option Proposal,"Packing Unit",Ranking,"Shop Class".</param>
    procedure SetColumnVisible(TypeOfDistribution_P: Option Proposal,"Packing Unit",Ranking,"Shop Class")
    begin
        case TypeOfDistribution_P of
            TypeOfDistribution_P::Proposal:
                begin
                    ProposalColumnVisible := true;
                    NosOfProposalColumnVisible := true;
                    RankingColumnVisible := false;
                    "Ranking%ColumnVisible" := false;
                    PackingUnitsColumnVisible := false;
                    ShopClassVisibile := false;
                end;
            TypeOfDistribution_P::"Packing Unit":
                begin
                    ProposalColumnVisible := false;
                    NosOfProposalColumnVisible := false;
                    RankingColumnVisible := false;
                    "Ranking%ColumnVisible" := false;
                    PackingUnitsColumnVisible := true;
                    ShopClassVisibile := false;
                end;
            TypeOfDistribution_P::Ranking:
                begin
                    ProposalColumnVisible := false;
                    NosOfProposalColumnVisible := false;
                    RankingColumnVisible := true;
                    "Ranking%ColumnVisible" := false;
                    PackingUnitsColumnVisible := false;
                    ShopClassVisibile := false;
                end;
            TypeOfDistribution_P::"Shop Class":
                begin
                    ProposalColumnVisible := false;
                    NosOfProposalColumnVisible := false;
                    RankingColumnVisible := false;
                    "Ranking%ColumnVisible" := false;
                    PackingUnitsColumnVisible := false;
                    ShopClassVisibile := true;
                end;
        end;
    end;

    /// <summary>
    /// ShowSize.
    /// </summary>
    /// <param name="SizeRunLine_PT">Record "BET FN Distribution Line Purch".</param>
    procedure ShowSize(SizeRunLine_PT: Record "BET FN Distribution Line Purch")
    begin
        Clear(SizeCaption_G);
        // SizeCaption_G[1] := '11,' + SizeRunLine_PT."Size Run" + ',' + '1' + ',' + SizeRunLine_PT."Field 1";
        SizeCaption_G[1] := SizeRunLine_PT."Field 1";
        SizeCaption_G[2] := SizeRunLine_PT."Field 2";
        SizeCaption_G[3] := SizeRunLine_PT."Field 3";
        SizeCaption_G[4] := SizeRunLine_PT."Field 4";
        SizeCaption_G[5] := SizeRunLine_PT."Field 5";
        SizeCaption_G[6] := SizeRunLine_PT."Field 6";
        SizeCaption_G[7] := SizeRunLine_PT."Field 7";
        SizeCaption_G[8] := SizeRunLine_PT."Field 8";
        SizeCaption_G[9] := SizeRunLine_PT."Field 9";
        SizeCaption_G[10] := SizeRunLine_PT."Field 10";
        SizeCaption_G[11] := SizeRunLine_PT."Field 11";
        SizeCaption_G[12] := SizeRunLine_PT."Field 12";
        SizeCaption_G[13] := SizeRunLine_PT."Field 13";
        SizeCaption_G[14] := SizeRunLine_PT."Field 14";
        SizeCaption_G[15] := SizeRunLine_PT."Field 15";
        SizeCaption_G[16] := SizeRunLine_PT."Field 16";
        SizeCaption_G[17] := SizeRunLine_PT."Field 17";
        SizeCaption_G[18] := SizeRunLine_PT."Field 18";
        SizeCaption_G[19] := SizeRunLine_PT."Field 19";
        SizeCaption_G[20] := SizeRunLine_PT."Field 20";
        SizeCaption_G[21] := SizeRunLine_PT."Field 21";
        SizeCaption_G[22] := SizeRunLine_PT."Field 22";
        SizeCaption_G[23] := SizeRunLine_PT."Field 23";
        SizeCaption_G[24] := SizeRunLine_PT."Field 24";
        SizeCaption_G[25] := SizeRunLine_PT."Field 25";
        SizeCaption_G[26] := SizeRunLine_PT."Field 26";
        SizeCaption_G[27] := SizeRunLine_PT."Field 27";
        SizeCaption_G[28] := SizeRunLine_PT."Field 28";
        SizeCaption_G[29] := SizeRunLine_PT."Field 29";
        SizeCaption_G[30] := SizeRunLine_PT."Field 30";
        SizeCaption_G[31] := SizeRunLine_PT."Field 31";
        SizeCaption_G[32] := SizeRunLine_PT."Field 32";
        SizeCaption_G[33] := SizeRunLine_PT."Field 33";
        SizeCaption_G[34] := SizeRunLine_PT."Field 34";
        SizeCaption_G[35] := SizeRunLine_PT."Field 35";
        SizeCaption_G[36] := SizeRunLine_PT."Field 36";
        SizeCaption_G[37] := SizeRunLine_PT."Field 37";
        SizeCaption_G[38] := SizeRunLine_PT."Field 38";
        SizeCaption_G[39] := SizeRunLine_PT."Field 39";
        SizeCaption_G[40] := SizeRunLine_PT."Field 40";
    end;

    local procedure SetFieldsEditable()
    var
        Editable_L: Boolean;
    begin
        Editable_L :=
          not (Rec."Line Type" in [Rec."Line Type"::Size, Rec."Line Type"::Inventory, Rec."Line Type"::Rest, Rec."Line Type"::Blank, Rec."Line Type"::Hold, Rec."Line Type"::Distribute]);

        ProposalColumnEditable := Editable_L;
        RankingColumnEditable := Editable_L;
        FieldEditable_G := Editable_L;
        Field1Editable_G := CheckFieldEditable(Rec.FieldNo("Field 1")) and Editable_L;
        Field2Editable_G := CheckFieldEditable(Rec.FieldNo("Field 2")) and Editable_L;
        Field3Editable_G := CheckFieldEditable(Rec.FieldNo("Field 3")) and Editable_L;
        Field4Editable_G := CheckFieldEditable(Rec.FieldNo("Field 4")) and Editable_L;
        Field5Editable_G := CheckFieldEditable(Rec.FieldNo("Field 5")) and Editable_L;
        Field6Editable_G := CheckFieldEditable(Rec.FieldNo("Field 6")) and Editable_L;
        Field7Editable_G := CheckFieldEditable(Rec.FieldNo("Field 7")) and Editable_L;
        Field8Editable_G := CheckFieldEditable(Rec.FieldNo("Field 8")) and Editable_L;
        Field9Editable_G := CheckFieldEditable(Rec.FieldNo("Field 9")) and Editable_L;
        Field10Editable_G := CheckFieldEditable(Rec.FieldNo("Field 10")) and Editable_L;
        Field11Editable_G := CheckFieldEditable(Rec.FieldNo("Field 11")) and Editable_L;
        Field12Editable_G := CheckFieldEditable(Rec.FieldNo("Field 12")) and Editable_L;
        Field13Editable_G := CheckFieldEditable(Rec.FieldNo("Field 13")) and Editable_L;
        Field14Editable_G := CheckFieldEditable(Rec.FieldNo("Field 14")) and Editable_L;
        Field15Editable_G := CheckFieldEditable(Rec.FieldNo("Field 15")) and Editable_L;
        Field16Editable_G := CheckFieldEditable(Rec.FieldNo("Field 16")) and Editable_L;
        Field17Editable_G := CheckFieldEditable(Rec.FieldNo("Field 17")) and Editable_L;
        Field18Editable_G := CheckFieldEditable(Rec.FieldNo("Field 18")) and Editable_L;
        Field19Editable_G := CheckFieldEditable(Rec.FieldNo("Field 19")) and Editable_L;
        Field20Editable_G := CheckFieldEditable(Rec.FieldNo("Field 20")) and Editable_L;
        Field21Editable_G := CheckFieldEditable(Rec.FieldNo("Field 21")) and Editable_L;
        Field22Editable_G := CheckFieldEditable(Rec.FieldNo("Field 22")) and Editable_L;
        Field23Editable_G := CheckFieldEditable(Rec.FieldNo("Field 23")) and Editable_L;
        Field24Editable_G := CheckFieldEditable(Rec.FieldNo("Field 24")) and Editable_L;
        Field25Editable_G := CheckFieldEditable(Rec.FieldNo("Field 25")) and Editable_L;
        Field26Editable_G := CheckFieldEditable(Rec.FieldNo("Field 26")) and Editable_L;
        Field27Editable_G := CheckFieldEditable(Rec.FieldNo("Field 27")) and Editable_L;
        Field28Editable_G := CheckFieldEditable(Rec.FieldNo("Field 28")) and Editable_L;
        Field29Editable_G := CheckFieldEditable(Rec.FieldNo("Field 29")) and Editable_L;
        Field30Editable_G := CheckFieldEditable(Rec.FieldNo("Field 30")) and Editable_L;
        Field31Editable_G := CheckFieldEditable(Rec.FieldNo("Field 31")) and Editable_L;
        Field32Editable_G := CheckFieldEditable(Rec.FieldNo("Field 32")) and Editable_L;
        Field33Editable_G := CheckFieldEditable(Rec.FieldNo("Field 33")) and Editable_L;
        Field34Editable_G := CheckFieldEditable(Rec.FieldNo("Field 34")) and Editable_L;
        Field35Editable_G := CheckFieldEditable(Rec.FieldNo("Field 35")) and Editable_L;
        Field36Editable_G := CheckFieldEditable(Rec.FieldNo("Field 36")) and Editable_L;
        Field37Editable_G := CheckFieldEditable(Rec.FieldNo("Field 37")) and Editable_L;
        Field38Editable_G := CheckFieldEditable(Rec.FieldNo("Field 38")) and Editable_L;
        Field39Editable_G := CheckFieldEditable(Rec.FieldNo("Field 39")) and Editable_L;
        Field40Editable_G := CheckFieldEditable(Rec.FieldNo("Field 40")) and Editable_L;
    end;

    local procedure FieldsOnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then
            FieldEmphasize_G := true
        else
            FieldEmphasize_G := false;
    end;

    /// <summary>
    /// FieldsOnAfterValidate.
    /// </summary>
    [Obsolete('#32763 remove currpage.update, there will be no public replacement', '25.0')]
    procedure FieldsOnAfterValidate()
    begin
        CurrPage.Update(true);
    end;

    /// <summary>
    /// GetCaptionClassValue.
    /// </summary>
    /// <param name="FieldNo_P">Integer.</param>
    /// <returns>Return value of type Text.</returns>
    procedure GetCaptionClassValue(FieldNo_P: Integer): Text
    begin
        if SizeCaption_G[FieldNo_P] = '' then
            exit(' ')
        else
            exit(SizeCaption_G[FieldNo_P]);
    end;

    local procedure CheckFieldEditable(FieldNo_P: Integer): Boolean
    var
        Value_L: Code[10];
        Qty_L: Decimal;
    begin
        if Rec."Attached to" = 0 then
            exit(false);

        Value_L := Format(DistributionLine_GRR.Field(FieldNo_P));
        if Value_L = '' then
            exit(false);

        if Evaluate(Qty_L, Value_L) and (Qty_L > 0) then
            exit(true);
    end;

    local procedure GetDistributionRecRef()
    var
        DistributionLinePurchase_LT: Record "BET FN Distribution Line Purch";
    begin
        if Rec."Attached to" <> 0 then begin
            DistributionLinePurchase_LT.Reset();
            DistributionLinePurchase_LT.SetCurrentKey("Allocation Type", "Distribution No.", "Line Type", "Line No.");
            DistributionLinePurchase_LT.SetRange("Allocation Type", Rec."Allocation Type");
            DistributionLinePurchase_LT.SetRange("Distribution No.", Rec."Distribution No.");
            DistributionLinePurchase_LT.SetRange("Attached to", Rec."Attached to");
            DistributionLinePurchase_LT.SetRange("Line Type", DistributionLinePurchase_LT."Line Type"::Distribute);
            DistributionLinePurchase_LT.FindFirst();
            DistributionLine_GRR.GetTable(DistributionLinePurchase_LT);
        end;
    end;

    /// <summary>
    /// DisplaySizes.
    /// </summary>
    procedure DisplaySizes()
    var
        IntegerBuffer_L: Integer;
    begin
        IntegerBuffer_L := GetMaxSizeRange();

        //QuantityTotalVisible_G := IntegerBuffer_L > 1;
        Field1Visible_G := IntegerBuffer_L > 0;
        Field2Visible_G := IntegerBuffer_L > 1;
        Field3Visible_G := IntegerBuffer_L > 2;
        Field4Visible_G := IntegerBuffer_L > 3;
        Field5Visible_G := IntegerBuffer_L > 4;
        Field6Visible_G := IntegerBuffer_L > 5;
        Field7Visible_G := IntegerBuffer_L > 6;
        Field8Visible_G := IntegerBuffer_L > 7;
        Field9Visible_G := IntegerBuffer_L > 8;
        Field10Visible_G := IntegerBuffer_L > 9;
        Field11Visible_G := IntegerBuffer_L > 10;
        Field12Visible_G := IntegerBuffer_L > 11;
        Field13Visible_G := IntegerBuffer_L > 12;
        Field14Visible_G := IntegerBuffer_L > 13;
        Field15Visible_G := IntegerBuffer_L > 14;
        Field16Visible_G := IntegerBuffer_L > 15;
        Field17Visible_G := IntegerBuffer_L > 16;
        Field18Visible_G := IntegerBuffer_L > 17;
        Field19Visible_G := IntegerBuffer_L > 18;
        Field20Visible_G := IntegerBuffer_L > 19;
        Field21Visible_G := IntegerBuffer_L > 20;
        Field22Visible_G := IntegerBuffer_L > 21;
        Field23Visible_G := IntegerBuffer_L > 22;
        Field24Visible_G := IntegerBuffer_L > 23;
        Field25Visible_G := IntegerBuffer_L > 24;
        Field26Visible_G := IntegerBuffer_L > 25;
        Field27Visible_G := IntegerBuffer_L > 26;
        Field28Visible_G := IntegerBuffer_L > 27;
        Field29Visible_G := IntegerBuffer_L > 28;
        Field30Visible_G := IntegerBuffer_L > 29;
        Field31Visible_G := IntegerBuffer_L > 30;
        Field32Visible_G := IntegerBuffer_L > 31;
        Field33Visible_G := IntegerBuffer_L > 32;
        Field34Visible_G := IntegerBuffer_L > 33;
        Field35Visible_G := IntegerBuffer_L > 34;
        Field36Visible_G := IntegerBuffer_L > 35;
        Field37Visible_G := IntegerBuffer_L > 36;
        Field38Visible_G := IntegerBuffer_L > 37;
        Field39Visible_G := IntegerBuffer_L > 38;
        Field40Visible_G := IntegerBuffer_L > 39;

        VisibilityProcessed_G := true;
    end;

    local procedure GetMaxSizeRange() Max_R: Integer
    var
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        IntegerBuffer_L: Integer;
    begin
        SizeRunsAssigned_LT.Reset();
        SizeRunsAssigned_LT.SetRange("Item No.", Rec."Item No.");
        if SizeRunsAssigned_LT.FindSet(false) then
            repeat
                SizesAssigned_LT.Reset();
                SizesAssigned_LT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                IntegerBuffer_L := SizesAssigned_LT.Count();
                if IntegerBuffer_L > Max_R then
                    Max_R := IntegerBuffer_L;
            until SizeRunsAssigned_LT.Next() = 0;
    end;
}

