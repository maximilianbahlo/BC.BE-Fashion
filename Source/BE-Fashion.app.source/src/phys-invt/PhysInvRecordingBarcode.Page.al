/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
page 5079309 "Phys. Inv. Recording Barcode"
{
    // BEDAV USC 04.11.15 Anpassung an neues Farbdatenmodell (ColourCode_G Code10 => Code35)
    // beterna CLI 24.05.19 Upgrade BC140RTM: - Variablen auf neue Objekt-IDs gesetzt

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Phys. Inv. Recording Barcode';
    PageType = Card;

    layout
    {
        area(content)
        {
            group(Control1117300029)
            {
                ShowCaption = false;
                field(JournalTemplateName; JournalTemplateName_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the JournalTemplateName.';
                    Caption = 'Journal Template Name';
                    Editable = false;
                    Visible = JournalTemplateNameVisible;
                }
                field(OrderNo; OrderNo_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OrderNo.';
                    Caption = 'Order No.';
                    Editable = false;
                    Visible = OrderNoVisible;
                }
                field(JournalBatchName; JournalBatchName_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the JournalBatchName.';
                    Caption = 'Journal Batch Name';
                    Editable = false;
                    Visible = JournalBatchNameVisible;
                }
                field(RecordingNo; RecordingNo_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RecordingNo.';
                    Caption = 'Recording No.';
                    Editable = false;
                    Visible = RecordingNoVisible;
                }
                field(LocationCode; LocationCode_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the LocationCode.';
                    Caption = 'Location Code';
                    Editable = false;
                    TableRelation = Location;
                }
                field(Protocol; ProtocolNo_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Protocol.';
                    Caption = 'Protocol No.';
                    Editable = false;
                }
                field("Area"; Shelf_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Area.';
                    Caption = 'Area';
                    Editable = false;
                }
                field("Input Type"; InputType_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Input Type.';
                    Caption = 'Document No.';
                    OptionCaption = 'Location,Shelf,Multiplicator,Barcode';
                }
                field(Input; Input_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Input.';
                    ShowCaption = false;

                    trigger OnValidate()
                    begin
                        CallProcessing();
                    end;
                }
                field("Current Multiplicator"; CurrentMultiplicator_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Current Multiplicator.';
                    Caption = 'Multiplicator';
                    DecimalPlaces = 0 : 5;
                    Editable = false;
                }
                field(Barcode; Barcode_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Barcode.';
                    Caption = 'Barcode';
                    Editable = false;
                }
                field("Item No."; ItemNo_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Caption = 'Item No.';
                    Editable = false;
                }
                field(Description; Description_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Caption = 'Description';
                    Editable = false;
                }
                field("Colour Code"; ColourCode_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                    Caption = 'Colour';
                    Editable = false;
                }
                field("Size Run Code"; SizeRunCode_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run Code.';
                    Caption = 'Size Run';
                    Editable = false;
                }
                field("Size Code"; SizeCode_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Code.';
                    Caption = 'Size';
                    Editable = false;
                }
                field("Current Quantity"; CurrentQuantity_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Current Quantity.';
                    BlankZero = true;
                    Caption = 'Current quantity';
                    DecimalPlaces = 0 : 5;
                    Editable = false;
                }
                field("Sum Quantity"; SumQuantity_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sum Quantity.';
                    BlankZero = true;
                    Caption = 'Sum quantity';
                    DecimalPlaces = 0 : 5;
                    Editable = false;
                }
                field(Counter; Counter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Counter.';
                    BlankZero = true;
                    Caption = 'Scans';
                    Editable = false;
                }
                field("Error Counter"; ErrorCounter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Counter.';
                    BlankZero = true;
                    Caption = 'Errors';
                    Editable = false;
                }
                field("Confirmed Error Counter"; ConfirmedErrorCounter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Confirmed Error Counter.';
                    BlankZero = true;
                    Caption = 'Confirmed errors';
                    Editable = false;
                }
                field("Block Until Confirmation"; BlockUntilConfirmation_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Block Until Confirmation.';
                    Caption = 'Block until confirmation';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("New count")
                {
                    ApplicationArea = All;
                    Caption = 'New count';
                    Tooltip = 'New count';
                    Image = NumberGroup;

                    trigger OnAction()
                    begin
                        CurrentQuantity_G := 0;
                        InputType_G := InputType_G::Location;
                    end;
                }
                separator(Action1117300030)
                {
                }
                action("Barcode confirmation")
                {
                    ApplicationArea = All;
                    Caption = 'Barcode confirmation';
                    Tooltip = 'Barcode confirmation';
                    Image = BarCode;

                    trigger OnAction()
                    begin
                        Input_G := ConstConfirmCode_G;
                        CallProcessing();
                    end;
                }
            }
        }
    }

    trigger OnInit()
    begin
        RecordingNoVisible := true;
        OrderNoVisible := true;
        JournalBatchNameVisible := true;
        JournalTemplateNameVisible := true;
    end;

    trigger OnOpenPage()
    begin
        CurrentMultiplicator_G := 1;
        ConstConfirmCode_G := 'Y';
        ConstNotConfirmCode_G := 'N';

        if IsRecording_G then begin
            JournalTemplateNameVisible := false;
            JournalBatchNameVisible := false;
            OrderNoVisible := true;
            RecordingNoVisible := true;
        end;

        if IsJournal_G or IsProtocol_G then begin
            JournalTemplateNameVisible := true;
            JournalBatchNameVisible := true;
            OrderNoVisible := false;
            RecordingNoVisible := false;
        end;

        InputType_G := InputType_G::Location;
    end;

    var
        JournalTemplateName_G: Code[10];
        JournalBatchName_G: Code[10];
        OrderNo_G: Code[20];
        RecordingNo_G: Integer;
        ProtocolNo_G: Code[20];
        IsRecording_G: Boolean;
        IsJournal_G: Boolean;
        IsProtocol_G: Boolean;
        LocationCode_G: Code[10];
        Input_G: Code[18];
        ItemNo_G: Code[20];
        ColourCode_G: Code[35];
        SizeRunCode_G: Code[10];
        SizeCode_G: Code[10];
        Description_G: Text[30];
        CurrentQuantity_G: Decimal;
        SumQuantity_G: Decimal;
        Counter_G: Integer;
        InputType_G: Option Location,Shelf,Multiplicator,Barcode;
        CurrentMultiplicator_G: Decimal;
        Barcode_G: Code[18];
        BarcodeFound_G: Boolean;
        ToConfirm_G: Boolean;
        Confirmed_G: Boolean;
        ConstConfirmCode_G: Code[10];
        ConstNotConfirmCode_G: Code[10];
        ErrorCounter_G: Integer;
        ConfirmedErrorCounter_G: Integer;
        BlockUntilConfirmation_G: Boolean;
        Shelf_G: Code[10];
        [InDataSet]
        JournalTemplateNameVisible: Boolean;
        [InDataSet]
        JournalBatchNameVisible: Boolean;
        [InDataSet]
        OrderNoVisible: Boolean;
        [InDataSet]
        RecordingNoVisible: Boolean;

    [Scope('OnPrem')]
    procedure CallProcessing()
    var
        ItemJournalLine_LT: Record "Item Journal Line";
        PhysInvRecordingLine_LT: Record "Phys. Invt. Record Line";
        StocktShelfProtEntry_LT: Record "Stockt. Shelf Protocol Entry";
        Location_LT: Record Location;
        PhysInvRecordingMgt_LC: Codeunit "Phys. Inventory Recording Mgt.";
        BarcodeType_L: Option Default,"Single Ident","Group Ident",EAN;
        DecimalBuffer_L: Decimal;
        BarcodeConfirmedTxt: Label 'Barcode confirmed';
        CancelTxt: Label 'Cancel';
    begin
        case InputType_G of
            InputType_G::Location:
                if Location_LT.Get(Input_G) then begin
                    LocationCode_G := Input_G;
                    InputType_G := InputType_G::Shelf;
                end;
            InputType_G::Shelf:
                begin
                    Shelf_G := Input_G;
                    InputType_G := InputType_G::Barcode;
                end;
            InputType_G::Multiplicator:
                begin
                    if Evaluate(DecimalBuffer_L, Input_G) and (DecimalBuffer_L <> 0) then
                        CurrentMultiplicator_G := DecimalBuffer_L;
                    InputType_G := InputType_G::Barcode;
                end;
            InputType_G::Barcode:
                begin
                    Input_G := DelChr(Input_G, '<', '0');
                    if (LocationCode_G <> '') and (not IsProtocol_G or (Shelf_G <> '')) then begin
                        if ToConfirm_G and (Input_G = ConstConfirmCode_G) then begin
                            Confirmed_G := true;
                            ConfirmedErrorCounter_G := ConfirmedErrorCounter_G + 1;
                        end;

                        if not ToConfirm_G then
                            Barcode_G := Input_G;

                        if not ToConfirm_G then begin
                            BarcodeFound_G := PhysInvRecordingMgt_LC.CheckBarcode(Input_G, BarcodeType_L);
                            Counter_G := Counter_G + 1;
                        end;

                        if BarcodeFound_G or Confirmed_G or not BlockUntilConfirmation_G then begin
                            CurrentQuantity_G := CurrentQuantity_G + CurrentMultiplicator_G;
                            SumQuantity_G := SumQuantity_G + CurrentMultiplicator_G;

                            if IsProtocol_G then begin
                                GetStocktAreaProtEntry(StocktShelfProtEntry_LT);
                                PhysInvRecordingMgt_LC.RecordIntoStocktShelfProtEntry(StocktShelfProtEntry_LT, Barcode_G, CurrentMultiplicator_G);
                            end;

                            if IsJournal_G then begin
                                GetItemJournalLine(ItemJournalLine_LT);
                                PhysInvRecordingMgt_LC.RecordIntoItemJournalLine(ItemJournalLine_LT, Barcode_G, CurrentMultiplicator_G);
                            end;

                            if IsRecording_G then begin
                                GetPhysInvRecordingLine(PhysInvRecordingLine_LT);
                                PhysInvRecordingMgt_LC.RecordIntoPhysInvRecordingLine(PhysInvRecordingLine_LT, Barcode_G, CurrentMultiplicator_G);
                            end;
                            ToConfirm_G := false;
                        end else
                            if not ToConfirm_G then begin
                                ToConfirm_G := true;
                                ErrorCounter_G := ErrorCounter_G + 1;
                                PhysInvRecordingMgt_LC.GetReturnValues(ItemNo_G, ColourCode_G, SizeRunCode_G, SizeCode_G, Description_G);
                            end;

                        if not ToConfirm_G then
                            PhysInvRecordingMgt_LC.GetReturnValues(ItemNo_G, ColourCode_G, SizeRunCode_G, SizeCode_G, Description_G);

                        if Confirmed_G then
                            Description_G := BarcodeConfirmedTxt;

                        if ToConfirm_G and (Input_G = ConstNotConfirmCode_G) then begin
                            ToConfirm_G := false;
                            Barcode_G := '';
                            Description_G := CancelTxt;
                        end;
                    end;
                    if not ToConfirm_G then
                        CurrentMultiplicator_G := 1;
                    Confirmed_G := false;
                end;
        end;

        Input_G := '';
    end;

    [Scope('OnPrem')]
    procedure GetItemJournalLine(var ItemJournalLine_PT: Record "Item Journal Line")
    begin
        ItemJournalLine_PT.Reset();
        ItemJournalLine_PT.SetRange("Journal Template Name", JournalTemplateName_G);
        ItemJournalLine_PT.SetRange("Journal Batch Name", JournalBatchName_G);
        ItemJournalLine_PT.SetRange("Phys. Inventory", true);
        if not ItemJournalLine_PT.FindFirst() then begin
            ItemJournalLine_PT.Init();
            ItemJournalLine_PT."Journal Template Name" := JournalTemplateName_G;
            ItemJournalLine_PT."Journal Batch Name" := JournalBatchName_G;
            ItemJournalLine_PT."Document No." := Format(WorkDate(), 6, '<Closing><Year><Month,2><Day,2>');
            ItemJournalLine_PT."Posting Date" := WorkDate();
        end;

        ItemJournalLine_PT."Location Code" := LocationCode_G;
    end;

    [Scope('OnPrem')]
    procedure GetPhysInvRecordingLine(var PhysInvRecordingLine_PT: Record "Phys. Invt. Record Line")
    begin
        PhysInvRecordingLine_PT.Init();
        PhysInvRecordingLine_PT."Order No." := OrderNo_G;
        PhysInvRecordingLine_PT."Recording No." := RecordingNo_G;
        PhysInvRecordingLine_PT."Location Code" := LocationCode_G;
        PhysInvRecordingLine_PT."Shelf No." := Shelf_G;
        PhysInvRecordingLine_PT."Date Recorded" := WorkDate();
        PhysInvRecordingLine_PT."Person Recorded" := UpperCase(UserId());
    end;

    [Scope('OnPrem')]
    procedure GetStocktAreaProtEntry(var StocktShelfProtEntry_PT: Record "Stockt. Shelf Protocol Entry")
    begin
        StocktShelfProtEntry_PT.Init();
        StocktShelfProtEntry_PT."Document No." := ProtocolNo_G;
        StocktShelfProtEntry_PT."Location Code" := LocationCode_G;
        StocktShelfProtEntry_PT."Shelf/Bin No." := Shelf_G;
        StocktShelfProtEntry_PT."Counting Date" := WorkDate();
        StocktShelfProtEntry_PT."User ID" := UpperCase(UserId());
    end;

    [Scope('OnPrem')]
    procedure SetFormParameters(JournalTemplateName_P: Code[10]; JournalBatchName_P: Code[10]; IsJournal_P: Boolean; OrderNo_P: Code[20]; RecordingNo_P: Integer; IsRecording_P: Boolean; ProtocolNo_P: Code[20]; IsProtocol_P: Boolean)
    begin
        JournalTemplateName_G := JournalTemplateName_P;
        JournalBatchName_G := JournalBatchName_P;
        IsJournal_G := IsJournal_P;

        OrderNo_G := OrderNo_P;
        RecordingNo_G := RecordingNo_P;
        IsRecording_G := IsRecording_P;

        ProtocolNo_G := ProtocolNo_P;
        IsProtocol_G := IsProtocol_P;
    end;
}

