report 5079201 "Get Source Advices"
{

    // beterna SKe 07.02.2020 Created. Replaces modified "Get Source Documents" for advices.

    Caption = 'Get Source Advices';
    ProcessingOnly = true;

    dataset
    {
        dataitem("Warehouse Request"; "Warehouse Request")
        {
            DataItemTableView = WHERE("Document Status" = CONST(Released), "Completely Handled" = FILTER(false));
            RequestFilterFields = "Source Document", "Source No.";
            dataitem("Advice Header"; "Advice Header")
            {
                DataItemLink = "No." = FIELD("Source No.");
                dataitem("Advice Line"; "Advice Line")
                {
                    DataItemLink = "Document No." = FIELD("No.");

                    trigger OnAfterGetRecord()
                    var
                        GetSourceDocumentsFunctions_LC: Codeunit "Get Source Documents Functions";
                    begin
                        GetSourceDocumentsFunctions_LC.OnAdviceLineOnAfterGetRecord_FN("Warehouse Request", WhseReceiptHeader, "Advice Line", WhseHeaderCreated, OneHeaderCreated, LineCreated);
                    end;

                    trigger OnPreDataItem()
                    begin
                        SetFilter("Outstanding Quantity", '>0')
                    end;
                }

                trigger OnPreDataItem()
                begin
                    if "Warehouse Request"."Source Type" <> Database::"Advice Line" then
                        CurrReport.Break();
                end;
            }

            trigger OnAfterGetRecord()
            var
                WhseSetup: Record "Warehouse Setup";
                SkipRecord: Boolean;
                BreakReport: Boolean;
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
            area(content)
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
        Completed := true;
    end;

    trigger OnPreReport()
    begin
        ActivitiesCreated := 0;
        LineCreated := false;
    end;

    var
        WhseReceiptHeader: Record "Warehouse Receipt Header";
        WhseReceiptLine: Record "Warehouse Receipt Line";
        Location: Record Location;
        RequestType: Option Receive,Ship;
        ActivitiesCreated: Integer;
        OneHeaderCreated: Boolean;
        Completed: Boolean;
        LineCreated: Boolean;
        WhseHeaderCreated: Boolean;
        DoNotFillQtytoHandle: Boolean;
        HideDialog: Boolean;
        ErrorOccured: Boolean;
        SuppressCommit: Boolean;

    procedure SetHideDialog(NewHideDialog: Boolean)
    begin
        HideDialog := NewHideDialog;
    end;

    procedure SetOneCreatedReceiptHeader(WhseReceiptHeader2: Record "Warehouse Receipt Header")
    begin
        RequestType := RequestType::Receive;
        WhseReceiptHeader := WhseReceiptHeader2;
        if WhseReceiptHeader.Find() then
            OneHeaderCreated := true;
    end;

    procedure SetDoNotFillQtytoHandle(DoNotFillQtytoHandle2: Boolean)
    begin
        DoNotFillQtytoHandle := DoNotFillQtytoHandle2;
    end;

    procedure GetLastReceiptHeader(var WhseReceiptHeader2: Record "Warehouse Receipt Header")
    begin
        RequestType := RequestType::Receive;
        WhseReceiptHeader2 := WhseReceiptHeader;
    end;

    // procedure NotCancelled(): Boolean
    // begin
    //     exit(Completed);
    // end;

    // procedure CreateReceiptHeader()
    // var
    //     IsHandled: Boolean;
    // begin
    //     // IsHandled := false;
    //     // OnBeforeCreateRcptHeader(WhseReceiptHeader, "Warehouse Request", "Purchase Line", IsHandled);
    //     // if IsHandled then
    //     //     exit;

    //     WhseReceiptHeader.Init();
    //     WhseReceiptHeader."No." := '';
    //     // Fashion...
    //     // WhseReceiptHeader."Location Code" := "Warehouse Request"."Location Code";  // BEDAV FD 15.03.16
    //     WhseReceiptHeader.Validate("Location Code", "Warehouse Request"."Location Code");  // BEDAV FD 15.03.16
    //     // Ausgelagert in AddWhsReceiptHeaderFields und Aufruf bei Herkunftstabellen-OnAfterGetRecord
    //     // ...Fashion
    //     if Location.Code = WhseReceiptHeader."Location Code" then
    //         WhseReceiptHeader."Bin Code" := Location."Receipt Bin Code";
    //     WhseReceiptHeader."Vendor Shipment No." := "Warehouse Request"."External Document No.";
    //     WhseReceiptLine.LockTable();
    //     // OnBeforeWhseReceiptHeaderInsert(WhseReceiptHeader, "Warehouse Request");
    //     WhseReceiptHeader.Insert(true);
    //     ActivitiesCreated := ActivitiesCreated + 1;
    //     WhseHeaderCreated := true;
    //     SuppressCommit := true; // Fashion 
    //     if not SuppressCommit then
    //         Commit();

    //     // OnAfterCreateRcptHeader(WhseReceiptHeader, "Warehouse Request", "Purchase Line");
    // end;

    // local procedure UpdateReceiptHeaderStatus()
    // begin
    //     with WhseReceiptHeader do begin
    //         if "No." = '' then
    //             exit;
    //         Validate("Document Status", GetHeaderStatus(0));
    //         Modify(true);
    //     end;
    // end;

    // procedure SetSkipBlockedItem(Skip: Boolean)
    // begin
    //     SkipBlockedItem := Skip;
    // end;

    // local procedure VerifyItemNotBlocked(ItemNo: Code[20])
    // var
    //     Item: Record Item;
    // begin
    //     Item.Get(ItemNo);
    //     if SkipBlockedItem and Item.Blocked then
    //         CurrReport.Skip();

    //     Item.TestField(Blocked, false);
    // end;

    procedure ShowReceiptDialog()
    var
        SpecialHandlingMessage: Text[1024];
        WhseRecCreatedMsg: Label '%1 Warehouse Receipts have been created.', Comment = '%1';
        SpecialWhseHandlingRequiredMsg: Label 'One or more of the lines on this %1 require special warehouse handling. The %2 for such lines has been set to blank.', Comment = '%1 %2';
        NoLineCreatedErr: Label 'There are no Warehouse Receipt Lines created.';
        ActivitiesCreatedMsg: Label '%1 %2 has been created.', Comment = '%1 %2';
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

    local procedure CheckFillQtyToHandle()
    begin
        if DoNotFillQtytoHandle and (RequestType = RequestType::Receive) then begin
            WhseReceiptLine.Reset();
            WhseReceiptLine.SetRange("No.", WhseReceiptHeader."No.");
            WhseReceiptLine.DeleteQtyToReceive(WhseReceiptLine);
        end;
    end;

    procedure SetSuppressCommit(NewSuppressCommit: Boolean)
    begin
        SuppressCommit := NewSuppressCommit;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAdviceLineOnAfterGetRecord_FN(WarehouseRequest: Record "Warehouse Request"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var AdviceLine: Record "Advice Line"; var WhseHeaderCreated: Boolean; var OneHeaderCreated: Boolean; var LineCreated: Boolean)
    begin
        // beterna CLI 25.10.19 angelegt
    end;

}

