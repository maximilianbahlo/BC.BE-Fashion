/// <summary>
/// [pullback]
/// </summary>
page 5232699 "BET FN Scan PB and Rest. MDE"
{
    Caption = 'Scan Page Pull Back and Restacking Request';
    UsageCategory = None;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            usercontrol(BETFNFocusHandler; "BET ADD FocusHandler")
            {
                ApplicationArea = All;
            }

            usercontrol(BETADDButton; "BET ADD Button")
            {
                ApplicationArea = All;

                trigger OnReady()
                begin
                    InitializeButton();
                end;

                trigger OnValidate()
                begin
                    ValidateButton();
                end;
            }

            usercontrol(BETFNScanField; "BET ADD ScanField")
            {
                ApplicationArea = All;

                trigger OnReady()
                begin
                    InitializeScanField();
                end;

                trigger OnValidate(Value: Text)
                var
                    InvalidSourceDocumentNoErr: Label 'The source document no. %1 is invalid.';
                begin
                    SourceDocumentNo_G := Value;

                    if DeactivateScan then
                        PlaySound(Enum::"BET ADD AudioType"::Error, '')
                    else begin
                        DeactivateScan := true;

                        if not ValidateSourcDocumentNo() then
                            PlaySound(Enum::"BET ADD AudioType"::ErrorScan, StrSubstNo(InvalidSourceDocumentNoErr, SourceDocumentNo_G));
                    end;

                    DeactivateScan := false;
                    CurrPage.BETFNScanField.Focus();
                    ClearPutBox();

                    //CurrPage.BETFNFocusHandler.Focus(UpperCase('betadd-scanfield'));
                end;
            }

            usercontrol(BETADDSoundHandler; "BET ADD SoundHandler")
            {
                ApplicationArea = All;
            }

            field(SourceDocumentType_G2; SourceDocumentType_G)
            {
                OptionCaption = ' ,Pull Back Document,Restacking Document,Price Labeling';
                Caption = 'Source Document Type';
                Editable = false;
                Enabled = false;
                Style = StrongAccent;
                StyleExpr = true;
                ApplicationArea = All;
                ToolTip = 'Specifies the Source Document Type.';
            }
            field(ActionType_G2; ActionType_G)
            {
                OptionCaption = ' ,Scan Transfer Document,Finish Document';
                Caption = 'Action Type';
                Editable = false;
                Enabled = false;
                Style = Favorable;
                StyleExpr = true;
                ApplicationArea = All;
                ToolTip = 'Specifies the Action Type.';
            }
            field(ForLocation; FromLocation_GT.Code)
            {
                Caption = 'From Location';
                Editable = fromLocationEditable_G;
                Enabled = fromLocationEditable_G;
                ApplicationArea = All;
                ToolTip = 'Specifies the From Location.';

                trigger OnLookup(var Text: Text): Boolean
                var
                    Location_LT: Record Location;
                begin
                    Location_LT.Reset();
                    Location_LT.FilterGroup(2);
                    Location_LT.SetRange("BET FN Shop", true);
                    Location_LT.SetRange("BET FN Active", true);
                    Location_LT.FilterGroup(0);
                    if Page.RunModal(0, Location_LT) = Action::LookupOK then
                        FromLocation_GT := Location_LT;
                end;
            }
            field(FromLocation_GTName; FromLocation_GT.Name)
            {
                Caption = 'From Location Name';
                Editable = IsEditable_G;
                Enabled = IsEditable_G;
                ApplicationArea = All;
                ToolTip = 'Specifies the From Location Name.';
            }
        }
    }

    var
        FromLocation_GT: Record Location;
        ToLocation_GT: Record Location;
        PullBackScanRequest_GT: Record "BET FN Pull Back Scan Request";
        RestackingScanRequest_GT: Record "BET FN Restacking Scan Request";
        ActionType_G: Option ,"Create Transfer","Finish Document";
        SourceDocumentType_G: Option " ","Pull Back Document","Restacking Document","Price Labeling";
        SourceDocumentNo_G: Code[35];
        IsEditable_G: Boolean;
        FromLocationEditable_G: Boolean;
        DeactivateScan: Boolean;
        InvalidSourceTypeErr: Label 'The source type %1 is invalid.';

    trigger OnOpenPage()
    var
        WMSManagement_LC: Codeunit "WMS Management";
        NoUniqueBranchAssignment_Err: Label 'No unique branch assignment.';
        PullBackRequestLbl: Label 'Scan Page Pull Back Request';
        RestackingRequestLbl: Label 'Scan Page Restacking Request';
    begin
        FromLocation_GT.Reset();
        FromLocation_GT.SetFilter(Code, WMSManagement_LC.GetDefaultLocation());
        if not (FromLocation_GT.FindFirst() and (FromLocation_GT.Next() = 0)) then
            Error(NoUniqueBranchAssignment_Err);

        case SourceDocumentType_G of
            SourceDocumentType_G::"Pull Back Document":
                CurrPage.Caption := PullBackRequestLbl;

            SourceDocumentType_G::"Restacking Document":
                CurrPage.Caption := RestackingRequestLbl;

            else
                Error(InvalidSourceTypeErr, SourceDocumentType_G);
        end;

        SetIsEditable();
    end;

    local procedure InitializeScanField()
    var
        DocumentNoLbl: Label 'Scan field Source No.';
    begin
        CurrPage.BETFNScanField.Caption(DocumentNoLbl);
        CurrPage.BETFNScanField.Focus();
        CurrPage.BETFNScanField.Create();
    end;

    procedure SetActionType(SourceDocumentType_P: Option " ","Pull Back Document","Restacking Document","Price Labeling"; ActionType_P: Option ,"Create Transfer","Finish Document")
    begin
        ActionType_G := ActionType_P;
        SourceDocumentType_G := SourceDocumentType_P;
    end;

    procedure SetIsEditable()
    begin
        FromLocationEditable_G := FromLocation_GT.Code = '';
    end;

    procedure StartAction()
    begin
        case ActionType_G of
            ActionType_G::"Create Transfer":
                StartTransferScan();
            ActionType_G::"Finish Document":
                FinishScan();
        end;
    end;

    procedure StartTransferScan()
    var
        TransferHeader_LT: Record "Transfer Header";
        PullBackMgt_LC: Codeunit "BET FN Pull Back Mgt.";
        NoTransferDocumentErr: Label 'No Transfer Document was created.';
    begin
        PullBackMgt_LC.CreateTransferOrderToPullBackOrRestackingDocument(SourceDocumentType_G, SourceDocumentNo_G, FromLocation_GT.Code, ToLocation_GT.Code, TransferHeader_LT, false);
        Commit();

        if TransferHeader_LT."No." <> '' then begin
            PlaySound(Enum::"BET ADD AudioType"::Success, '');
            Page.Run(Page::"BET FN Mob. Transf. Order Card", TransferHeader_LT);         //Runmodal funktioniert nicht, da in dieser Page ein Scanfeld ist und dieses springt nur in sich selbst, wenn die Page mit Run aufgerufen wird!!!
        end else
            PlaySound(Enum::"BET ADD AudioType"::Error, NoTransferDocumentErr);

        CurrPage.Close();
    end;

    procedure FinishScan()
    var
        PullBackMgt_LC: Codeunit "BET FN Pull Back Mgt.";
    begin
        PullBackMgt_LC.FinishPullBackOrRestackingDocument(SourceDocumentType_G, SourceDocumentNo_G, FromLocation_GT.Code, ToLocation_GT.Code, true, true);
        CurrPage.Close();
    end;

    procedure ValidateSourcDocumentNo(): Boolean
    var
        BETFNPullBackMgt: Codeunit "BET FN Pull Back Mgt.";
    begin
        SetIsEditable();

        BETFNPullBackMgt.FindSourcePullBackOrRestackingDocument(SourceDocumentType_G,
                                                              SourceDocumentNo_G,
                                                              FromLocation_GT.Code,
                                                              ToLocation_GT.Code,
                                                              PullBackScanRequest_GT,
                                                              RestackingScanRequest_GT,
                                                              false);

        if ((SourceDocumentType_G = SourceDocumentType_G::"Pull Back Document") and (PullBackScanRequest_GT."Document No." = '')) or
           ((SourceDocumentType_G = SourceDocumentType_G::"Restacking Document") and (RestackingScanRequest_GT."Document No." = '')) then
            exit(false);

        if not ToLocation_GT.Get(ToLocation_GT.Code) then
            Clear(ToLocation_GT);

        StartAction();
        exit(true);
    end;

    local procedure PlaySound(BETFNAudioType: Enum "BET ADD AudioType"; Message: Text)
    var
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
    begin
        if BETFNMDEGeneralMgt.PlaySound() then begin
            CurrPage.BETADDSoundHandler.Play(BETFNAudioType);
            Sleep(50); // Sound vollständig abspielen
        end;

        if Message <> '' then begin
            DeactivateScan := true;
            DeactivateScan := not BETFNMDEGeneralMgt.ShowErrorText(Message);
        end;
    end;

    local procedure ClearPutBox()
    begin
        CurrPage.BETFNScanField.Value('');
    end;

    /// <summary>
    /// Initializes the Button controladdin.
    /// </summary>
    local procedure InitializeButton()
    var
        LookupButtonLbl: Label 'Find source document';
    begin
        CurrPage.BETADDButton.Text(LookupButtonLbl);
        CurrPage.BETADDButton.Color(Enum::"BET ADD Controladdin Color"::Grass);
        CurrPage.BETADDButton.Width('100%');
    end;

    /// <summary>
    /// Validates the Button controladdin.
    /// </summary>
    local procedure ValidateButton()
    var
        BETFNRestackingScanRequest: Record "BET FN Restacking Scan Request";
        BETFNPullBackScanRequest: Record "BET FN Pull Back Scan Request";
    begin
        if DeactivateScan then
            exit;

        case SourceDocumentType_G of
            SourceDocumentType_G::"Pull Back Document":
                begin
                    BETFNPullBackScanRequest.Reset();
                    BETFNPullBackScanRequest.FilterGroup(2);
                    BETFNPullBackScanRequest.SetRange("From Location Code", FromLocation_GT.Code);
                    BETFNPullBackScanRequest.FilterGroup(0);

                    PullBackScanRequestOnBeforeRunModal(BETFNPullBackScanRequest);

                    if Page.RunModal(0, BETFNPullBackScanRequest) = Action::LookupOK then begin
                        SourceDocumentNo_G := BETFNPullBackScanRequest."Document No.";
                        ValidateSourcDocumentNo();
                    end;
                end;

            SourceDocumentType_G::"Restacking Document":
                begin
                    BETFNRestackingScanRequest.Reset();
                    BETFNRestackingScanRequest.FilterGroup(2);
                    BETFNRestackingScanRequest.SetRange("From Location Code", FromLocation_GT.Code);
                    BETFNRestackingScanRequest.FilterGroup(0);
                    RestackingScanRequestOnBeforeRunModal(BETFNRestackingScanRequest);

                    if Page.RunModal(0, BETFNRestackingScanRequest) = Action::LookupOK then begin
                        SourceDocumentNo_G := BETFNRestackingScanRequest."Sub Document No.";
                        OnBeforeValidateSourcDocumentNo(BETFNRestackingScanRequest);
                        ValidateSourcDocumentNo();
                    end;
                end;
            else
                Error(InvalidSourceTypeErr, SourceDocumentType_G);
        end;

        ClearPutBox();
    end;

    [IntegrationEvent(false, false)]
    local procedure PullBackScanRequestOnBeforeRunModal(var BETFNPullBackScanRequest: Record "BET FN Pull Back Scan Request");
    begin
    end;


    [IntegrationEvent(false, false)]
    local procedure RestackingScanRequestOnBeforeRunModal(var BETFNRestackingScanRequest: Record "BET FN Restacking Scan Request");
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateSourcDocumentNo(var BETFNRestackingScanRequest: Record "BET FN Restacking Scan Request");
    begin
    end;
}

