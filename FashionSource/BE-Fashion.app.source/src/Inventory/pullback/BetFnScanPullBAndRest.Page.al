/// <summary>
/// [pullback]
/// </summary>
page 5594109 "BET FN Scan Pull B. and Rest."
{
    Caption = 'Scan Page Pull Back and Restacking Request';
    UsageCategory = Tasks;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Pull Back Header" = r,
                      tabledata "BET FN Pull Back Scan Request" = r,
                      tabledata "BET FN Restacking Scan Request" = r,
                      tabledata "Location" = r,
                      tabledata "Purchase Header" = r,
                      tabledata "Transfer Header" = r;

    layout
    {
        area(Content)
        {
            group(Scan)
            {
                Caption = 'Scan';
                field(SourceDocumentType_G2; SourceDocumentType_G)
                {
                    OptionCaption = ' ,Pull Back Document,Restacking Document,Price Labeling';
                    Caption = 'Source Document Type';
                    Editable = false;
                    Enabled = false;
                    Style = StrongAccent;
                    StyleExpr = true;
                    ToolTip = 'Specifies the Source Document Type.';
                }
                field(ActionType_G2; ActionType_G)
                {
                    Caption = 'Action Type';
                    Editable = false;
                    Enabled = false;
                    Style = Favorable;
                    StyleExpr = true;
                    ToolTip = 'Specifies the Action Type.';
                }
                field(ForLocation; FromLocation_GT.Code)
                {
                    Caption = 'From Location';
                    Editable = FromLocationEditable_G;
                    Enabled = FromLocationEditable_G;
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
                    ToolTip = 'Specifies the From Location Name.';
                }
                field(SourceDocumentNo_G2; SourceDocumentNo_G)
                {
                    Caption = 'Scan field Vendor Shipment No.';
                    Importance = Promoted;
                    ToolTip = 'Specifies the Scan field Vendor Shipment No..';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        PullBackScanRequest_LT: Record "BET FN Pull Back Scan Request";
                        RestackingScanRequest_LT: Record "BET FN Restacking Scan Request";
                    begin
                        case SourceDocumentType_G of
                            SourceDocumentType_G::"Pull Back Document":
                                begin
                                    PullBackScanRequest_LT.Reset();
                                    PullBackScanRequest_LT.SetRange("From Location Code", FromLocation_GT.Code);
                                    PullBackScanRequest_LT.SetRange("Scan Finished", false);
                                    PullBackScanRequestOnBeforeRunModal(PullBackScanRequest_LT);
                                    if Page.RunModal(0, PullBackScanRequest_LT) = Action::LookupOK then begin
                                        SourceDocumentNo_G := PullBackScanRequest_LT."Document No.";
                                        ValidateSourcDocumentNo();
                                    end;
                                end;

                            SourceDocumentType_G::"Restacking Document":
                                begin
                                    RestackingScanRequest_LT.Reset();
                                    RestackingScanRequest_LT.SetRange("From Location Code", FromLocation_GT.Code);
                                    RestackingScanRequest_LT.SetRange("Scan finished", false);
                                    RestackingScanRequestOnBeforeRunModal(RestackingScanRequest_LT);
                                    if Page.RunModal(0, RestackingScanRequest_LT) = Action::LookupOK then begin
                                        SourceDocumentNo_G := RestackingScanRequest_LT."Sub Document No.";
                                        OnBeforeValidateSourcDocumentNo(RestackingScanRequest_LT);
                                        ValidateSourcDocumentNo();
                                    end;
                                end;

                        // SourceDocumentType_G::"Price Labeling":
                        //     begin
                        //         // nicht implementiert
                        //     end;
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ValidateSourcDocumentNo();
                    end;
                }
            }
            group(PullBackDocument)
            {
                Caption = 'Pull Back Document';
                Visible = PullBackVis_G;
                field(PullBackScanRequest_GTDocumentNo; PullBackScanRequest_GT."Document No.")
                {
                    Caption = 'Document No.';
                    Editable = false;
                    Enabled = false;
                }
                field(PullBackScanRequest_GTFromLocationCode; PullBackScanRequest_GT."From Location Code")
                {
                    Caption = 'From Location Code';
                    Editable = false;
                    Enabled = false;
                }
                field(FromLocation_GTName2; FromLocation_GT.Name)
                {
                    Caption = 'From Location Name';
                    Editable = false;
                    Enabled = false;
                    ToolTip = 'Specifies the From Location Name.';
                }
                field(PullBackScanRequest_GTToLocationCode; PullBackScanRequest_GT."To Location Code")
                {
                    Caption = 'To Location Code';
                    Editable = false;
                    Enabled = false;
                }
                field(ToLocation_GTName; ToLocation_GT.Name)
                {
                    Caption = 'To Location Name';
                    Editable = false;
                    Enabled = false;
                    ToolTip = 'Specifies the To Location Name.';
                }
                field(PullBackScanRequest_GTRequestCreatedDate; PullBackScanRequest_GT."Request Created Date")
                {
                    Caption = 'Request Created Date';
                    Editable = false;
                    Enabled = false;
                }
            }
            group(Restacking)
            {
                Caption = 'Restacking';
                Visible = RestackVis_G;
                field(RestackingScanRequest_GTDocumentNo; RestackingScanRequest_GT."Document No.")
                {
                    Caption = 'Document No.';
                    Editable = false;
                    Enabled = false;
                }
                field(RestackingScanRequest_GTFromLocationCode; RestackingScanRequest_GT."From Location Code")
                {
                    Caption = 'From Location Code';
                    Editable = false;
                    Enabled = false;
                }
                field(FromLocationName; FromLocation_GT.Name)
                {
                    Caption = 'From Location Name';
                    Editable = false;
                    Enabled = false;
                    ToolTip = 'Specifies the From Location Name.';
                }
                field(RestackingScanRequest_GTToLocationCode; RestackingScanRequest_GT."To Location Code")
                {
                    Caption = 'To Location Code';
                    Editable = false;
                    Enabled = false;
                }
                field(ToLocation_GTName2; ToLocation_GT.Name)
                {
                    Caption = 'To Location Name';
                    Editable = false;
                    Enabled = false;
                    ToolTip = 'Specifies the To Location Name.';
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
        }
        area(Reporting)
        {
        }
        area(Processing)
        {
            group(Functions)
            {
                Caption = 'Functions';
                Image = "Action";
                action(StartTransferScan2)
                {
                    Caption = 'Start Transfer Scan';
                    Ellipsis = true;
                    Image = NewReceipt;
                    ToolTip = 'Start Transfer Scan.';

                    trigger OnAction()
                    begin
                        StartTransferScan();
                    end;
                }
                action(FinishDocument)
                {
                    Caption = 'Finish Document';
                    Image = Calculate;
                    ToolTip = 'Finish Document.';

                    trigger OnAction()
                    begin
                        FinishScan();
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(StartTransferScan2_Promoted; StartTransferScan2)
                {
                }
                actionref(FinishDocument_Promoted; FinishDocument)
                {
                }
            }
        }
    }

    trigger OnInit()
    begin
        SetIsEditable();
    end;

    trigger OnOpenPage()
    var
        WMSManagement_LC: Codeunit "WMS Management";
        NoUniqueBranchAssignment_Err: Label 'No unique branch assignment.';
    begin
        FromLocation_GT.Reset();
        FromLocation_GT.SetFilter(Code, WMSManagement_LC.GetDefaultLocation());
        if not (FromLocation_GT.FindFirst() and (FromLocation_GT.Next() = 0)) then
            Error(NoUniqueBranchAssignment_Err);

        SetIsEditable();
    end;

    var
        PullBackScanRequest_GT: Record "BET FN Pull Back Scan Request";
        RestackingScanRequest_GT: Record "BET FN Restacking Scan Request";
        FromLocation_GT: Record Location;
        ToLocation_GT: Record Location;
        FromLocationEditable_G: Boolean;
        IsEditable_G: Boolean;
        PullBackVis_G: Boolean;
        RestackVis_G: Boolean;
        SourceDocumentNo_G: Code[35];
        ActionType_G: Enum "BET FN Pull Back Action Types";
        SourceDocumentType_G: Option " ","Pull Back Document","Restacking Document","Price Labeling";

    procedure SetActionType(SourceDocumentType_P: Option " ","Pull Back Document","Restacking Document","Price Labeling"; ActionType_P: Enum "BET FN Pull Back Action Types")
    begin
        ActionType_G := ActionType_P;
        SourceDocumentType_G := SourceDocumentType_P;

        PullBackVis_G := SourceDocumentType_G = SourceDocumentType_G::"Pull Back Document";
        RestackVis_G := SourceDocumentType_G = SourceDocumentType_G::"Restacking Document";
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
            ActionType_G::"Create Return Order":
                StartScanReturnOrder();
            ActionType_G::"Finish Document":
                FinishScan();
            else begin
                OnStartActionElseCase(ActionType_G, SourceDocumentType_G, SourceDocumentNo_G, FromLocation_GT, ToLocation_GT);
                CurrPage.Close();
            end;
        end;
    end;

    procedure StartTransferScan()
    var
        TransferHeader: Record "Transfer Header";
        BETFNPullBackMgt: Codeunit "BET FN Pull Back Mgt.";
        BETFNScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
    begin
        BETFNPullBackMgt.CreateTransferOrderToPullBackOrRestackingDocument(SourceDocumentType_G, CopyStr(SourceDocumentNo_G, 1, 20), FromLocation_GT.Code, ToLocation_GT.Code, TransferHeader, false);
        Commit(); // persist the created transfer order before creating the scan document
        if TransferHeader."No." <> '' then
            BETFNScanCheckMgt.CreateScanDocument(TransferHeader, true);

        CurrPage.Close();
    end;

    procedure StartScanReturnOrder();
    var
        PurchaseHeader: Record "Purchase Header";
        FashionSetup: Record "BET FN Fashion Setup";
        BETFNPullBackMgt: Codeunit "BET FN Pull Back Mgt.";
        PageManagement: Codeunit "Page Management";
        BETFNScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
    begin
        BETFNPullBackMgt.CreatePurchaseReturnOrderToPullBackOrRestackingDocument(SourceDocumentType_G, CopyStr(SourceDocumentNo_G, 1, 20), FromLocation_GT.Code, ToLocation_GT.Code, PurchaseHeader, true);
        Commit(); // persist the created purchase return order before opening or scanning it
        if PurchaseHeader."No." <> '' then begin
            FashionSetup.Get();
            if FashionSetup."Skip Ret. Order for Vendor PB" then
                BETFNScanCheckMgt.CreateScanDocument(PurchaseHeader, true)
            else
                PageManagement.PageRun(PurchaseHeader);
        end;

        CurrPage.Close();
    end;

    procedure FinishScan()
    var
        BETFNPullBackMgt: Codeunit "BET FN Pull Back Mgt.";
    begin
        BETFNPullBackMgt.FinishPullBackOrRestackingDocument(SourceDocumentType_G, CopyStr(SourceDocumentNo_G, 1, 20), FromLocation_GT.Code, ToLocation_GT.Code, true, true);
        CurrPage.Close();
    end;

    procedure ValidateSourcDocumentNo()
    var
        BETFNPullBackHeader: Record "BET FN Pull Back Header";
        BETFNPullBackMgt: Codeunit "BET FN Pull Back Mgt.";
    begin
        SetIsEditable();

        BETFNPullBackMgt.FindSourcePullBackOrRestackingDocument(
            SourceDocumentType_G,
            CopyStr(SourceDocumentNo_G, 1, 20),
            FromLocation_GT.Code,
            ToLocation_GT.Code,
            PullBackScanRequest_GT,
            RestackingScanRequest_GT,
            true
        );

        if ActionType_G <> ActionType_G::"Finish Document" then
            case true of
                PullBackScanRequest_GT."Document No." <> '':
                    PullBackScanRequest_GT.TestField("Scan Finished", false);
                RestackingScanRequest_GT."Document No." <> '':
                    RestackingScanRequest_GT.TestField("Scan finished", false);
            end;

        if (PullBackScanRequest_GT."Document No." <> '') and (ActionType_G <> ActionType_G::"Finish Document") then begin
            BETFNPullBackHeader.Get(PullBackScanRequest_GT."Document No.");
            case BETFNPullBackHeader."Document Type" of
                BETFNPullBackHeader."Document Type"::"Pull back-to Location":
                    ActionType_G := ActionType_G::"Create Transfer";
                BETFNPullBackHeader."Document Type"::"Pull back-to Vendor":
                    ActionType_G := ActionType_G::"Create Return Order";
            end;
        end;

        if not ToLocation_GT.Get(ToLocation_GT.Code) then
            Clear(ToLocation_GT);

        OnValidateSourceDocumentNoOnBeforeStartAction(ActionType_G, RestackingScanRequest_GT, PullBackScanRequest_GT, FromLocation_GT, ToLocation_GT);

        StartAction();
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

    [IntegrationEvent(false, false)]
    local procedure OnStartActionElseCase(ActionType: Enum "BET FN Pull Back Action Types"; SourceDocumentType: Option; SourceDocumentNo: Code[35]; FromLocation: Record Location; ToLocation: Record Location)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnValidateSourceDocumentNoOnBeforeStartAction(var ActionType: Enum "BET FN Pull Back Action Types"; RestackingScanRequest: Record "BET FN Restacking Scan Request"; PullBackScanRequest: Record "BET FN Pull Back Scan Request"; FromLocation: Record Location; ToLocation: Record Location)
    begin
    end;
}

