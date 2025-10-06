/// <summary>
/// [advice]
/// Modules: 
/// </summary>
report 5079201 "BET FN Get Source Advices"
{

    // Report ist used as replacement for Cronus-report "Get Source Documents" when the source document for a warehouse receipt is an advice.

    Caption = 'Get Source Advices';
    ProcessingOnly = true;
    UsageCategory = None;
    Extensible = true;
    Permissions = tabledata "Location" = r,
                      tabledata "Warehouse Receipt Header" = rm,
                      tabledata "Warehouse Receipt Line" = r,
                      tabledata "Warehouse Setup" = r,
                      tabledata "Warehouse Request" = r,
                      tabledata "BET FN Advice Header" = r,
                      tabledata "BET FN Advice Line" = r;

    dataset
    {
        dataitem("Warehouse Request"; "Warehouse Request")
        {
            DataItemTableView = where("Document Status" = const(Released), "Completely Handled" = filter(false));
            RequestFilterFields = "Source Document", "Source No.";
            dataitem("Advice Header"; "BET FN Advice Header")
            {
                DataItemLink = "No." = field("Source No.");
                dataitem("Advice Line"; "BET FN Advice Line")
                {
                    DataItemLink = "Document No." = field("No.");

                    trigger OnAfterGetRecord()
                    var
                        GetSourceDocuments_LR: Report "Get Source Documents";
                        GetSourceDocumentsMgt_LC: Codeunit "BET FN Get Source Docs Mgt";
                        WhseCreateSourceDocAdvice_LC: Codeunit "BET FN Whse Crt Src Doc Advc";
                    begin
                        if WhseCreateSourceDocAdvice_LC.CheckIfAdviceLine2RecptLine_FN("Advice Line") then begin
                            if not OneHeaderCreated and not WhseHeaderCreated then begin
                                // use cronus function to create warehouse receipt header
                                Clear(GetSourceDocuments_LR);
                                GetSourceDocuments_LR.UseRequestPage(false);
                                GetSourceDocuments_LR.SetTableView("Warehouse Request");
                                GetSourceDocuments_LR.SetHideDialog(true);
                                GetSourceDocuments_LR.SetSuppressCommit(true);
                                GetSourceDocuments_LR.RunModal(); // Damit Warehouse Request gesetzt ist
                                GetSourceDocuments_LR.CreateReceiptHeader();
                                GetSourceDocuments_LR.GetLastReceiptHeader(WhseReceiptHeader);
                                ActivitiesCreated := ActivitiesCreated + 1;
                                WhseHeaderCreated := true;
                            end;
                            OnBeforeCheckWhsRcpLnExists(WhseReceiptHeader, "Advice Line", "Warehouse Request");
                            if WhseCreateSourceDocAdvice_LC.CheckIfWhseRcptLinesExist(WhseReceiptHeader) then
                                WhseReceiptHeader.TestField("BET FN Source Type", Database::"BET FN Advice Line")
                            else begin
                                WhseReceiptHeader."BET FN Source Type" := Database::"BET FN Advice Line";
                                GetSourceDocumentsMgt_LC.AddWhsReceiptHeaderFieldsFromAdviceHeader_FN("Warehouse Request", WhseReceiptHeader);
                                WhseReceiptHeader.Modify();
                            end;

                            WhseCreateSourceDocAdvice_LC.AdviceLine2ReceiptLine_FN(WhseReceiptHeader, "Advice Line");
                            LineCreated := true;
                        end;
                    end;

                    trigger OnPreDataItem()
                    begin
                        SetFilter("Outstanding Quantity", '>0')
                    end;
                }

                trigger OnPreDataItem()
                begin
                    if "Warehouse Request"."Source Type" <> Database::"BET FN Advice Line" then
                        CurrReport.Break();
                end;
            }

            trigger OnAfterGetRecord()
            var
                WhseSetup: Record "Warehouse Setup";
                BreakReport: Boolean;
                SkipRecord: Boolean;
            begin
                WhseHeaderCreated := false;
                if BreakReport then
                    CurrReport.Break();
                if SkipRecord then
                    CurrReport.Skip();

                case Type of
                    Type::Inbound:
                        begin
                            if not Location.RequireReceive("Location Code") then begin
                                if "Location Code" = '' then
                                    WhseSetup.TestField("Require Receive");
                                Location.Get("Location Code");
                                Location.TestField("Require Receive");
                            end;
                            if not OneHeaderCreated then
                                RequestType := RequestType::Receive;
                        end;
                end;
            end;

            trigger OnPostDataItem()
            begin
                WhseReceiptHeader.SortWhseDoc();
            end;

            trigger OnPreDataItem()
            begin
                if OneHeaderCreated then begin
                    case RequestType of
                        RequestType::Receive:
                            Type := Type::Inbound;
                    end;
                    SetRange(Type, Type);
                end;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field("Do Not Fill Qty. to Handle"; DoNotFillQtytoHandle)
                    {
                        ApplicationArea = Warehouse;
                        Caption = 'Do Not Fill Qty. to Handle';
                        ToolTip = 'Specifies if the Quantity to Handle field in the warehouse document is prefilled according to the source document quantities.';
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPostReport()
    begin
        if not HideDialog then
            case RequestType of
                RequestType::Receive:
                    ShowReceiptDialog();
            end;
    end;

    trigger OnPreReport()
    begin
        ActivitiesCreated := 0;
        LineCreated := false;
    end;

    var
        Location: Record Location;
        WhseReceiptHeader: Record "Warehouse Receipt Header";
        WhseReceiptLine: Record "Warehouse Receipt Line";
        DoNotFillQtytoHandle: Boolean;
        ErrorOccured: Boolean;
        HideDialog: Boolean;
        LineCreated: Boolean;
        OneHeaderCreated: Boolean;
        WhseHeaderCreated: Boolean;
        ActivitiesCreated: Integer;
        RequestType: Option Receive,Ship;

    /// <summary>
    /// SetHideDialog.
    /// </summary>
    /// <param name="NewHideDialog">Boolean.</param>
    procedure SetHideDialog(NewHideDialog: Boolean)
    begin
        HideDialog := NewHideDialog;
    end;

    /// <summary>
    /// SetOneCreatedReceiptHeader.
    /// </summary>
    /// <param name="WhseReceiptHeader2">Record "Warehouse Receipt Header".</param>
    procedure SetOneCreatedReceiptHeader(WhseReceiptHeader2: Record "Warehouse Receipt Header")
    begin
        RequestType := RequestType::Receive;
        WhseReceiptHeader := WhseReceiptHeader2;
        if WhseReceiptHeader.Find() then
            OneHeaderCreated := true;
    end;

    /// <summary>
    /// SetDoNotFillQtytoHandle.
    /// </summary>
    /// <param name="DoNotFillQtytoHandle2">Boolean.</param>
    procedure SetDoNotFillQtytoHandle(DoNotFillQtytoHandle2: Boolean)
    begin
        DoNotFillQtytoHandle := DoNotFillQtytoHandle2;
    end;

    /// <summary>
    /// GetLastReceiptHeader.
    /// </summary>
    /// <param name="WhseReceiptHeader2">VAR Record "Warehouse Receipt Header".</param>
    procedure GetLastReceiptHeader(var WhseReceiptHeader2: Record "Warehouse Receipt Header")
    begin
        RequestType := RequestType::Receive;
        WhseReceiptHeader2 := WhseReceiptHeader;
    end;

    /// <summary>
    /// ShowReceiptDialog.
    /// </summary>
    procedure ShowReceiptDialog()
    var
        ActivitiesCreatedMsg: Label '%1 %2 has been created.', Comment = '%1 %2';
        NoLineCreatedErr: Label 'There are no Warehouse Receipt Lines created.';
        SpecialWhseHandlingRequiredMsg: Label 'One or more of the lines on this %1 require special warehouse handling. The %2 for such lines has been set to blank.', Comment = '%1 %2';
        WhseRecCreatedMsg: Label '%1 Warehouse Receipts have been created.', Comment = '%1';
        SpecialHandlingMessage: Text[1024];
    begin
        if not LineCreated then
            Error(NoLineCreatedErr);

        if ErrorOccured then
            SpecialHandlingMessage :=
              ' ' + StrSubstNo(SpecialWhseHandlingRequiredMsg, WhseReceiptHeader.TableCaption(), WhseReceiptLine.FieldCaption("Bin Code"));
        if (ActivitiesCreated = 0) and LineCreated and ErrorOccured then
            Message(SpecialHandlingMessage);
        if ActivitiesCreated = 1 then
            Message(StrSubstNo(ActivitiesCreatedMsg, ActivitiesCreated, WhseReceiptHeader.TableCaption()) + SpecialHandlingMessage);
        if ActivitiesCreated > 1 then
            Message(StrSubstNo(WhseRecCreatedMsg, ActivitiesCreated) + SpecialHandlingMessage);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckWhsRcpLnExists(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; AdviceLine: Record "BET FN Advice Line"; WarehouseRequest: Record "Warehouse Request")
    begin
    end;

    /// <summary>
    /// SetSuppressCommit.
    /// </summary>
    /// <param name="NewSuppressCommit">Boolean.</param>
    [Obsolete('#32237 Pending removal - will be removed in future', '24.2')]
    procedure SetSuppressCommit(NewSuppressCommit: Boolean)
    begin

    end;
}

