/// <summary>
/// [wholesale-availability]
/// Modules: 
/// </summary>
page 5079308 "BET FN Whole Sale Avail Subp"
{
    // beterna ROP 12.06.18 - #1141, Field 21..40
    // beterna CLI 18.11.2018 Größe 21..40

    Caption = 'Availability';
    Editable = false;
    PageType = ListPart;
    SourceTable = "BET FN Whole Sale Availability";

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                ShowCaption = false;
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Width = 6;
                }
                field("Source Document Type"; Rec."Source Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document Type.';
                    Visible = false;
                }
                field(SourceDocumentNo; Rec."Source Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document No.';
                    Visible = SourceDocumentNoVisible;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Visible = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Visible = false;
                }
                field("Line Type"; Rec."Line Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Type.';
                    Visible = false;
                }
                field(DatumSpalte; Rec.Date)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Date.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = DatumSpalteEmphasize;
                    Visible = DatumSpalteVisible;
                }
                field(VonDatumSpalte; Rec."Start Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Start Date.';
                    Editable = false;
                    Visible = VonDatumSpalteVisible;
                }
                field(BisDatumSpalte; Rec."End Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the End Date.';
                    Editable = false;
                    Visible = BisDatumSpalteVisible;
                }
                field(KWAngabe; Week_G)
                {
                    ApplicationArea = All;
                    Caption = 'Calendar Week';
                    Tooltip = 'Specifies the Calendar Week.';
                    Style = Strong;
                    StyleExpr = KWAngabeEmphasize;
                    Visible = KWAngabeVisible;
                    Width = 5;
                }
                field(DestinationNo; Rec."Destination No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Destination No.';
                    Visible = DestinationNoVisible;
                }
                field(Text; Rec.Text)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Text.';
                    Editable = false;
                }
                field("<Line Type2>"; Rec."Line Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Type.';
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                    Visible = false;
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Quantity.';
                    BlankZero = true;
                    Width = 8;
                }
                field("Field 1"; Rec."Field 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 1.';
                    CaptionClass = GetCaptionClassValue(1);
                    Width = 5;
                }
                field("Field 2"; Rec."Field 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 2.';
                    CaptionClass = GetCaptionClassValue(2);
                    Width = 5;
                }
                field("Field 3"; Rec."Field 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 3.';
                    CaptionClass = GetCaptionClassValue(3);
                    Width = 5;
                }
                field("Field 4"; Rec."Field 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 4.';
                    CaptionClass = GetCaptionClassValue(4);
                    Width = 5;
                }
                field("Field 5"; Rec."Field 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 5.';
                    CaptionClass = GetCaptionClassValue(5);
                    Width = 5;
                }
                field("Field 6"; Rec."Field 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 6.';
                    CaptionClass = GetCaptionClassValue(6);
                    Width = 5;
                }
                field("Field 7"; Rec."Field 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 7.';
                    CaptionClass = GetCaptionClassValue(7);
                    Width = 5;
                }
                field("Field 8"; Rec."Field 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 8.';
                    CaptionClass = GetCaptionClassValue(8);
                    Width = 5;
                }
                field("Field 9"; Rec."Field 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 9.';
                    CaptionClass = GetCaptionClassValue(9);
                    Width = 5;
                }
                field("Field 10"; Rec."Field 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 10.';
                    CaptionClass = GetCaptionClassValue(10);
                    Width = 5;
                }
                field("Field 11"; Rec."Field 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 11.';
                    CaptionClass = GetCaptionClassValue(11);
                    Width = 5;
                }
                field("Field 12"; Rec."Field 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 12.';
                    CaptionClass = GetCaptionClassValue(12);
                    Width = 5;
                }
                field("Field 13"; Rec."Field 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 13.';
                    CaptionClass = GetCaptionClassValue(13);
                    Width = 5;
                }
                field("Field 14"; Rec."Field 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 14.';
                    CaptionClass = GetCaptionClassValue(14);
                    Width = 5;
                }
                field("Field 15"; Rec."Field 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 15.';
                    CaptionClass = GetCaptionClassValue(15);
                    Width = 5;
                }
                field("Field 16"; Rec."Field 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 16.';
                    CaptionClass = GetCaptionClassValue(16);
                }
                field("Field 17"; Rec."Field 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 17.';
                    CaptionClass = GetCaptionClassValue(17);
                }
                field("Field 18"; Rec."Field 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 18.';
                    CaptionClass = GetCaptionClassValue(18);
                    Width = 5;
                }
                field("Field 19"; Rec."Field 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 19.';
                    CaptionClass = GetCaptionClassValue(19);
                    Width = 5;
                }
                field("Field 20"; Rec."Field 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 20.';
                    CaptionClass = GetCaptionClassValue(20);
                    Width = 5;
                }
                field("Field 21"; Rec."Field 21")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 21.';
                    CaptionClass = GetCaptionClassValue(21);
                    Width = 5;
                }
                field("Field 22"; Rec."Field 22")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 22.';
                    CaptionClass = GetCaptionClassValue(22);
                    Width = 5;
                }
                field("Field 23"; Rec."Field 23")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 23.';
                    CaptionClass = GetCaptionClassValue(23);
                    Width = 5;
                }
                field("Field 24"; Rec."Field 24")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 24.';
                    CaptionClass = GetCaptionClassValue(24);
                    Width = 5;
                }
                field("Field 25"; Rec."Field 25")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 25.';
                    CaptionClass = GetCaptionClassValue(25);
                    Width = 5;
                }
                field("Field 26"; Rec."Field 26")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 26.';
                    CaptionClass = GetCaptionClassValue(26);
                    Width = 5;
                }
                field("Field 27"; Rec."Field 27")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 27.';
                    CaptionClass = GetCaptionClassValue(27);
                    Width = 5;
                }
                field("Field 28"; Rec."Field 28")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 28.';
                    CaptionClass = GetCaptionClassValue(28);
                    Width = 5;
                }
                field("Field 29"; Rec."Field 29")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 29.';
                    CaptionClass = GetCaptionClassValue(29);
                    Width = 5;
                }
                field("Field 30"; Rec."Field 30")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 30.';
                    CaptionClass = GetCaptionClassValue(30);
                    Width = 5;
                }
                field("Field 31"; Rec."Field 31")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 31.';
                    CaptionClass = GetCaptionClassValue(31);
                    Width = 5;
                }
                field("Field 32"; Rec."Field 32")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 32.';
                    CaptionClass = GetCaptionClassValue(32);
                    Width = 5;
                }
                field("Field 33"; Rec."Field 33")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 33.';
                    CaptionClass = GetCaptionClassValue(33);
                    Width = 5;
                }
                field("Field 34"; Rec."Field 34")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 34.';
                    CaptionClass = GetCaptionClassValue(34);
                    Width = 5;
                }
                field("Field 35"; Rec."Field 35")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 35.';
                    CaptionClass = GetCaptionClassValue(35);
                    Width = 5;
                }
                field("Field 36"; Rec."Field 36")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 36.';
                    CaptionClass = GetCaptionClassValue(36);
                }
                field("Field 37"; Rec."Field 37")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 37.';
                    CaptionClass = GetCaptionClassValue(37);
                }
                field("Field 38"; Rec."Field 38")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 38.';
                    CaptionClass = GetCaptionClassValue(38);
                    Width = 5;
                }
                field("Field 39"; Rec."Field 39")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 39.';
                    CaptionClass = GetCaptionClassValue(39);
                    Width = 5;
                }
                field("Field 40"; Rec."Field 40")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 40.';
                    CaptionClass = GetCaptionClassValue(40);
                    Width = 5;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Document Open")
            {
                ApplicationArea = All;
                Caption = 'Document Open';
                Tooltip = 'Open Document';
                Image = Document;
                Promoted = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    SalesHeader_LT: Record "Sales Header";
                    SalesLine_LT: Record "Sales Line";
                    PurchaseLine_LT: Record "Purchase Line";
                    PurchaseHeader_LT: Record "Purchase Header";
                    FashionSalesOrder_LP: Page "Sales Order";
                    FashionPurchaseOrder_LP: Page "Purchase Order";
                    SalesLines_LP: Page "Sales Lines";
                    PurchaseLines_LP: Page "Purchase Lines";
                begin
                    //BEDAV bg SF 13.04.15...
                    case Rec."Line Type" of
                        Rec."Line Type"::Order:
                            if Rec."Source Document No." <> '' then begin
                                Clear(FashionSalesOrder_LP);
                                SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, Rec."Source Document No.");
                                FashionSalesOrder_LP.SetRecord(SalesHeader_LT);
                                FashionSalesOrder_LP.RunModal();
                            end else begin
                                SalesLine_LT.Reset();
                                SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
                                SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                                SalesLine_LT.SetRange("No.", Rec."Item No.");
                                SalesLine_LT.SetRange("BET FN Colour", Rec.Colour);
                                SalesLine_LT.SetFilter("Outstanding Quantity", '>%1', 0);
                                SalesLines_LP.SetTableView(SalesLine_LT);
                                SalesLines_LP.RunModal();
                            end;
                        Rec."Line Type"::PurchOrder:
                            if Rec."Source Document No." <> '' then begin
                                Clear(FashionPurchaseOrder_LP);
                                PurchaseHeader_LT.Get(PurchaseHeader_LT."Document Type"::Order, Rec."Source Document No.");
                                FashionPurchaseOrder_LP.SetRecord(PurchaseHeader_LT);
                                FashionPurchaseOrder_LP.RunModal();
                            end else begin
                                PurchaseLine_LT.Reset();
                                PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
                                PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
                                PurchaseLine_LT.SetRange("No.", Rec."Item No.");
                                PurchaseLine_LT.SetRange("BET FN Colour", Rec.Colour);
                                PurchaseLine_LT.SetFilter("Outstanding Quantity", '>%1', 0);
                                PurchaseLines_LP.SetTableView(PurchaseLine_LT);
                                PurchaseLines_LP.RunModal();
                            end;
                    end;
                    //...BEDAV bg SF 13.04.15
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        Matrix_GT.Reset();
        Matrix_GT.SetRange("Source Type", Matrix_GT."Source Type"::"Master Record");
        Matrix_GT.SetRange("User ID", UserId());
        Matrix_GT.SetRange("Item No.", Rec."Item No.");
        Matrix_GT.SetRange(Colour, Rec.Colour);
        Matrix_GT.SetRange("Size Run", Rec."Size Run");
        Matrix_GT.SetRange("Line Type", Rec."Line Type"::Size);
        if Matrix_GT.Find('-') then
            ShowSize(Matrix_GT)
        else
            Clear(SizeCaption_G);
    end;

    trigger OnAfterGetRecord()
    begin
        if Rec.Date = 0D then
            Week_G := ''
        else
            Week_G := CurrentWeekLbl + ' ' + Format(Date2DWY(Rec.Date, 2));
        DateOnFormat();
        WeekGOnFormat();
    end;

    trigger OnInit()
    begin
        DestinationNoVisible := true;
        SourceDocumentNoVisible := true;
        KWAngabeVisible := true;
        DatumSpalteVisible := true;
    end;

    var
        Matrix_GT: Record "BET FN Whole Sale Availability";
        Week_G: Text[30];
        SizeCaption_G: array[40] of Text[30];
        CurrentWeekLbl: Label 'CW';
        [InDataSet]
        DatumSpalteEmphasize: Boolean;
        [InDataSet]
        KWAngabeEmphasize: Boolean;
        [InDataSet]
        DatumSpalteVisible: Boolean;
        [InDataSet]
        VonDatumSpalteVisible: Boolean;
        [InDataSet]
        BisDatumSpalteVisible: Boolean;
        [InDataSet]
        KWAngabeVisible: Boolean;
        [InDataSet]
        SourceDocumentNoVisible: Boolean;
        [InDataSet]
        DestinationNoVisible: Boolean;

    [Scope('OnPrem')]
    procedure ShowSize(SizeRunLine_PT: Record "BET FN Whole Sale Availability")
    begin
        Clear(SizeCaption_G);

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
        // beterna CLI 18.11.2018...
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
        // ...beterna CLI 18.11.2018
    end;

    [Scope('OnPrem')]
    procedure ShowColumn(Type_P: Option Inventory,Availability,TheoInventory,SalesOrder)
    begin
        case Type_P of
            Type_P::Inventory:
                begin
                    DatumSpalteVisible := false;
                    VonDatumSpalteVisible := false;
                    BisDatumSpalteVisible := false;
                    KWAngabeVisible := false;
                    SourceDocumentNoVisible := false;
                    DestinationNoVisible := false;
                end;
            Type_P::Availability:
                begin
                    DatumSpalteVisible := true;
                    VonDatumSpalteVisible := true;
                    BisDatumSpalteVisible := true;
                    KWAngabeVisible := true;
                    SourceDocumentNoVisible := false;
                    DestinationNoVisible := false;
                end;
            Type_P::TheoInventory:
                begin
                    DatumSpalteVisible := true;
                    VonDatumSpalteVisible := true;
                    BisDatumSpalteVisible := true;
                    KWAngabeVisible := true;
                    SourceDocumentNoVisible := false;
                    DestinationNoVisible := false;
                end;
            Type_P::SalesOrder:
                begin
                    DatumSpalteVisible := true;
                    VonDatumSpalteVisible := false;
                    BisDatumSpalteVisible := false;
                    KWAngabeVisible := true;
                    SourceDocumentNoVisible := true;
                    DestinationNoVisible := true;
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure GetCaptionClassValue(FieldNo_P: Integer): Text[30]
    begin
        if SizeCaption_G[FieldNo_P] = '' then
            exit(' ')
        else
            exit(SizeCaption_G[FieldNo_P]);
    end;

    local procedure DateOnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Order then
            DatumSpalteEmphasize := true
        else
            DatumSpalteEmphasize := false;
    end;

    local procedure WeekGOnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Order then
            KWAngabeEmphasize := true
        else
            KWAngabeEmphasize := false;
    end;
}

