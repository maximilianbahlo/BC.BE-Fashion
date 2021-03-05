/// <summary>
/// [item-distribution-purchase]
/// Modules: 
/// </summary>
page 5079311 "BET FN Item Distribution Lines"
{
    // BEDAV USC 01.07.14 Variablen und Quellcode optimiert

    AutoSplitKey = true;
    Caption = 'Lines';
    DataCaptionFields = "Allocation Type", "Distribution No.";
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    RefreshOnActivate = true;
    SourceTable = "BET FN Distribution Line Purch";
    SourceTableView = SORTING("Allocation Type", "Distribution No.", "Line No.", "Line Type");

    layout
    {
        area(content)
        {
            repeater(Control5079251)
            {
                ShowCaption = false;
                field("Allocation Type"; Rec."Allocation Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Allocation Type.';
                    Visible = false;
                }
                field("Distribution No."; Rec."Distribution No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Distribution No.';
                    Visible = false;
                }
                field("Line Type"; Rec."Line Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Type.';
                    Visible = false;
                }
                field(Bezeichnung; Descr_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Caption = 'Description';
                    Editable = false;
                }
                field(ProposalColumn; Rec."Qty. Proposal")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the quantity proposal.';
                    Editable = ProposalColumnEditable;
                    Visible = ProposalColumnVisible;

                    trigger OnValidate()
                    begin
                        QtyProposalOnAfterValidate();
                    end;
                }
                field(NosOfProposalColumn; Rec."Numbers Of Qty. Proposal")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Numbers Of quantity proposals.';
                    Visible = NosOfProposalColumnVisible;

                    trigger OnValidate()
                    begin
                        NumbersOfQtyProposalOnAfterVal();
                    end;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                    Visible = false;
                }
                field("Shop Class Code"; Rec."Shop Class Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shop Class Code.';
                    Editable = false;
                    Visible = ShopClassVisibile;
                }
                field(RankingColumn; Rec.Ranking)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ranking.';
                    DecimalPlaces = 0 : 3;
                    Editable = RankingColumnEditable;
                    Visible = RankingColumnVisible;

                    trigger OnValidate()
                    begin
                        RankingOnAfterValidate();
                    end;
                }
                field(RankingTotalColumn; Rec."Ranking Total")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ranking Total.';
                    Editable = false;
                    Visible = false;
                }
                field("Ranking%Column"; Rec."Ranking %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ranking %.';
                    Visible = "Ranking%ColumnVisible";
                }
                field(PackingUnitsColumn; Rec."Packing Units")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Packing Units.';
                    Visible = PackingUnitsColumnVisible;

                    trigger OnValidate()
                    begin
                        PackingUnitsOnAfterValidate();
                    end;
                }
                field("Lot Code"; Rec."Lot Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lot Code.';
                    Editable = false;
                    Visible = LotVisible_G;
                }
                field("Lot Quantity"; Rec."Lot Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lot Quantity.';
                    Editable = false;
                    Visible = LotVisible_G;
                }
                field("Attached to"; Rec."Attached to")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the attachment target.';
                    Visible = false;
                }
                field("Direct Shipment"; Rec."Direct Shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a direct shipment is used.';
                    Editable = FieldEditable_G AND DirectShipVisible_G;
                    Visible = DirectShipVisible_G;
                }
                field(Stored; Rec.Stored)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Stored.';
                    Visible = false;
                }
                field("Transfer Order Created"; Rec."Transfer Order Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the a transfer order was created.';
                }
                field("Purchase Order Created"; Rec."Purchase Order Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a purchase order was created.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Visible = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Visible = false;
                }
                field("Field 1"; Rec."Field 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 1.';
                    CaptionClass = GetCaptionClassValue(1);
                    Editable = Field1Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field1Visible_G;
                    Width = 8;
                }
                field("Field 2"; Rec."Field 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 2.';
                    CaptionClass = GetCaptionClassValue(2);
                    Editable = Field2Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field2Visible_G;
                    Width = 8;
                }
                field("Field 3"; Rec."Field 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 3.';
                    CaptionClass = GetCaptionClassValue(3);
                    Editable = Field3Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field3Visible_G;
                    Width = 8;
                }
                field("Field 4"; Rec."Field 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 4.';
                    CaptionClass = GetCaptionClassValue(4);
                    Editable = Field4Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field4Visible_G;
                    Width = 8;
                }
                field("Field 5"; Rec."Field 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 5.';
                    CaptionClass = GetCaptionClassValue(5);
                    Editable = Field5Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field5Visible_G;
                    Width = 8;
                }
                field("Field 6"; Rec."Field 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 6.';
                    CaptionClass = GetCaptionClassValue(6);
                    Editable = Field6Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field6Visible_G;
                    Width = 8;
                }
                field("Field 7"; Rec."Field 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 7.';
                    CaptionClass = GetCaptionClassValue(7);
                    Editable = Field7Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field7Visible_G;
                    Width = 8;
                }
                field("Field 8"; Rec."Field 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 8.';
                    CaptionClass = GetCaptionClassValue(8);
                    Editable = Field8Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field8Visible_G;
                    Width = 8;
                }
                field("Field 9"; Rec."Field 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 9.';
                    CaptionClass = GetCaptionClassValue(9);
                    Editable = Field9Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field9Visible_G;
                    Width = 8;
                }
                field("Field 10"; Rec."Field 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 10.';
                    CaptionClass = GetCaptionClassValue(10);
                    Editable = Field10Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field10Visible_G;
                    Width = 8;
                }
                field("Field 11"; Rec."Field 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 11.';
                    CaptionClass = GetCaptionClassValue(11);
                    Editable = Field11Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field11Visible_G;
                    Width = 8;
                }
                field("Field 12"; Rec."Field 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 12.';
                    CaptionClass = GetCaptionClassValue(12);
                    Editable = Field12Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field12Visible_G;
                    Width = 8;
                }
                field("Field 13"; Rec."Field 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 13.';
                    CaptionClass = GetCaptionClassValue(13);
                    Editable = Field13Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field13Visible_G;
                    Width = 8;
                }
                field("Field 14"; Rec."Field 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 14.';
                    CaptionClass = GetCaptionClassValue(14);
                    Editable = Field14Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field14Visible_G;
                    Width = 8;
                }
                field("Field 15"; Rec."Field 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 15.';
                    CaptionClass = GetCaptionClassValue(15);
                    Editable = Field15Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field15Visible_G;
                    Width = 8;
                }
                field("Field 16"; Rec."Field 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 16.';
                    CaptionClass = GetCaptionClassValue(16);
                    Editable = Field16Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field16Visible_G;
                    Width = 8;
                }
                field("Field 17"; Rec."Field 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 17.';
                    CaptionClass = GetCaptionClassValue(17);
                    Editable = Field17Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field17Visible_G;
                    Width = 8;
                }
                field("Field 18"; Rec."Field 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 18.';
                    CaptionClass = GetCaptionClassValue(18);
                    Editable = Field18Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field18Visible_G;
                    Width = 8;
                }
                field("Field 19"; Rec."Field 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 19.';
                    CaptionClass = GetCaptionClassValue(19);
                    Editable = Field19Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field19Visible_G;
                    Width = 8;
                }
                field("Field 20"; Rec."Field 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 20.';
                    CaptionClass = GetCaptionClassValue(20);
                    Editable = Field20Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field20Visible_G;
                    Width = 8;
                }
                field("Field 21"; Rec."Field 21")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 21.';
                    CaptionClass = GetCaptionClassValue(21);
                    Editable = Field21Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field21Visible_G;
                    Width = 8;
                }
                field("Field 22"; Rec."Field 22")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 22.';
                    CaptionClass = GetCaptionClassValue(22);
                    Editable = Field22Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field22Visible_G;
                    Width = 8;
                }
                field("Field 23"; Rec."Field 23")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 23.';
                    CaptionClass = GetCaptionClassValue(23);
                    Editable = Field23Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field23Visible_G;
                    Width = 8;
                }
                field("Field 24"; Rec."Field 24")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 24.';
                    CaptionClass = GetCaptionClassValue(24);
                    Editable = Field24Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field24Visible_G;
                    Width = 8;
                }
                field("Field 25"; Rec."Field 25")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 25.';
                    CaptionClass = GetCaptionClassValue(25);
                    Editable = Field25Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field25Visible_G;
                    Width = 8;
                }
                field("Field 26"; Rec."Field 26")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 26.';
                    CaptionClass = GetCaptionClassValue(26);
                    Editable = Field26Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field26Visible_G;
                    Width = 8;
                }
                field("Field 27"; Rec."Field 27")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 27.';
                    CaptionClass = GetCaptionClassValue(27);
                    Editable = Field27Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field27Visible_G;
                    Width = 8;
                }
                field("Field 28"; Rec."Field 28")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 28.';
                    CaptionClass = GetCaptionClassValue(28);
                    Editable = Field28Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field28Visible_G;
                    Width = 8;
                }
                field("Field 29"; Rec."Field 29")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 29.';
                    CaptionClass = GetCaptionClassValue(29);
                    Editable = Field29Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field29Visible_G;
                    Width = 8;
                }
                field("Field 30"; Rec."Field 30")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 30.';
                    CaptionClass = GetCaptionClassValue(30);
                    Editable = Field30Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field30Visible_G;
                    Width = 8;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(Line)
            {
                Caption = 'Line';
                action("Show Keep in Stock Qty.")
                {
                    ApplicationArea = All;
                    Caption = 'Show Keep in Stock Qty.';
                    Tooltip = 'Show Keep in Stock Qty.';
                    RunObject = Page "BET FN Keep In Stock Qty Lt";
                    RunPageLink = "Item No." = FIELD("Item No."),
                                  Colour = FIELD(Colour),
                                  "Size Run" = FIELD("Size Run"),
                                  "Location Code" = FIELD("Location Code");
                    RunPageView = SORTING("Item No.", Colour, "Location Code");
                    Image = ShowInventoryPeriods;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        Location_LT: Record Location;
        DistribLineSize_LT: Record "BET FN Distribution Line Purch";
        PackingUnitTxt: Label 'Packing Unit';
        BranchTxt: Label 'Branch';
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
                begin
                    if Location_LT.Get(Rec."Location Code") then
                        Descr_G := BranchTxt + ' ' + Location_LT.Code
                    else
                        Descr_G := Rec."Location Code";
                end;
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

        // BEDAV DAN #790 ..
        Rec.SetCurrentKey("Distribution No.", Rec."Line No.");  //wg. automatischer Spaltensortierung
        if not VisibilityProcessed_G then
            DisplaySizes();
        GetDistributionRecRef();
        // ..BEDAV DAN #790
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
        SizeCaption_G: array[30] of Code[30];
        Descr_G: Text[80];
        VisibilityProcessed_G: Boolean;
        [InDataSet]
        NosOfProposalColumnVisible: Boolean;
        [InDataSet]
        ProposalColumnVisible: Boolean;
        [InDataSet]
        RankingColumnVisible: Boolean;
        [InDataSet]
        "Ranking%ColumnVisible": Boolean;
        [InDataSet]
        PackingUnitsColumnVisible: Boolean;
        [InDataSet]
        ProposalColumnEditable: Boolean;
        [InDataSet]
        RankingColumnEditable: Boolean;
        ShopClassVisibile: Boolean;
        DirectShipVisible_G: Boolean;
        LotVisible_G: Boolean;
        [InDataSet]
        FieldEmphasize_G: Boolean;
        FieldEditable_G: Boolean;
        [InDataSet]
        Field1Editable_G: Boolean;
        [InDataSet]
        Field2Editable_G: Boolean;
        [InDataSet]
        Field3Editable_G: Boolean;
        [InDataSet]
        Field4Editable_G: Boolean;
        [InDataSet]
        Field5Editable_G: Boolean;
        [InDataSet]
        Field6Editable_G: Boolean;
        [InDataSet]
        Field7Editable_G: Boolean;
        [InDataSet]
        Field8Editable_G: Boolean;
        [InDataSet]
        Field9Editable_G: Boolean;
        [InDataSet]
        Field10Editable_G: Boolean;
        [InDataSet]
        Field11Editable_G: Boolean;
        [InDataSet]
        Field12Editable_G: Boolean;
        [InDataSet]
        Field13Editable_G: Boolean;
        [InDataSet]
        Field14Editable_G: Boolean;
        [InDataSet]
        Field15Editable_G: Boolean;
        [InDataSet]
        Field16Editable_G: Boolean;
        [InDataSet]
        Field17Editable_G: Boolean;
        [InDataSet]
        Field18Editable_G: Boolean;
        [InDataSet]
        Field19Editable_G: Boolean;
        [InDataSet]
        Field20Editable_G: Boolean;
        [InDataSet]
        Field21Editable_G: Boolean;
        [InDataSet]
        Field22Editable_G: Boolean;
        [InDataSet]
        Field23Editable_G: Boolean;
        [InDataSet]
        Field24Editable_G: Boolean;
        [InDataSet]
        Field25Editable_G: Boolean;
        [InDataSet]
        Field26Editable_G: Boolean;
        [InDataSet]
        Field27Editable_G: Boolean;
        [InDataSet]
        Field28Editable_G: Boolean;
        [InDataSet]
        Field29Editable_G: Boolean;
        [InDataSet]
        Field30Editable_G: Boolean;
        Field1Visible_G: Boolean;
        [InDataSet]
        Field2Visible_G: Boolean;
        [InDataSet]
        Field3Visible_G: Boolean;
        [InDataSet]
        Field4Visible_G: Boolean;
        [InDataSet]
        Field5Visible_G: Boolean;
        [InDataSet]
        Field6Visible_G: Boolean;
        [InDataSet]
        Field7Visible_G: Boolean;
        [InDataSet]
        Field8Visible_G: Boolean;
        [InDataSet]
        Field9Visible_G: Boolean;
        [InDataSet]
        Field10Visible_G: Boolean;
        [InDataSet]
        Field11Visible_G: Boolean;
        [InDataSet]
        Field12Visible_G: Boolean;
        [InDataSet]
        Field13Visible_G: Boolean;
        [InDataSet]
        Field14Visible_G: Boolean;
        [InDataSet]
        Field15Visible_G: Boolean;
        [InDataSet]
        Field16Visible_G: Boolean;
        [InDataSet]
        Field17Visible_G: Boolean;
        [InDataSet]
        Field18Visible_G: Boolean;
        [InDataSet]
        Field19Visible_G: Boolean;
        [InDataSet]
        Field20Visible_G: Boolean;
        [InDataSet]
        Field21Visible_G: Boolean;
        [InDataSet]
        Field22Visible_G: Boolean;
        [InDataSet]
        Field23Visible_G: Boolean;
        [InDataSet]
        Field24Visible_G: Boolean;
        [InDataSet]
        Field25Visible_G: Boolean;
        [InDataSet]
        Field26Visible_G: Boolean;
        [InDataSet]
        Field27Visible_G: Boolean;
        [InDataSet]
        Field28Visible_G: Boolean;
        [InDataSet]
        Field29Visible_G: Boolean;
        [InDataSet]
        Field30Visible_G: Boolean;

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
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

        // BEDAV DAN #790 ..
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
        // ..BEDAV DAN #790
    end;

    local procedure QtyProposalOnAfterValidate()
    begin
        CurrPage.Update(false);
    end;

    local procedure NumbersOfQtyProposalOnAfterVal()
    begin
        CurrPage.Update(false);
    end;

    local procedure RankingOnAfterValidate()
    begin
        CurrPage.Update(true);
    end;

    local procedure PackingUnitsOnAfterValidate()
    begin
        CurrPage.Update(false);
    end;

    local procedure FieldsOnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then
            FieldEmphasize_G := true
        else
            FieldEmphasize_G := false;
    end;

    [Scope('OnPrem')]
    procedure FieldsOnAfterValidate()
    begin
        CurrPage.Update(true);
    end;

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
    procedure DisplaySizes()
    var
        IntegerBuffer_L: Integer;
    begin
        //BEDAV DAN #790 erstellt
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
        if SizeRunsAssigned_LT.FindSet(false, false) then
            repeat
                SizesAssigned_LT.Reset();
                SizesAssigned_LT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                IntegerBuffer_L := SizesAssigned_LT.Count();
                if IntegerBuffer_L > Max_R then
                    Max_R := IntegerBuffer_L;
            until SizeRunsAssigned_LT.Next() = 0;
    end;
}

